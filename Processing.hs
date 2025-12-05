module Processing where

import DataTypes
import Utils

import Data.List (isInfixOf, groupBy, sortOn)
import Data.Function (on)


-- Parsing
------------------------------------------------------------

-- Convert string to Status
statusFromString :: String -> Maybe Status
statusFromString s =
  case toLowerString (trim s) of
    "available" -> Just Available
    "borrowed"  -> Just Borrowed
    _           -> Nothing

-- Parse one CSV line into a Book
-- Expected format:
-- id,title,author,year,category,status
parseBook :: String -> Maybe Book
parseBook line =
  case splitOn ',' line of
    (idStr:titleStr:authorStr:yearStr:catStr:statusStr:_) -> do
      bid  <- safeRead (trim idStr)
      yr   <- safeRead (trim yearStr)
      st   <- statusFromString statusStr
      let title = trim titleStr
          auth  = trim authorStr
          cat   = trim catStr
      return (Book bid title auth yr cat st)
    _ -> Nothing


-- Search and Filter Functions (Pure)
------------------------------------------------------------

-- Case-insensitive substring match
containsCI :: String -> String -> Bool
containsCI sub str =
  let sub' = toLowerString (trim sub)
      str' = toLowerString str
  in sub' `isInfixOf` str'

searchByTitle :: String -> [Book] -> [Book]
searchByTitle q =
  filter (\b -> containsCI q (bTitle b))

searchByAuthor :: String -> [Book] -> [Book]
searchByAuthor q =
  filter (\b -> containsCI q (bAuthor b))

filterByYearRange :: Int -> Int -> [Book] -> [Book]
filterByYearRange y1 y2 =
  filter (\b -> bYear b >= y1 && bYear b <= y2)

filterByCategory :: String -> [Book] -> [Book]
filterByCategory cat =
  filter (\b -> toLowerString (bCategory b) == toLowerString (trim cat))

-- Compute simple "books per category" stats
booksPerCategory :: [Book] -> [(String, Int)]
booksPerCategory books =
  let sorted     = sortOn bCategory books
      grouped    = groupBy ((==) `on` bCategory) sorted
      toPair bs  = (bCategory (head bs), length bs)
  in map toPair grouped
