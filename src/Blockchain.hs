module Blockchain where

import Control.Monad
import Data.Word
import HashTree
import Hashable32
import PPrint
import Utils

type Address = Hash
type Amount = Word32

coin :: Amount
coin = 1000

data Transaction = Tx
  { txFrom :: Address,
    txTo :: Address,
    txAmount :: Amount
  }
  deriving (Show)

instance Hashable Transaction where
  hash (Tx a b c) = hash [hash a, hash b, hash c]

data Block = Block
  { blockHdr :: BlockHeader,
    blockTxs :: [Transaction]
  }

instance Show Block where
  show (Block hdr txs) = unlines (show hdr : map show txs)

instance Hashable Block where
  hash = hash . blockHdr

data BlockHeader = BlockHeader
  { parent :: Hash,
    coinbase :: Transaction,
    txroot :: Hash, -- root of the Merkle tree
    nonce :: Hash
  }
  deriving (Show)

instance Hashable BlockHeader where
  hash (BlockHeader p c r n) = hash [p, hash c, r, n]

difficulty :: Integer
difficulty = 5

blockReward :: Amount
blockReward = 50 * coin

coinbaseTx :: Address -> Transaction
coinbaseTx miner = Tx {txFrom = 0, txTo = miner, txAmount = blockReward}

validNonce :: BlockHeader -> Bool
validNonce b = hash b `mod` (2 ^ difficulty) == 0

type Miner = Address

type Nonce = Word32

mineBlock :: Miner -> Hash -> [Transaction] -> Block
mineBlock miner parent txs = Block (mine miner parent txs 0) txs

mine :: Miner -> Hash -> [Transaction] -> Nonce -> BlockHeader
mine m p t i =
  let cb = coinbaseTx m
      txroot = treeHash $ buildTree $ cb : t
      header = BlockHeader p cb txroot i
   in if validNonce header then header else mine m p t (i + 1)
