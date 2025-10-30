#!/usr/bin/env bash

generateArtifacts() {
  printHeadline "Generating basic configs" "U1F913"

  printItalics "Generating crypto material for OrdererOrg" "U1F512"
  certsGenerate "$FABLO_NETWORK_ROOT/fabric-config" "crypto-config-ordererorg.yaml" "peerOrganizations/orderer.example.com" "$FABLO_NETWORK_ROOT/fabric-config/crypto-config/"

  printItalics "Generating crypto material for nrc" "U1F512"
  certsGenerate "$FABLO_NETWORK_ROOT/fabric-config" "crypto-config-nrc.yaml" "peerOrganizations/nrc.example.com" "$FABLO_NETWORK_ROOT/fabric-config/crypto-config/"

  printItalics "Generating crypto material for anganwadi" "U1F512"
  certsGenerate "$FABLO_NETWORK_ROOT/fabric-config" "crypto-config-anganwadi.yaml" "peerOrganizations/anganwadi.example.com" "$FABLO_NETWORK_ROOT/fabric-config/crypto-config/"

  printItalics "Generating crypto material for auditors" "U1F512"
  certsGenerate "$FABLO_NETWORK_ROOT/fabric-config" "crypto-config-auditors.yaml" "peerOrganizations/auditors.example.com" "$FABLO_NETWORK_ROOT/fabric-config/crypto-config/"

  printItalics "Generating crypto material for itadmins" "U1F512"
  certsGenerate "$FABLO_NETWORK_ROOT/fabric-config" "crypto-config-itadmins.yaml" "peerOrganizations/itadmins.example.com" "$FABLO_NETWORK_ROOT/fabric-config/crypto-config/"

  printItalics "Generating genesis block for group orderergroup" "U1F3E0"
  genesisBlockCreate "$FABLO_NETWORK_ROOT/fabric-config" "$FABLO_NETWORK_ROOT/fabric-config/config" "OrderergroupGenesis"

  # Create directories to avoid permission errors on linux
  mkdir -p "$FABLO_NETWORK_ROOT/fabric-config/chaincode-packages"
  mkdir -p "$FABLO_NETWORK_ROOT/fabric-config/config"
}

startNetwork() {
  printHeadline "Starting network" "U1F680"
  (cd "$FABLO_NETWORK_ROOT"/fabric-docker && docker compose up -d)
  sleep 4
}

generateChannelsArtifacts() {
  printHeadline "Generating config for 'mychannel'" "U1F913"
  createChannelTx "mychannel" "$FABLO_NETWORK_ROOT/fabric-config" "Mychannel" "$FABLO_NETWORK_ROOT/fabric-config/config"
}

installChannels() {
  printHeadline "Creating 'mychannel' on nrc/peer0" "U1F63B"
  docker exec -i cli.nrc.example.com bash -c "source scripts/channel_fns.sh; createChannelAndJoinTls 'mychannel' 'nrcMSP' 'peer0.nrc.example.com:7041' 'crypto/users/Admin@nrc.example.com/msp' 'crypto/users/Admin@nrc.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"

  printItalics "Joining 'mychannel' on nrc/peer1" "U1F638"
  docker exec -i cli.nrc.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'nrcMSP' 'peer1.nrc.example.com:7042' 'crypto/users/Admin@nrc.example.com/msp' 'crypto/users/Admin@nrc.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on anganwadi/peer0" "U1F638"
  docker exec -i cli.anganwadi.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'anganwadiMSP' 'peer0.anganwadi.example.com:7061' 'crypto/users/Admin@anganwadi.example.com/msp' 'crypto/users/Admin@anganwadi.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on anganwadi/peer1" "U1F638"
  docker exec -i cli.anganwadi.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'anganwadiMSP' 'peer1.anganwadi.example.com:7062' 'crypto/users/Admin@anganwadi.example.com/msp' 'crypto/users/Admin@anganwadi.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on auditors/peer0" "U1F638"
  docker exec -i cli.auditors.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'auditorsMSP' 'peer0.auditors.example.com:7081' 'crypto/users/Admin@auditors.example.com/msp' 'crypto/users/Admin@auditors.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on auditors/peer1" "U1F638"
  docker exec -i cli.auditors.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'auditorsMSP' 'peer1.auditors.example.com:7082' 'crypto/users/Admin@auditors.example.com/msp' 'crypto/users/Admin@auditors.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on itadmins/peer0" "U1F638"
  docker exec -i cli.itadmins.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'itadminsMSP' 'peer0.itadmins.example.com:7101' 'crypto/users/Admin@itadmins.example.com/msp' 'crypto/users/Admin@itadmins.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
  printItalics "Joining 'mychannel' on itadmins/peer1" "U1F638"
  docker exec -i cli.itadmins.example.com bash -c "source scripts/channel_fns.sh; fetchChannelAndJoinTls 'mychannel' 'itadminsMSP' 'peer1.itadmins.example.com:7102' 'crypto/users/Admin@itadmins.example.com/msp' 'crypto/users/Admin@itadmins.example.com/tls' 'crypto-orderer/tlsca.orderer.example.com-cert.pem' 'orderer0.orderergroup.orderer.example.com:7030';"
}

