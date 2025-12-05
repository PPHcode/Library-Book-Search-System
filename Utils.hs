module Utils where

import Data.Char (isSpace, toLower)

-- Remove leading and trailing whitespace
trim :: String -> String
trim = f . f
  where
    f = reverse . dropWhile isSpace

-- Simple split on a character (no special CSV handling)
splitOn :: Char -> String -> [String]
splitOn _ "" = [""]
splitOn c (x:xs)
  | x == c    = "" : rest
  | otherwise = (x : head rest) : tail rest
  where
    rest = splitOn c xs

-- Safe version of read
safeRead :: Read a => String -> Maybe a
safeRead s =
  case reads s of
    [(x, "")] -> Just x
    _         -> Nothing

-- Convert entire string to lower-case
toLowerString :: String -> String
toLowerString = map toLower
