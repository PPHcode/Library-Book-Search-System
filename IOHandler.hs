module IOHandler where

import DataTypes
import Processing
import Utils

import System.IO (hFlush, stdout)


-- Loading Books
------------------------------------------------------------

loadBooks :: FilePath -> IO [Book]
loadBooks path = do
  content <- readFile path
  let ls         = lines content
      dataLines  = drop 1 ls       -- assume first line is header
      parsed     = map parseBook dataLines
      books      = [b | Just b <- parsed]
  return books


-- Menu and User Input
------------------------------------------------------------

showMenu :: IO ()
showMenu = do
  putStrLn ""
  putStrLn "=== Library Book Search Menu ==="
  putStrLn "1. Search by title"
  putStrLn "2. Search by author"
  putStrLn "3. Filter by year range"
  putStrLn "4. Filter by category"
  putStrLn "5. Show category statistics"
  putStrLn "0. Exit"

getMenuChoice :: IO Int
getMenuChoice = do
  putStr "Enter option: "
  hFlush stdout
  line <- getLine
  case safeRead line of
    Just n  -> return n
    Nothing -> do
      putStrLn "Invalid number. Please try again."
      getMenuChoice

askTitleQuery :: IO String
askTitleQuery = do
  putStr "Enter title keyword: "
  hFlush stdout
  getLine

askAuthorQuery :: IO String
askAuthorQuery = do
  putStr "Enter author keyword: "
  hFlush stdout
  getLine

askYearRange :: IO (Int, Int)
askYearRange = do
  putStr "Enter start year: "
  hFlush stdout
  y1Str <- getLine
  putStr "Enter end year: "
  hFlush stdout
  y2Str <- getLine
  case (safeRead y1Str, safeRead y2Str) of
    (Just y1, Just y2) -> return (y1, y2)
    _ -> do
      putStrLn "Invalid year(s), please try again."
      askYearRange

askCategory :: IO String
askCategory = do
  putStr "Enter category: "
  hFlush stdout
  getLine

-- Printing
------------------------------------------------------------

printBook :: Book -> IO ()
printBook b = do
  putStrLn $ "[" ++ show (bId b) ++ "] "
           ++ bTitle b ++ " (" ++ bAuthor b ++ ", "
           ++ show (bYear b) ++ ") - "
           ++ bCategory b ++ " - "
           ++ show (bStatus b)

printBooks :: [Book] -> IO ()
printBooks [] = putStrLn "No books found."
printBooks bs = do
  putStrLn $ "Results (" ++ show (length bs) ++ "):"
  mapM_ printBook bs

printCategoryStats :: [(String, Int)] -> IO ()
printCategoryStats [] = putStrLn "No category data available."
printCategoryStats stats = do
  putStrLn "Books per category:"
  mapM_ (\(cat, n) -> putStrLn (cat ++ " : " ++ show n)) stats
