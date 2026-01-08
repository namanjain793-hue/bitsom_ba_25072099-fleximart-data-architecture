    /* --------------------------------------------------
       Operation 1: Load Data (1 mark)
       Import products_catalog.json into 'products'
    -------------------------------------------------- */

    const data = JSON.parse(
      fs.readFileSync("products_catalog.json", "utf-8")
    );

    await products.insertMany(data);
    console.log("Data loaded successfully");

    /* --------------------------------------------------
       Operation 2: Basic Query (2 marks)
       Find Electronics products with price < 50000
       Return only name, price, stock
    -------------------------------------------------- */

    const electronicsUnder50k = await products
      .find(
        { category: "Electronics", price: { $lt: 50000 } },
        { projection: { _id: 0, name: 1, price: 1, stock: 1 } }
      )
      .toArray();

    console.log("Electronics under 50000:", electronicsUnder50k);

    /* --------------------------------------------------
       Operation 3: Review Analysis (2 marks)
       Find products with average rating >= 4.0
       Uses aggregation pipeline
    -------------------------------------------------- */

    const highRatedProducts = await products
      .aggregate([
        { $unwind: "$reviews" },
        {
          $group: {
            _id: "$name",
            average_rating: { $avg: "$reviews.rating" }
          }
        },
        { $match: { average_rating: { $gte: 4.0 } } }
      ])
      .toArray();

    console.log("Products with Avg Rating >= 4:", highRatedProducts);

    /* --------------------------------------------------
       Operation 4: Update Operation (2 marks)
       Add a new review to product ELEC001
    -------------------------------------------------- */

    await products.updateOne(
      { product_id: "ELEC001" },
      {
        $push: {
          reviews: {
            user_id: "U999",
            username: "Anonymous",
            rating: 4,
            comment: "Good value",
            date: new Date()
          }
        }
      }
    );

    console.log("New review added to ELEC001");

    /* --------------------------------------------------
       Operation 5: Complex Aggregation (3 marks)
       Calculate average price by category
       Return category, avg_price, product_count
       Sort by avg_price descending
    -------------------------------------------------- */

    const avgPriceByCategory = await products
      .aggregate([
        {
          $group: {
            _id: "$category",
            avg_price: { $avg: "$price" },
            product_count: { $sum: 1 }
          }
        },
        {
          $project: {
            _id: 0,
            category: "$_id",
            avg_price: 1,
            product_count: 1
          }
        },
        { $sort: { avg_price: -1 } }
      ])
      .toArray();

    console.log("Average price by category:", avgPriceByCategory);

  } catch (error) {
    console.error("Error occurred:", error);
  } finally {
    await client.close();
  }
}

// Run all operations
runMongoOperations();