installChaincodes() {
  if [ -n "$(ls "$CHAINCODES_BASE_DIR/./chaincode/requestfunds")" ]; then
    local version="0.0.1"
    printHeadline "Packaging chaincode 'requestfunds'" "U1F60E"
    chaincodeBuild "requestfunds" "golang" "$CHAINCODES_BASE_DIR/./chaincode/requestfunds" "16"
    chaincodePackage "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "golang" printHeadline "Installing 'requestfunds' for nrc" "U1F60E"
    chaincodeInstall "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeInstall "cli.nrc.example.com" "peer1.nrc.example.com:7042" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeApprove "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
    printHeadline "Installing 'requestfunds' for anganwadi" "U1F60E"
    chaincodeInstall "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeInstall "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeApprove "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
    printHeadline "Installing 'requestfunds' for auditors" "U1F60E"
    chaincodeInstall "cli.auditors.example.com" "peer0.auditors.example.com:7081" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeInstall "cli.auditors.example.com" "peer1.auditors.example.com:7082" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeApprove "cli.auditors.example.com" "peer0.auditors.example.com:7081" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
    printHeadline "Installing 'requestfunds' for itadmins" "U1F60E"
    chaincodeInstall "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeInstall "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
    chaincodeApprove "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
    printItalics "Committing chaincode 'requestfunds' on channel 'mychannel' as 'nrc'" "U1F618"
    chaincodeCommit "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "peer0.nrc.example.com:7041,peer0.anganwadi.example.com:7061,peer0.auditors.example.com:7081,peer0.itadmins.example.com:7101" "crypto-peer/peer0.nrc.example.com/tls/ca.crt,crypto-peer/peer0.anganwadi.example.com/tls/ca.crt,crypto-peer/peer0.auditors.example.com/tls/ca.crt,crypto-peer/peer0.itadmins.example.com/tls/ca.crt" ""
  else
    echo "Warning! Skipping chaincode 'requestfunds' installation. Chaincode directory is empty."
    echo "Looked in dir: '$CHAINCODES_BASE_DIR/./chaincode/requestfunds'"
  fi

}

installChaincode() {
  local chaincodeName="$1"
  if [ -z "$chaincodeName" ]; then
    echo "Error: chaincode name is not provided"
    exit 1
  fi

  local version="$2"
  if [ -z "$version" ]; then
    echo "Error: chaincode version is not provided"
    exit 1
  fi

  if [ "$chaincodeName" = "requestfunds" ]; then
    if [ -n "$(ls "$CHAINCODES_BASE_DIR/./chaincode/requestfunds")" ]; then
      printHeadline "Packaging chaincode 'requestfunds'" "U1F60E"
      chaincodeBuild "requestfunds" "golang" "$CHAINCODES_BASE_DIR/./chaincode/requestfunds" "16"
      chaincodePackage "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "golang" printHeadline "Installing 'requestfunds' for nrc" "U1F60E"
      chaincodeInstall "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.nrc.example.com" "peer1.nrc.example.com:7042" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for anganwadi" "U1F60E"
      chaincodeInstall "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for auditors" "U1F60E"
      chaincodeInstall "cli.auditors.example.com" "peer0.auditors.example.com:7081" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.auditors.example.com" "peer1.auditors.example.com:7082" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.auditors.example.com" "peer0.auditors.example.com:7081" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for itadmins" "U1F60E"
      chaincodeInstall "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printItalics "Committing chaincode 'requestfunds' on channel 'mychannel' as 'nrc'" "U1F618"
      chaincodeCommit "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "peer0.nrc.example.com:7041,peer0.anganwadi.example.com:7061,peer0.auditors.example.com:7081,peer0.itadmins.example.com:7101" "crypto-peer/peer0.nrc.example.com/tls/ca.crt,crypto-peer/peer0.anganwadi.example.com/tls/ca.crt,crypto-peer/peer0.auditors.example.com/tls/ca.crt,crypto-peer/peer0.itadmins.example.com/tls/ca.crt" ""

    else
      echo "Warning! Skipping chaincode 'requestfunds' install. Chaincode directory is empty."
      echo "Looked in dir: '$CHAINCODES_BASE_DIR/./chaincode/requestfunds'"
    fi
  fi
}

