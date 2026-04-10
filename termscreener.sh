#!/bin/bash

# Clear layar biar rapi
clear

echo "======================================"
echo "🚀 CRYPTO TOKEN TRACKER (CLI) 🚀"
echo "======================================"
echo -n "Paste Contract Address Token: "
read address

# CA Input
if [ -z "$address" ]; then
    echo "⚠️ Address nggak boleh kosong yah Ganteng"
    exit 1
fi

echo -e "\n⏳ Tunggu Sebentar Ganteng ...."

# API DexScreener Hit
response=$(curl -s "https://api.dexscreener.com/latest/dex/tokens/$address")

# Token Check
pairs=$(echo "$response" | jq '.pairs')
if [ "$pairs" == "null" ] || [ "$pairs" == "[]" ]; then
    echo "❌ Address nya yang bener yh Ganteng ..."
    exit 1
fi

# JSON Parsing
name=$(echo "$response" | jq -r '.pairs[0].baseToken.name')
symbol=$(echo "$response" | jq -r '.pairs[0].baseToken.symbol')
price=$(echo "$response" | jq -r '.pairs[0].priceUsd')
price_native=$(echo "$response" | jq -r '.pairs[0].priceNative')
chain=$(echo "$response" | jq -r '.pairs[0].chainId')
dex=$(echo "$response" | jq -r '.pairs[0].dexId')
vol24h=$(echo "$response" | jq -r '.pairs[0].volume.h24')
fdv=$(echo "$response" | jq -r '.pairs[0].fdv')
change24h=$(echo "$response" | jq -r '.pairs[0].priceChange.h24')

# Menu
echo "======================================"
echo "📊 INFO TOKEN: $name ($symbol)"
echo "======================================"
echo "⛓️  Chain   : $chain"
echo "🏦 DEX        : $dex"
echo "💵 Harga (USD): \$$price"
echo "🪙 Harga (Nat): $price_native"
echo "📈 Change 24h : $change24h%"
echo "🔥 Vol 24h    : \$$vol24h"
echo "💎 FDV        : \$$fdv"
echo "======================================"