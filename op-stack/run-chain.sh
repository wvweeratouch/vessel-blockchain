#!/usr/bin/env bash
# Vessel Oracle — OP Stack chain (Chain ID: 20260619) on Sepolia L1
# Run: bash op-stack/run-chain.sh

CHAIN_ID=20260619
DATADIR="$HOME/.vessel-chain"
PORT=8545
AUTHRPC_PORT=8551

mkdir -p "$DATADIR"

# Init geth with genesis
if [ ! -d "$DATADIR/geth" ]; then
  echo "Initializing chain $CHAIN_ID..."
  geth init --datadir "$DATADIR" op-stack/genesis.json
fi

# Start geth
exec geth \
  --datadir "$DATADIR" \
  --networkid $CHAIN_ID \
  --http \
  --http.addr 0.0.0.0 \
  --http.port $PORT \
  --http.api eth,net,web3,txpool \
  --http.corsdomain "*" \
  --ws \
  --ws.addr 0.0.0.0 \
  --ws.port 8546 \
  --ws.api eth,net,web3 \
  --authrpc.port $AUTHRPC_PORT \
  --authrpc.addr localhost \
  --authrpc.vhosts localhost \
  --authrpc.jwtsecret "$DATADIR/jwt.txt" \
  --syncmode full \
  --gcmode archive \
  --verbosity 3
