module DataTypes where

data Status = Available | Borrowed
  deriving (Show, Eq)

data Book = Book
  { bId       :: Int
  , bTitle    :: String
  , bAuthor   :: String
  , bYear     :: Int
  , bCategory :: String
  , bStatus   :: Status
  } deriving (Show, Eq)
