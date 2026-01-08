Section A: Limitations of RDBMS

Relational databases like MySQL store data in fixed tables with predefined schemas. This becomes a limitation for FlexiMart because products can have highly diverse attributes. For example, laptops require fields such as RAM, processor, and storage, while shoes require size, color, and material. In an RDBMS, this would either lead to many nullable columns or multiple product-specific tables, making the schema complex and hard to manage.

Frequent schema changes are another challenge. Every time a new product type is added, the database schema must be altered using ALTER TABLE, which is time-consuming and risky for large datasets. Such changes may also cause downtime.

Storing customer reviews is also inefficient in relational databases. Reviews usually require separate tables and complex joins to fetch product details along with reviews. This increases query complexity and reduces performance, especially when dealing with large volumes of nested review data.

Section B: NoSQL Benefits 

MongoDB solves these problems by using a flexible, document-based data model. Each product is stored as a JSON-like document, allowing different products to have different attributes without enforcing a rigid schema. This means laptops and shoes can coexist in the same collection while having completely different fields, making it ideal for a diverse product catalog.

Schema flexibility allows FlexiMart to add new product types or attributes without modifying existing data or database structure. This makes MongoDB highly adaptable to changing business requirements.

MongoDB also supports embedded documents, allowing customer reviews to be stored directly inside the product document. This eliminates the need for joins and enables faster read operations when fetching product details along with reviews.

Additionally, MongoDB supports horizontal scalability through sharding, allowing data to be distributed across multiple servers. This ensures high performance and scalability as the product catalog and user base grow.

Section C: Trade-offs 

One disadvantage of using MongoDB instead of MySQL is weaker support for complex transactions. While MongoDB supports transactions, relational databases are generally more mature and reliable for multi-table transactional operations, such as financial systems.

Another drawback is data consistency. MongoDB follows an eventual consistency model by default, which may lead to temporary inconsistencies in distributed systems. In contrast, MySQL provides strong ACID guarantees, making it more suitable for applications requiring strict consistency and complex relational queries.