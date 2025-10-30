package handlers

import (
	"fmt"
	"log"
	"github.com/ashish-bazad/btp_backend/utils"
	"strconv"
	"github.com/gin-gonic/gin"
	"time"
	"strings"
)

func RequestMoney(c *gin.Context) {
	// Get the amount from the request body
	var requestBody struct {
		Amount int `json:"amount"`
	}
	if err := c.ShouldBindJSON(&requestBody); err != nil {
		c.JSON(400, gin.H{"error": "Invalid request body"})
		return
	}
	amount := requestBody.Amount
	if amount <= 0 {
		c.JSON(400, gin.H{"error": "Amount must be greater than zero"})
		return
	}
	// Setup SDK for the requesting org
	network, err := utils.SetupSDK("anganwadi")
	if err != nil {
		log.Fatalf("Failed to set up SDK: %v", err)
	}
	// Get the contract
	contract := network.GetContract("requestfunds")

	// Submit the transaction
	// txIDBytes, err := contract.SubmitTransaction("RequestMoney", strconv.Itoa(amount))
	// if err != nil {
	// 	log.Fatalf("Failed to submit transaction: %v", err)
	// }
	// txID := string(txIDBytes)

	var txIDBytes []byte
	retries := 5
	delay := 2 * time.Second
	for i := 0; i < retries; i++ {
		txIDBytes, err = contract.SubmitTransaction("RequestMoney", strconv.Itoa(amount))
		if err == nil {
			break
		}
		if strings.Contains(err.Error(), "TRANSIENT_FAILURE") || strings.Contains(err.Error(), "connection") {
			log.Printf("Transient error encountered, retrying... (%d/%d)", i+1, retries)
			time.Sleep(delay)
			continue
		}
		break
	}
	if err != nil {
		log.Fatalf("Failed to submit transaction: %v", err)
	}
	txID := string(txIDBytes)
	// Print the transaction ID
	fmt.Printf("Money Request Transaction ID: %s\n", txID)
	// Check if the transaction ID is valid
	c.JSON(200, gin.H{"transaction_id": txID})
}

func ConfirmMoney(c *gin.Context) {
	// Get the transaction ID from the request body
	var requestBody struct {
		TxID string `json:"tx_id"`
		Org string `json:"org"`
	}
	if err := c.ShouldBindJSON(&requestBody); err != nil {
		c.JSON(400, gin.H{"error": "Invalid request body"})
		return
	}
	txID := requestBody.TxID
	org := requestBody.Org
	if len(org) == 0 {
		c.JSON(400, gin.H{"error": "Organization cannot be empty"})
		return
	}
	// Setup SDK for the confirming org
	network, err := utils.SetupSDK(org)
	if err != nil {
		log.Fatalf("Failed to set up SDK: %v", err)
	}
	// Get the contract
	contract := network.GetContract("requestfunds")

	// cnfid, err := contract.SubmitTransaction("ConfirmMoneySent", txID)
	// if err != nil {
	// 	log.Fatalf("Failed to confirm transaction: %v", err)
	// }
	var cnfid []byte
	retries := 5
	delay := 2 * time.Second
	for i := 0; i < retries; i++ {
		cnfid, err = contract.SubmitTransaction("ConfirmMoneySent", txID)
		if err == nil {
			break
		}
		if strings.Contains(err.Error(), "TRANSIENT_FAILURE") || strings.Contains(err.Error(), "connection") {
			log.Printf("Transient error encountered, retrying... (%d/%d)", i+1, retries)
			time.Sleep(delay)
			continue
		}
		break
	}

	if err != nil {
		log.Fatalf("Failed to confirm transaction: %v", err)
	}

	fmt.Printf("Transaction %s confirmed by %s, %s\n", txID, org, cnfid)
	c.JSON(200, gin.H{"confirmation_id": string(cnfid)})
}

func ReadTransaction(c *gin.Context) {
	// get both txID and org from the request body
	var requestBody struct {
		TxID string `json:"tx_id"`
		Org  string `json:"org"`
	}
	if err := c.ShouldBindJSON(&requestBody); err != nil {
		c.JSON(400, gin.H{"error": "Invalid request body"})
		return
	}
	txID := requestBody.TxID
	org := requestBody.Org
	if len(txID) == 0 {
		c.JSON(400, gin.H{"error": "Transaction ID cannot be empty"})
		return
	}
	if len(org) == 0 {
		c.JSON(400, gin.H{"error": "Organization cannot be empty"})
		return
	}
	// Setup SDK for the confirming org
	network, err := utils.SetupSDK(org)
	if err != nil {
		log.Fatalf("Failed to set up SDK: %v", err)
	}
	// Get the contract
	contract := network.GetContract("requestfunds")

	// Query chaincode
	// result, err := contract.EvaluateTransaction("ReadTransaction", txID)
	// if err != nil {
	// 	log.Fatalf("Failed to read transaction: %v", err)
	// }
	var result []byte
	retries := 5
	delay := 2 * time.Second
	for i := 0; i < retries; i++ {
		result, err = contract.EvaluateTransaction("ReadTransaction", txID)
		if err == nil {
			break
		}
		if strings.Contains(err.Error(), "TRANSIENT_FAILURE") || strings.Contains(err.Error(), "connection") {
			log.Printf("Transient error encountered, retrying... (%d/%d)", i+1, retries)
			time.Sleep(delay)
			continue
		}
		break
	}
	if err != nil {
		log.Fatalf("Failed to read transaction: %v", err)
	}
	fmt.Printf("Transaction details for %s: %s\n", txID, result)
	c.JSON(200, gin.H{"transaction_details": string(result)})
}