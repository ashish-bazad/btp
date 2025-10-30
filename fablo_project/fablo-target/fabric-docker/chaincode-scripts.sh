#!/usr/bin/env bash

chaincodeList() {
  if [ "$#" -ne 2 ]; then
    echo "Expected 2 parameters for chaincode list, but got: $*"
    exit 1

  elif [ "$1" = "peer0.nrc.example.com" ]; then

    peerChaincodeListTls "cli.nrc.example.com" "peer0.nrc.example.com:7041" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer1.nrc.example.com" ]
  then

    peerChaincodeListTls "cli.nrc.example.com" "peer1.nrc.example.com:7042" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer0.anganwadi.example.com" ]
  then

    peerChaincodeListTls "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer1.anganwadi.example.com" ]
  then

    peerChaincodeListTls "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer0.auditors.example.com" ]
  then

    peerChaincodeListTls "cli.auditors.example.com" "peer0.auditors.example.com:7081" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer1.auditors.example.com" ]
  then

    peerChaincodeListTls "cli.auditors.example.com" "peer1.auditors.example.com:7082" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer0.itadmins.example.com" ]
  then

    peerChaincodeListTls "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  elif
    [ "$1" = "peer1.itadmins.example.com" ]
  then

    peerChaincodeListTls "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "$2" "crypto-orderer/tlsca.orderer.example.com-cert.pem" # Third argument is channel name

  else

    echo "Fail to call listChaincodes. No peer or channel found. Provided peer: $1, channel: $2"
    exit 1

  fi
}

# Function to perform chaincode invoke. Accepts 5 parameters:
#   1. comma-separated peers
#   2. channel name
#   3. chaincode name
#   4. chaincode command
#   5. transient data (optional)
chaincodeInvoke() {
  if [ "$#" -ne 4 ] && [ "$#" -ne 5 ]; then
    echo "Expected 4 or 5 parameters for chaincode list, but got: $*"
    echo "Usage: fablo chaincode invoke <peer_domains_comma_separated> <channel_name> <chaincode_name> <command> [transient]"
    exit 1
  fi
  cli=""
  peer_addresses=""

  peer_certs=""

  if [[ "$1" == *"peer0.nrc.example.com"* ]]; then
    cli="cli.nrc.example.com"
    peer_addresses="$peer_addresses,peer0.nrc.example.com:7041"

    peer_certs="$peer_certs,crypto/peers/peer0.nrc.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer1.nrc.example.com"* ]]; then
    cli="cli.nrc.example.com"
    peer_addresses="$peer_addresses,peer1.nrc.example.com:7042"

    peer_certs="$peer_certs,crypto/peers/peer1.nrc.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer0.anganwadi.example.com"* ]]; then
    cli="cli.anganwadi.example.com"
    peer_addresses="$peer_addresses,peer0.anganwadi.example.com:7061"

    peer_certs="$peer_certs,crypto/peers/peer0.anganwadi.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer1.anganwadi.example.com"* ]]; then
    cli="cli.anganwadi.example.com"
    peer_addresses="$peer_addresses,peer1.anganwadi.example.com:7062"

    peer_certs="$peer_certs,crypto/peers/peer1.anganwadi.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer0.auditors.example.com"* ]]; then
    cli="cli.auditors.example.com"
    peer_addresses="$peer_addresses,peer0.auditors.example.com:7081"

    peer_certs="$peer_certs,crypto/peers/peer0.auditors.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer1.auditors.example.com"* ]]; then
    cli="cli.auditors.example.com"
    peer_addresses="$peer_addresses,peer1.auditors.example.com:7082"

    peer_certs="$peer_certs,crypto/peers/peer1.auditors.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer0.itadmins.example.com"* ]]; then
    cli="cli.itadmins.example.com"
    peer_addresses="$peer_addresses,peer0.itadmins.example.com:7101"

    peer_certs="$peer_certs,crypto/peers/peer0.itadmins.example.com/tls/ca.crt"

  fi
  if [[ "$1" == *"peer1.itadmins.example.com"* ]]; then
    cli="cli.itadmins.example.com"
    peer_addresses="$peer_addresses,peer1.itadmins.example.com:7102"

    peer_certs="$peer_certs,crypto/peers/peer1.itadmins.example.com/tls/ca.crt"

  fi
  if [ -z "$peer_addresses" ]; then
    echo "Unknown peers: $1"
    exit 1
  fi

  if [ "$2" = "mychannel" ]; then
    ca_cert="crypto-orderer/tlsca.orderer.example.com-cert.pem"
  fi

  peerChaincodeInvokeTls "$cli" "${peer_addresses:1}" "$2" "$3" "$4" "$5" "${peer_certs:1}" "$ca_cert"

}
