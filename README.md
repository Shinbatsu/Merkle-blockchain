# Merkle Blockchain

A minimal blockchain and Merkle tree implementation in Haskell.  
This project demonstrates the core building blocks of blockchain technology, including:

- Merkle tree construction and visualization
- Merkle proofs and proof verification
- Block mining and chain validation
- Transaction handling and receipts
- Simple proof-of-work simulation
- Functional and type-safe design using Haskell

This is an **educational project** intended to illustrate how blockchains work under the hood.

# How to use this thing

## 1. Define addresses and transactions
$ let alice = hash "Alice"
$ let bob = hash "Bob"

$ let tx1 = Tx alice bob 100
$ let tx2 = Tx bob alice 50

## 2. Mine a block
$ let genesisHash = 0  -- for first block
$ let miner = hash "Miner1"

$ let block = mineBlock miner genesisHash [tx1, tx2]

## 3. Validate the chain
$ validChain [block]  -- True if valid

## 4. Generate transaction receipts
$ let (block2, receipts) = mineTransactions miner (hash block) [tx1, tx2]

## 5. Validate a transaction receipt
$ validateReceipt (head receipts) (blockHdr block2)

## 6. Print blocks/transactions
$ putStrLn $ pprBlock block ""
$ putStrLn $ pprTx tx1 ""