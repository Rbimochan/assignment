# Part C: Sequential and Distributed Processing

## 1. Relational Database Processing

**Objective**: Calculate the total quantity of each product sold per month and year.

### SQL Query

```sql
SELECT 
    ProductID,
    Year,
    Month,
    SUM(Quantity) AS TotalQuantitySold
FROM 
    RetailTransactions
GROUP BY 
    ProductID, Year, Month
ORDER BY 
    Year, Month, ProductID;
```

**Justification**:
*   `SELECT ProductID, Year, Month`: Identifies the grouping criteria required by the task.
*   `SUM(Quantity)`: Aggregate function to calculate the total units sold for each group.
*   `GROUP BY ProductID, Year, Month`: Ensures the sum is calculated for each unique combination of product and time period (Year/Month).
*   `ORDER BY`: Optional but good for readability of records.

---

## 2. Distributed Processing using MapReduce

**Scenario**: The dataset is too large for a single centralized system and is stored in a distributed file system (HDFS). We need to verify total quantity sold per product, per month, and year.

### MapReduce Logic

#### Map Step
The Map function reads the input data line by line. We need to aggregate by `ProductID`, `Year`, and `Month`. Therefore, these three fields form the **Key**. The **Value** we want to aggregate is the `Quantity`.

*   **Input**: `(LongWritable key, Text value)` - lines of the transaction log.
*   **Process**:
    1.  Parse the input line (e.g., CSV format).
    2.  Extract `ProductID`, `Year`, `Month`, and `Quantity`.
    3.  Construct a composite key: `Key = (ProductID, Year, Month)`.
    4.  Emit: `(Key, Quantity)`.
*   **Output**: `((ProductID, Year, Month), Quantity)`

**Pseudocode**:
```python
class Mapper:
    method Map(docid, doc content):
        for each line in doc content:
            fields = line.split(',')
            productID = fields[1]
            quantity = int(fields[3])
            month = fields[6]
            year = fields[7]
            
            key = (productID, year, month)
            value = quantity
            
            Emit(key, value)
```

#### Shuffle and Sort (System handled)
The MapReduce framework groups all values associated with the same key.
*   Input to Reducer: `((ProductID, Year, Month), [Quantity1, Quantity2, Quantity3, ...])`

#### Reduce Step
The Reduce function receives the key and the list of quantities. It sums them up.

*   **Input**: `((ProductID, Year, Month), [list of Quantities])`
*   **Process**:
    1.  Initialize `TotalQuantity = 0`.
    2.  Iterate through the list of values.
    3.  `TotalQuantity += value`.
    4.  Emit: `(Key, TotalQuantity)`.
*   **Output**: `((ProductID, Year, Month), TotalQuantitySold)`

**Pseudocode**:
```python
class Reducer:
    method Reduce(key, list of values):
        total_quantity = 0
        for qty in values:
            total_quantity += qty
            
        Emit(key, total_quantity)
```

### Design Justification

1.  **Key Structure**: A composite key `(ProductID, Year, Month)` is used because the aggregation granularity is at this specific level. This ensures that the framework groups exactly the records we need to sum together.
2.  **Partitioning Strategy**: Default HashBased partitioner is likely sufficient. It hashes the key to determine which Reducer processes it. This ensures all records for the same Product+Date go to the same reducer.
3.  **Combiner (Optional optimization)**: A Combiner can be used after the Map phase to perform local aggregation.
    *   *Why?* To reduce network traffic. Instead of sending 100 pairs of `((P1, 2022, 1), 1)` across the network, the Combiner sums them locally and sends `((P1, 2022, 1), 100)`.
    *   The Logic for the Combiner is identical to the Reducer (Summation).

### Diagram Concept
```
[Input Data] 
    |
    V
[Mapper] -> Extracts (Product,Year,Month) as Key, Quantity as Value
    |
    V
(Shuffle & Sort) -> Groups by Key
    |
    V
[Reducer] -> Sums values for each Key
    |
    V
[Output] -> (Product, Year, Month), TotalQuantity
```
