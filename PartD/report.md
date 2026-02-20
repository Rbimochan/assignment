# Part D: Research Report - MegaMart's Migration to MongoDB

## 1. Reasons for Migration from PostgreSQL to MongoDB

MegaMart's transition from a relational database (PostgreSQL) to a NoSQL document database (MongoDB) in 2021 was driven by specific challenges related to scalability, schema flexibility, and performance under high-concurrency workloads.

### Scalability and Performance
PostgreSQL, like most traditional RDBMS, primarily scales vertically (adding more power to a single server). As MegaMart expanded globally, the volume of data and concurrent users increased significantly. Vertical scaling has physical and financial limits. MongoDB, on the other hand, is designed for horizontal scaling (Sharding). It distributes data across multiple servers, allowing MegaMart to handle massive datasets and high throughput by simply adding more commodity servers. This was crucial for handling seasonal spikes in traffic.

### Schema Flexibility
MegaMart's diverse product catalog (electronics, fashion, groceries) meant that different products had vastly different attributes. In a relational model, this often leads to sparse tables with many NULL columns or complex EAV (Entity-Attribute-Value) tables, which are inefficient. MongoDB's document model (BSON) allows for a flexible schema where each document in a collection can have different fields. This allowed MegaMart to easily store varied product attributes without altering the database schema or performing expensive migrations.

### Handling Semi-Structured Data
Modern e-commerce requires storing reviews, comments, and social media integration, which are naturally unstructured or semi-structured. MongoDB's ability to store nested objects and arrays within a single document aligns perfectly with this data type, unlike the rigid table structure of PostgreSQL.

## 2. Comparison: Relational vs. NoSQL (Document-based)

| Feature | Relational (PostgreSQL) | NoSQL (MongoDB) |
| :--- | :--- | :--- |
| **Data Model** | Tables with rows and columns. Rigid schema. | Collections of documents (JSON-like). Flexible schema. |
| **Scaling** | Vertical (Scale-up). Difficult to distribute. | Horizontal (Scale-out). Built-in sharding. |
| **Querying** | Structured Query Language (SQL). Powerful joins. | MQL (MongoDB Query Language). Focus on single-document retrieval and aggregation pipelines. |
| **Transactions** | ACID compliant (Atomicity, Consistency, Isolation, Durability). | Supports multi-document ACID transactions (since v4.0), but originally focused on BASE (Basically Available, Soft state, Eventual consistency). |
| **Use Case** | Complex relationships, financial integrity, standard reporting. | Big data, real-time analytics, content management, flexible catalogs. |

## 3. How MongoDB Supports MegaMart's Requirements

### Performance
For MegaMart's "customer carts and reviews," speed is paramount. In PostgreSQL, retrieving a user's profile, their cart, and their past orders might require joining three or four large tables. In MongoDB, data can be denormalized; a user's cart items and recent order references can be embedded directly within the User document. This allows the application to retrieve all necessary data in a single read operation, drastically reducing latency and improving the user experience during peak sales.

### Scalability
The "global user activity" requirement implies users accessing the system from different regions. MongoDB's sharding and replication capabilities allow data to be distributed geographically (Geo-sharding). This reduces latency by serving data from the server closest to the user and provides high availability—steps that are complex to implement with a monolithic PostgreSQL architecture.

### Conclusion
The migration enabled MegaMart to break free from the rigidity of the relational model, allowing for rapid iteration of their product catalog and seamless scaling during high-traffic events, ultimately supporting their continued global growth.
