module Main where

import IOHandler
import Processing
import DataTypes

import System.IO (hFlush, stdout)

main :: IO ()
main = do
  putStrLn "=== Library Book Search System ==="
  putStr "Enter CSV file path (e.g., books.csv): "
  hFlush stdout
  path <- getLine

  books <- loadBooks path
  putStrLn $ "Loaded " ++ show (length books) ++ " books."
  mainLoop books


-- Main Menu Loop
------------------------------------------------------------

mainLoop :: [Book] -> IO ()
mainLoop books = do
  showMenu
  choice <- getMenuChoice
  case choice of
    1 -> do
      q <- askTitleQuery
      let result = searchByTitle q books
      printBooks result
      mainLoop books

    2 -> do
      q <- askAuthorQuery
      let result = searchByAuthor q books
      printBooks result
      mainLoop books

    3 -> do
      (y1, y2) <- askYearRange
      let result = filterByYearRange y1 y2 books
      printBooks result
      mainLoop books

    4 -> do
      cat <- askCategory
      let result = filterByCategory cat books
      printBooks result
      mainLoop books

    5 -> do
      let stats = booksPerCategory books
      printCategoryStats stats
      mainLoop books

    0 -> putStrLn "Exiting. Goodbye!"

    _ -> do
      putStrLn "Invalid option, please try again."
      mainLoop books
