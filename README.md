# Library Book Search System  
*(Functional Programming Mini Project – Haskell)*


## Problem Description

Libraries maintain large collections of books across multiple categories, authors, and publication years. Efficiently searching and filtering this data is a common real-world requirement in library management systems.

This project implements a **Library Book Search System** using **Haskell**, following the principles of **Functional Programming (FP)**. The system reads book records from a CSV file and allows users to search and filter books by title, author, category, and publication year through a console-based interface.

The project emphasizes the use of **pure functions**, **immutability**, and **modular design** to build a reliable, maintainable, and testable application.

---

## Real-World Relevance

The system models a simplified digital library catalogue that can be used in:
- College and university libraries
- Public libraries
- Digital book repositories

The dataset (`books.csv`) contains realistic book information, demonstrating how functional programming techniques can be applied to real-world data processing tasks.

---

## Features Implemented

- Load book records from a CSV file
- Search books by:
  - Title (case-insensitive)
  - Author (case-insensitive)
- Filter books by:
  - Publication year range
  - Category
- Display statistics:
  - Number of books per category
- Menu-driven console interaction
- Clear separation of pure logic and IO operations

---

## How to Run the Program
cd Library-Book-Search-System
ghci Main.hs
main


