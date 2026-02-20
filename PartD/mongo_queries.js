// Part D: NoSQL (MongoDB) Queries

// 1. Retrieve the name and price of all items where the category is "Books" or "Home Appliances".
db.items.find(
    { category: { $in: ["Books", "Home Appliances"] } }, // Filter
    { name: 1, price: 1, _id: 0 }                         // Projection (0 excludes _id)
);

// 2. Update the price of the item with itemId "I004" to $45.00.
db.items.updateOne(
    { itemId: "I004" },       // Filter
    { $set: { price: 45.00 } } // Update operation
);

// 3. Insert a new item with details: itemId "I005", Name "Wireless Mouse", Category "Electronics", Price $25.99.
db.items.insertOne({
    itemId: "I005",
    name: "Wireless Mouse",
    category: "Electronics",
    price: 25.99
});

// 4. Delete all items where the price is greater than or equal to $100.
db.items.deleteMany(
    { price: { $gte: 100 } } // Filter
);