runDevModeChaincode() {
  local chaincodeName=$1
  if [ -z "$chaincodeName" ]; then
    echo "Error: chaincode name is not provided"
    exit 1
  fi

  if [ "$chaincodeName" = "requestfunds" ]; then
    local version="0.0.1"
    printHeadline "Approving 'requestfunds' for nrc (dev mode)" "U1F60E"
    chaincodeApprove "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "0.0.1" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "" ""
    printHeadline "Approving 'requestfunds' for anganwadi (dev mode)" "U1F60E"
    chaincodeApprove "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "mychannel" "requestfunds" "0.0.1" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "" ""
    printHeadline "Approving 'requestfunds' for auditors (dev mode)" "U1F60E"
    chaincodeApprove "cli.auditors.example.com" "peer0.auditors.example.com:7081" "mychannel" "requestfunds" "0.0.1" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "" ""
    printHeadline "Approving 'requestfunds' for itadmins (dev mode)" "U1F60E"
    chaincodeApprove "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "mychannel" "requestfunds" "0.0.1" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "" ""
    printItalics "Committing chaincode 'requestfunds' on channel 'mychannel' as 'nrc' (dev mode)" "U1F618"
    chaincodeCommit "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "0.0.1" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "" "peer0.nrc.example.com:7041,peer0.anganwadi.example.com:7061,peer0.auditors.example.com:7081,peer0.itadmins.example.com:7101" "" ""

  fi
}

upgradeChaincode() {
  local chaincodeName="$1"
  if [ -z "$chaincodeName" ]; then
    echo "Error: chaincode name is not provided"
    exit 1
  fi

  local version="$2"
  if [ -z "$version" ]; then
    echo "Error: chaincode version is not provided"
    exit 1
  fi

  if [ "$chaincodeName" = "requestfunds" ]; then
    if [ -n "$(ls "$CHAINCODES_BASE_DIR/./chaincode/requestfunds")" ]; then
      printHeadline "Packaging chaincode 'requestfunds'" "U1F60E"
      chaincodeBuild "requestfunds" "golang" "$CHAINCODES_BASE_DIR/./chaincode/requestfunds" "16"
      chaincodePackage "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "golang" printHeadline "Installing 'requestfunds' for nrc" "U1F60E"
      chaincodeInstall "cli.nrc.example.com" "peer0.nrc.example.com:7041" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.nrc.example.com" "peer1.nrc.example.com:7042" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for anganwadi" "U1F60E"
      chaincodeInstall "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for auditors" "U1F60E"
      chaincodeInstall "cli.auditors.example.com" "peer0.auditors.example.com:7081" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.auditors.example.com" "peer1.auditors.example.com:7082" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.auditors.example.com" "peer0.auditors.example.com:7081" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printHeadline "Installing 'requestfunds' for itadmins" "U1F60E"
      chaincodeInstall "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeInstall "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "requestfunds" "$version" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
      chaincodeApprove "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" ""
      printItalics "Committing chaincode 'requestfunds' on channel 'mychannel' as 'nrc'" "U1F618"
      chaincodeCommit "cli.nrc.example.com" "peer0.nrc.example.com:7041" "mychannel" "requestfunds" "$version" "orderer0.orderergroup.orderer.example.com:7030" "OR('nrcMSP.member', 'anganwadiMSP.member', 'auditorsMSP.member', 'itadminsMSP.member')" "false" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "peer0.nrc.example.com:7041,peer0.anganwadi.example.com:7061,peer0.auditors.example.com:7081,peer0.itadmins.example.com:7101" "crypto-peer/peer0.nrc.example.com/tls/ca.crt,crypto-peer/peer0.anganwadi.example.com/tls/ca.crt,crypto-peer/peer0.auditors.example.com/tls/ca.crt,crypto-peer/peer0.itadmins.example.com/tls/ca.crt" ""

    else
      echo "Warning! Skipping chaincode 'requestfunds' upgrade. Chaincode directory is empty."
      echo "Looked in dir: '$CHAINCODES_BASE_DIR/./chaincode/requestfunds'"
    fi
  fi
}

