#!/usr/bin/env bash

source "$FABLO_NETWORK_ROOT/fabric-docker/scripts/channel-query-functions.sh"

set -eu

channelQuery() {
  echo "-> Channel query: " + "$@"

  if [ "$#" -eq 1 ]; then
    printChannelsHelp

  elif [ "$1" = "list" ] && [ "$2" = "nrc" ] && [ "$3" = "peer0" ]; then

    peerChannelListTls "cli.nrc.example.com" "peer0.nrc.example.com:7041" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "nrc" ] && [ "$3" = "peer1" ]
  then

    peerChannelListTls "cli.nrc.example.com" "peer1.nrc.example.com:7042" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "anganwadi" ] && [ "$3" = "peer0" ]
  then

    peerChannelListTls "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "anganwadi" ] && [ "$3" = "peer1" ]
  then

    peerChannelListTls "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "auditors" ] && [ "$3" = "peer0" ]
  then

    peerChannelListTls "cli.auditors.example.com" "peer0.auditors.example.com:7081" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "auditors" ] && [ "$3" = "peer1" ]
  then

    peerChannelListTls "cli.auditors.example.com" "peer1.auditors.example.com:7082" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "itadmins" ] && [ "$3" = "peer0" ]
  then

    peerChannelListTls "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif
    [ "$1" = "list" ] && [ "$2" = "itadmins" ] && [ "$3" = "peer1" ]
  then

    peerChannelListTls "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif

    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "nrc" ] && [ "$4" = "peer0" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.nrc.example.com" "peer0.nrc.example.com:7041" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "nrc" ] && [ "$5" = "peer0" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.nrc.example.com" "$TARGET_FILE" "peer0.nrc.example.com:7041" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "nrc" ] && [ "$5" = "peer0" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.nrc.example.com" "${BLOCK_NAME}" "peer0.nrc.example.com:7041" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "nrc" ] && [ "$4" = "peer1" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.nrc.example.com" "peer1.nrc.example.com:7042" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "nrc" ] && [ "$5" = "peer1" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.nrc.example.com" "$TARGET_FILE" "peer1.nrc.example.com:7042" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "nrc" ] && [ "$5" = "peer1" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.nrc.example.com" "${BLOCK_NAME}" "peer1.nrc.example.com:7042" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "anganwadi" ] && [ "$4" = "peer0" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.anganwadi.example.com" "peer0.anganwadi.example.com:7061" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "anganwadi" ] && [ "$5" = "peer0" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.anganwadi.example.com" "$TARGET_FILE" "peer0.anganwadi.example.com:7061" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "anganwadi" ] && [ "$5" = "peer0" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.anganwadi.example.com" "${BLOCK_NAME}" "peer0.anganwadi.example.com:7061" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "anganwadi" ] && [ "$4" = "peer1" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.anganwadi.example.com" "peer1.anganwadi.example.com:7062" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "anganwadi" ] && [ "$5" = "peer1" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.anganwadi.example.com" "$TARGET_FILE" "peer1.anganwadi.example.com:7062" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "anganwadi" ] && [ "$5" = "peer1" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.anganwadi.example.com" "${BLOCK_NAME}" "peer1.anganwadi.example.com:7062" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "auditors" ] && [ "$4" = "peer0" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.auditors.example.com" "peer0.auditors.example.com:7081" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "auditors" ] && [ "$5" = "peer0" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.auditors.example.com" "$TARGET_FILE" "peer0.auditors.example.com:7081" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "auditors" ] && [ "$5" = "peer0" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.auditors.example.com" "${BLOCK_NAME}" "peer0.auditors.example.com:7081" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "auditors" ] && [ "$4" = "peer1" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.auditors.example.com" "peer1.auditors.example.com:7082" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "auditors" ] && [ "$5" = "peer1" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.auditors.example.com" "$TARGET_FILE" "peer1.auditors.example.com:7082" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "auditors" ] && [ "$5" = "peer1" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.auditors.example.com" "${BLOCK_NAME}" "peer1.auditors.example.com:7082" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "itadmins" ] && [ "$4" = "peer0" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.itadmins.example.com" "peer0.itadmins.example.com:7101" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "itadmins" ] && [ "$5" = "peer0" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.itadmins.example.com" "$TARGET_FILE" "peer0.itadmins.example.com:7101" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "itadmins" ] && [ "$5" = "peer0" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.itadmins.example.com" "${BLOCK_NAME}" "peer0.itadmins.example.com:7101" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  elif
    [ "$1" = "getinfo" ] && [ "$2" = "mychannel" ] && [ "$3" = "itadmins" ] && [ "$4" = "peer1" ]
  then

    peerChannelGetInfoTls "mychannel" "cli.itadmins.example.com" "peer1.itadmins.example.com:7102" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$2" = "config" ] && [ "$3" = "mychannel" ] && [ "$4" = "itadmins" ] && [ "$5" = "peer1" ]; then
    TARGET_FILE=${6:-"$channel-config.json"}

    peerChannelFetchConfigTls "mychannel" "cli.itadmins.example.com" "$TARGET_FILE" "peer1.itadmins.example.com:7102" "crypto-orderer/tlsca.orderer.example.com-cert.pem"

  elif [ "$1" = "fetch" ] && [ "$3" = "mychannel" ] && [ "$4" = "itadmins" ] && [ "$5" = "peer1" ]; then
    BLOCK_NAME=$2
    TARGET_FILE=${6:-"$BLOCK_NAME.block"}

    peerChannelFetchBlockTls "mychannel" "cli.itadmins.example.com" "${BLOCK_NAME}" "peer1.itadmins.example.com:7102" "crypto-orderer/tlsca.orderer.example.com-cert.pem" "$TARGET_FILE"

  else

    echo "$@"
    echo "$1, $2, $3, $4, $5, $6, $7, $#"
    printChannelsHelp
  fi

}

