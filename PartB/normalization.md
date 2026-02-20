# Part B: SQL Programming - Normalization

## Task 1: Normalization

### a) Problems with Unnormalized Format (UNF)

The `BookSales` table stores all information in a single flat structure. This leads to several issues:

1.  **Data Redundancy**: Customer details (Name, Email) and Book details (Title, Genre) are repeated for every purchase. For example, "John Doe" is listed multiple times.
2.  **Insertion Anomaly**: We cannot add a new customer or a new book without a corresponding purchase/order.
3.  **Update Anomaly**: If a customer changes their email or a book changes its price, we must update every single row where that customer or book appears, risking inconsistency.
4.  **Deletion Anomaly**: If we delete the last order for a specific book, we lose all information about that book (Title, Genre).

### b) Normalization Process

#### Unnormalized Form (UNF)
Table: `BookSales`
Attributes: `OrderID`, `CustomerID`, `CustomerName`, `CustomerEmail`, `BookID`, `BookTitle`, `Genre`, `BookPrice`, `PurchaseDate`

#### First Normal Form (1NF)
*   **Problem Resolved**: Atomicity. Ensure each column contains atomic values and there are no repeating groups. The provided table already appears to have atomic values.
*   **Result**: The table remains the same structure but we identify the Primary Key.
    *   **PK**: `OrderID` (assuming one book per order based on sample data, else Composite Key `OrderID, BookID`).

#### Second Normal Form (2NF)
*   **Problem Resolved**: Partial Dependencies. All non-key attributes must depend on the *whole* primary key.
*   **Analysis**:
    *   `CustomerName`, `CustomerEmail` depend only on `CustomerID`.
    *   `BookTitle`, `Genre`, `BookPrice` depend only on `BookID`.
    *   `PurchaseDate` depends on `OrderID`.
*   **Result Tables**:
    1.  **Customer** (`CustomerID` (PK), `CustomerName`, `CustomerEmail`)
    2.  **Book** (`BookID` (PK), `BookTitle`, `Genre`, `BookPrice`)
    3.  **Purchase** (`OrderID` (PK), `CustomerID` (FK), `BookID` (FK), `PurchaseDate`)

#### Third Normal Form (3NF)
*   **Problem Resolved**: Transitive Dependencies. Non-key attributes should not depend on other non-key attributes.
*   **Analysis**:
    *   In the **Book** table from 2NF, `Genre` is a text field. If we have multiple books with "Science Fiction", and we want to change the genre name, we have to update multiple rows. The assignment requires a `Genre` table with a surrogate key.
    *   So, `Genre` depends on `GenreCode`.
*   **Result Tables**:

    1.  **Customer**
        *   Attributes: `CustomerID` (PK), `Name`, `EmailAddress`
    
    2.  **Genre**
        *   Attributes: `GenreCode` (PK), `Title`
        *   *Note*: Introduced `GenreCode` (G01, G02...) to remove transitive dependency of Genre Name on BookID and avoid redundancy.
    
    3.  **Book**
        *   Attributes: `BookID` (PK), `Title`, `GenreCode` (FK), `Price`
        *   *Check*: `Price` depends on `BookID`. `GenreCode` depends on `BookID`.
    
    4.  **Purchase**
        *   Attributes: `OrderID` (PK), `CustomerID` (FK), `BookID` (FK), `PurchaseDate`
        *   *Note*: The assignment asks for a Purchase table with (`customerId`, `bookId`, `purchaseDate`). If `OrderID` is not required for the final specific schema requested (`Purchase (customerId, bookId, purchaseDate)` implies a composite PK or just a log), we will follow the assignment's target schema.
        *   **Refinement**: The prompt asks for: "Purchase (customerId, bookId, purchaseDate)". This implies a composite PK of `(CustomerID, BookID, PurchaseDate)` or just a record of transactions.

### Final Normalized Schema (3NF)

1.  **Customer**
    *   `CustomerId` (PK)
    *   `Name`
    *   `EmailAddress`

2.  **Genre**
    *   `GenreCode` (PK)
    *   `Title`

3.  **Book**
    *   `BookId` (PK)
    *   `Title`
    *   `GenreCode` (FK) -> Genre(GenreCode)
    *   `Price`

4.  **Purchase**
    *   `CustomerId` (FK) -> Customer(CustomerId)
    *   `BookId` (FK) -> Book(BookId)
    *   `PurchaseDate`
    *   *PK*: Composite (`CustomerId`, `BookId`, `PurchaseDate`) effectively acts as the identifier for the event.
