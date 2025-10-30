package main

import (
	"encoding/json"
	"fmt"

	"github.com/hyperledger/fabric-contract-api-go/contractapi"
)

// SmartContract provides functions for managing money transactions.
type SmartContract struct {
	contractapi.Contract
}

// MoneyTransaction defines the structure for a money request/transfer record.
type MoneyTransaction struct {
	TransactionID  string `json:"transactionID"`
	Amount         int    `json:"amount"`
	Requestor      string `json:"requestor"`      // Expected to be "anganwadi"
	NRCConfirmed   bool   `json:"nrcConfirmed"`   // Confirmation from nrc
	OtherConfirmed bool   `json:"otherConfirmed"` // Confirmation from either anganwadi or auditors
	Status         string `json:"status"`         // "requested" or "MoneySent"
}

// RequestMoney is invoked by anganwadi to request funds from nrc.
// It automatically generates a unique txID from the transaction context and creates a new record with status "requested".
// The function returns the generated txID.
func (s *SmartContract) RequestMoney(ctx contractapi.TransactionContextInterface, amount int) (string, error) {
	// Ensure that only anganwadi invokes this function.
	mspid, err := ctx.GetClientIdentity().GetMSPID()
	if err != nil {
		return "", fmt.Errorf("failed to get client MSP ID: %v", err)
	}
	if mspid != "anganwadiMSP" {
		return "", fmt.Errorf("only anganwadi can request money")
	}

	// Automatically generate a unique transaction ID.
	txID := ctx.GetStub().GetTxID()

	// (Optional) Check if the transaction record already exists.
	exists, err := s.TransactionExists(ctx, txID)
	if err != nil {
		return "", err
	}
	if exists {
		return "", fmt.Errorf("transaction %s already exists", txID)
	}

	// Create the new transaction record.
	txRecord := MoneyTransaction{
		TransactionID:  txID,
		Amount:         amount,
		Requestor:      "anganwadi",
		NRCConfirmed:   false,
		OtherConfirmed: false,
		Status:         "requested",
	}

	txJSON, err := json.Marshal(txRecord)
	if err != nil {
		return "", fmt.Errorf("failed to marshal transaction: %v", err)
	}

	err = ctx.GetStub().PutState(txID, txJSON)
	if err != nil {
		return "", err
	}

	// Return the auto-generated txID so it can be used later for confirmation.
	return txID, nil
}

// ConfirmMoneySent is invoked by an nrc peer or a peer from auditor/anganwadi.
// It updates the transaction record with confirmations. Once one nrc and one auditor/anganwadi confirmation
// are received, the status is updated to "MoneySent".
func (s *SmartContract) ConfirmMoneySent(ctx contractapi.TransactionContextInterface, txID string) error {
	// Get the invoker's MSP.
	mspid, err := ctx.GetClientIdentity().GetMSPID()
	if err != nil {
		return fmt.Errorf("failed to get client MSP ID: %v", err)
	}

	// Only allow confirmations from nrc, anganwadi, or auditors.
	if mspid != "nrcMSP" && mspid != "anganwadiMSP" && mspid != "auditorsMSP" {
		return fmt.Errorf("unauthorized organization to confirm money sent")
	}

	// Retrieve the existing transaction record.
	txJSON, err := ctx.GetStub().GetState(txID)
	if err != nil {
		return fmt.Errorf("failed to read transaction record: %v", err)
	}
	if txJSON == nil {
		return fmt.Errorf("transaction %s does not exist", txID)
	}

	var txRecord MoneyTransaction
	err = json.Unmarshal(txJSON, &txRecord)
	if err != nil {
		return fmt.Errorf("failed to unmarshal transaction record: %v", err)
	}

	// Do not allow further confirmations if already finalized.
	if txRecord.Status == "MoneySent" {
		return fmt.Errorf("transaction %s is already finalized", txID)
	}

	// Record the confirmation based on the invoker's MSP.
	if mspid == "nrcMSP" {
		if txRecord.NRCConfirmed {
			return fmt.Errorf("nrc confirmation already recorded")
		}
		txRecord.NRCConfirmed = true
	} else if mspid == "anganwadiMSP" || mspid == "auditorsMSP" {
		if txRecord.OtherConfirmed {
			return fmt.Errorf("other confirmation already recorded")
		}
		txRecord.OtherConfirmed = true
	}

	// Update the status to "MoneySent" if both confirmations are received.
	if txRecord.NRCConfirmed && txRecord.OtherConfirmed {
		txRecord.Status = "MoneySent"
	}

	updatedJSON, err := json.Marshal(txRecord)
	if err != nil {
		return fmt.Errorf("failed to marshal updated transaction record: %v", err)
	}

	return ctx.GetStub().PutState(txID, updatedJSON)
}

// ReadTransaction returns the money transaction record.
// This function is available to any organization.
func (s *SmartContract) ReadTransaction(ctx contractapi.TransactionContextInterface, txID string) (*MoneyTransaction, error) {
	txJSON, err := ctx.GetStub().GetState(txID)
	if err != nil {
		return nil, fmt.Errorf("failed to read transaction record: %v", err)
	}
	if txJSON == nil {
		return nil, fmt.Errorf("transaction %s does not exist", txID)
	}

	var txRecord MoneyTransaction
	err = json.Unmarshal(txJSON, &txRecord)
	if err != nil {
		return nil, fmt.Errorf("failed to unmarshal transaction record: %v", err)
	}

	return &txRecord, nil
}

// TransactionExists checks if a transaction record exists in the ledger.
func (s *SmartContract) TransactionExists(ctx contractapi.TransactionContextInterface, txID string) (bool, error) {
	txJSON, err := ctx.GetStub().GetState(txID)
	if err != nil {
		return false, fmt.Errorf("failed to read from world state: %v", err)
	}
	return txJSON != nil, nil
}

func main() {
	chaincode, err := contractapi.NewChaincode(new(SmartContract))
	if err != nil {
		fmt.Printf("Error creating chaincode: %v", err)
		return
	}

	if err := chaincode.Start(); err != nil {
		fmt.Printf("Error starting chaincode: %v", err)
	}
}