printChannelsHelp() {
  echo "Channel management commands:"
  echo ""

  echo "fablo channel list nrc peer0"
  echo -e "\t List channels on 'peer0' of 'nrc'".
  echo ""

  echo "fablo channel list nrc peer1"
  echo -e "\t List channels on 'peer1' of 'nrc'".
  echo ""

  echo "fablo channel list anganwadi peer0"
  echo -e "\t List channels on 'peer0' of 'anganwadi'".
  echo ""

  echo "fablo channel list anganwadi peer1"
  echo -e "\t List channels on 'peer1' of 'anganwadi'".
  echo ""

  echo "fablo channel list auditors peer0"
  echo -e "\t List channels on 'peer0' of 'auditors'".
  echo ""

  echo "fablo channel list auditors peer1"
  echo -e "\t List channels on 'peer1' of 'auditors'".
  echo ""

  echo "fablo channel list itadmins peer0"
  echo -e "\t List channels on 'peer0' of 'itadmins'".
  echo ""

  echo "fablo channel list itadmins peer1"
  echo -e "\t List channels on 'peer1' of 'itadmins'".
  echo ""

  echo "fablo channel getinfo mychannel nrc peer0"
  echo -e "\t Get channel info on 'peer0' of 'nrc'".
  echo ""
  echo "fablo channel fetch config mychannel nrc peer0 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer0' of 'nrc'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel nrc peer0 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer0' of 'nrc'".
  echo ""

  echo "fablo channel getinfo mychannel nrc peer1"
  echo -e "\t Get channel info on 'peer1' of 'nrc'".
  echo ""
  echo "fablo channel fetch config mychannel nrc peer1 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer1' of 'nrc'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel nrc peer1 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer1' of 'nrc'".
  echo ""

  echo "fablo channel getinfo mychannel anganwadi peer0"
  echo -e "\t Get channel info on 'peer0' of 'anganwadi'".
  echo ""
  echo "fablo channel fetch config mychannel anganwadi peer0 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer0' of 'anganwadi'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel anganwadi peer0 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer0' of 'anganwadi'".
  echo ""

  echo "fablo channel getinfo mychannel anganwadi peer1"
  echo -e "\t Get channel info on 'peer1' of 'anganwadi'".
  echo ""
  echo "fablo channel fetch config mychannel anganwadi peer1 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer1' of 'anganwadi'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel anganwadi peer1 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer1' of 'anganwadi'".
  echo ""

  echo "fablo channel getinfo mychannel auditors peer0"
  echo -e "\t Get channel info on 'peer0' of 'auditors'".
  echo ""
  echo "fablo channel fetch config mychannel auditors peer0 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer0' of 'auditors'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel auditors peer0 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer0' of 'auditors'".
  echo ""

  echo "fablo channel getinfo mychannel auditors peer1"
  echo -e "\t Get channel info on 'peer1' of 'auditors'".
  echo ""
  echo "fablo channel fetch config mychannel auditors peer1 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer1' of 'auditors'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel auditors peer1 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer1' of 'auditors'".
  echo ""

  echo "fablo channel getinfo mychannel itadmins peer0"
  echo -e "\t Get channel info on 'peer0' of 'itadmins'".
  echo ""
  echo "fablo channel fetch config mychannel itadmins peer0 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer0' of 'itadmins'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel itadmins peer0 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer0' of 'itadmins'".
  echo ""

  echo "fablo channel getinfo mychannel itadmins peer1"
  echo -e "\t Get channel info on 'peer1' of 'itadmins'".
  echo ""
  echo "fablo channel fetch config mychannel itadmins peer1 [file-name.json]"
  echo -e "\t Download latest config block and save it. Uses first peer 'peer1' of 'itadmins'".
  echo ""
  echo "fablo channel fetch <newest|oldest|block-number> mychannel itadmins peer1 [file name]"
  echo -e "\t Fetch a block with given number and save it. Uses first peer 'peer1' of 'itadmins'".
  echo ""

}
