package utils

import (
	"fmt"
	"log"
	"os"
	"path/filepath"
	"github.com/hyperledger/fabric-sdk-go/pkg/core/config"
	"github.com/hyperledger/fabric-sdk-go/pkg/gateway"
)

func LoadUser(wallet *gateway.Wallet, org string, user string) error {
	credPath := filepath.Join(
		"..", "fablo-target", "fabric-config", "crypto-config", "peerOrganizations", org + ".example.com", "users", user + "@" + org + ".example.com", "msp",
	)
	certPath := filepath.Join(credPath, "signcerts", user + "@" + org + ".example.com-cert.pem")
	keyDir := filepath.Join(credPath, "keystore")
	if _, err := os.Stat(certPath); os.IsNotExist(err) {
		return fmt.Errorf("certificate file not found at: %s", certPath)
	}
	files, err := os.ReadDir(keyDir)
	if err != nil {
		return fmt.Errorf("failed to read keystore directory: %v", err)
	}
	if len(files) == 0 {
		return fmt.Errorf("no key files found in keystore directory: %s", keyDir)
	}
	keyPath := filepath.Join(keyDir, files[0].Name())
	cert, err := os.ReadFile(certPath)
	if err != nil {
		return fmt.Errorf("failed to read certificate: %v", err)
	}
	key, err := os.ReadFile(keyPath)
	if err != nil {
		return fmt.Errorf("failed to read private key: %v", err)
	}
	identity := gateway.NewX509Identity(org + "MSP", string(cert), string(key))
	return wallet.Put(user, identity)
}

func SetupSDK(org string) (*gateway.Network, error) {
	// Define connection profile for each organization
	connProfiles := map[string]string{
		"nrc":       "/Users/ashishbazad/go/src/github.com/ashish-bazad/fabric-samples/fablo_project/fablo-target/fabric-config/connection-profiles/connection-profile-nrc.yaml",
		"anganwadi": "/Users/ashishbazad/go/src/github.com/ashish-bazad/fabric-samples/fablo_project/fablo-target/fabric-config/connection-profiles/connection-profile-anganwadi.yaml",
		"auditors":  "/Users/ashishbazad/go/src/github.com/ashish-bazad/fabric-samples/fablo_project/fablo-target/fabric-config/connection-profiles/connection-profile-auditors.yaml",
		"itadmins":  "/Users/ashishbazad/go/src/github.com/ashish-bazad/fabric-samples/fablo_project/fablo-target/fabric-config/connection-profiles/connection-profile-itadmins.yaml",
	}

	// Ensure valid organization
	ccpPath, exists := connProfiles[org]
	if !exists {
		return nil, fmt.Errorf("invalid organization: %s", org)
	}

	// Set local discovery for Fablo setup
	err := os.Setenv("DISCOVERY_AS_LOCALHOST", "true")
	if err != nil {
		log.Fatalf("Error setting environment variable: %v", err)
	}
	// Create a new wallet to manage identities
	walletPath := fmt.Sprintf("./wallet/%s", org)
	wallet, err := gateway.NewFileSystemWallet(walletPath)
	if err != nil {
		return nil, fmt.Errorf("failed to create wallet: %v", err)
	}
	// if !wallet.Exists("admin") {
	// 	err = LoadUser(wallet, org, "admin")
	// 	if err != nil {
	// 		return nil, fmt.Errorf("failed to load user: %v", err)
	// 	}
	// }
	log.Printf("Reloaded admin identity for org: %s", org)
	
	if wallet.Exists("admin") {
		err = wallet.Remove("admin")
		if err != nil {
			return nil, fmt.Errorf("failed to remove existing identity: %v", err)
		}
	}
	err = LoadUser(wallet, org, "admin")
	if err != nil {
		return nil, fmt.Errorf("failed to load user: %v", err)
	}
	// Create a new gateway connection
	gw, err := gateway.Connect(
		gateway.WithConfig(config.FromFile(ccpPath)),
		gateway.WithIdentity(wallet, "admin"),
	)
	if err != nil {
		return nil, fmt.Errorf("failed to connect to gateway: %v", err)
	}
	// Get the network and contract
	network, err := gw.GetNetwork("mychannel")
	if err != nil {
		return nil, fmt.Errorf("failed to get network: %v", err)
	}
	// Return the network
	return network, nil
}