notifyOrgsAboutChannels() {

  printHeadline "Creating new channel config blocks" "U1F537"
  createNewChannelUpdateTx "mychannel" "nrcMSP" "Mychannel" "$FABLO_NETWORK_ROOT/fabric-config" "$FABLO_NETWORK_ROOT/fabric-config/config"
  createNewChannelUpdateTx "mychannel" "anganwadiMSP" "Mychannel" "$FABLO_NETWORK_ROOT/fabric-config" "$FABLO_NETWORK_ROOT/fabric-config/config"
  createNewChannelUpdateTx "mychannel" "auditorsMSP" "Mychannel" "$FABLO_NETWORK_ROOT/fabric-config" "$FABLO_NETWORK_ROOT/fabric-config/config"
  createNewChannelUpdateTx "mychannel" "itadminsMSP" "Mychannel" "$FABLO_NETWORK_ROOT/fabric-config" "$FABLO_NETWORK_ROOT/fabric-config/config"

  printHeadline "Notyfing orgs about channels" "U1F4E2"
  notifyOrgAboutNewChannelTls "mychannel" "nrcMSP" "cli.nrc.example.com" "peer0.nrc.example.com" "orderer0.orderergroup.orderer.example.com:7030" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
  notifyOrgAboutNewChannelTls "mychannel" "anganwadiMSP" "cli.anganwadi.example.com" "peer0.anganwadi.example.com" "orderer0.orderergroup.orderer.example.com:7030" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
  notifyOrgAboutNewChannelTls "mychannel" "auditorsMSP" "cli.auditors.example.com" "peer0.auditors.example.com" "orderer0.orderergroup.orderer.example.com:7030" "crypto-orderer/tlsca.orderer.example.com-cert.pem"
  notifyOrgAboutNewChannelTls "mychannel" "itadminsMSP" "cli.itadmins.example.com" "peer0.itadmins.example.com" "orderer0.orderergroup.orderer.example.com:7030" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  printHeadline "Deleting new channel config blocks" "U1F52A"
  deleteNewChannelUpdateTx "mychannel" "nrcMSP" "cli.nrc.example.com"
  deleteNewChannelUpdateTx "mychannel" "anganwadiMSP" "cli.anganwadi.example.com"
  deleteNewChannelUpdateTx "mychannel" "auditorsMSP" "cli.auditors.example.com"
  deleteNewChannelUpdateTx "mychannel" "itadminsMSP" "cli.itadmins.example.com"

}

printStartSuccessInfo() {
  printHeadline "Done! Enjoy your fresh network" "U1F984"
}

stopNetwork() {
  printHeadline "Stopping network" "U1F68F"
  (cd "$FABLO_NETWORK_ROOT"/fabric-docker && docker compose stop)
  sleep 4
}

networkDown() {
  printHeadline "Destroying network" "U1F916"
  (cd "$FABLO_NETWORK_ROOT"/fabric-docker && docker compose down)

  printf "Removing chaincode containers & images... \U1F5D1 \n"
  for container in $(docker ps -a | grep "dev-peer0.nrc.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer0.nrc.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer1.nrc.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer1.nrc.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer0.anganwadi.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer0.anganwadi.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer1.anganwadi.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer1.anganwadi.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer0.auditors.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer0.auditors.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer1.auditors.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer1.auditors.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer0.itadmins.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer0.itadmins.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done
  for container in $(docker ps -a | grep "dev-peer1.itadmins.example.com-requestfunds" | awk '{print $1}'); do
    echo "Removing container $container..."
    docker rm -f "$container" || echo "docker rm of $container failed. Check if all fabric dockers properly was deleted"
  done
  for image in $(docker images "dev-peer1.itadmins.example.com-requestfunds*" -q); do
    echo "Removing image $image..."
    docker rmi "$image" || echo "docker rmi of $image failed. Check if all fabric dockers properly was deleted"
  done

  printf "Removing generated configs... \U1F5D1 \n"
  rm -rf "$FABLO_NETWORK_ROOT/fabric-config/config"
  rm -rf "$FABLO_NETWORK_ROOT/fabric-config/crypto-config"
  rm -rf "$FABLO_NETWORK_ROOT/fabric-config/chaincode-packages"

  printHeadline "Done! Network was purged" "U1F5D1"
}
