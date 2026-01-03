Section A: Limitations of RDBMS

Relational databases like MySQL maintain a fixed schema, which makes them less suitable for handling product data with highly variable attributes. In an e-commerce platform such as FlexiMart, different product types require different attributes. For example, laptops have specifications like RAM, processor, and storage, while shoes require attributes such as size, color, and material. In a relational model, accommodating these variations would require many nullable columns or separate tables, leading to inefficient storage and complex queries.

Frequent schema changes are another limitation. Adding new product types or attributes requires altering table structures, which can be time-consuming and risky in a production environment. Additionally, storing customer reviews is challenging in an RDBMS because reviews form nested data. Representing this requires additional tables and joins, increasing query complexity and reducing performance. Overall, relational databases struggle with flexibility and scalability when dealing with evolving and semi-structured product data.

Section B: Benefits of Using NoSQL

MongoDB addresses the limitations of relational databases through its flexible, document-based data model. Each product can be stored as a JSON-like document containing only the attributes relevant to that product. This eliminates the need for a fixed schema and allows new product types or attributes to be added without modifying existing data structures.

MongoDB also supports embedded documents, which makes it ideal for storing nested data such as customer reviews directly within product documents. This design reduces the need for joins and improves read performance for product-centric queries. Furthermore, MongoDB is designed for horizontal scalability, allowing data to be distributed across multiple servers using sharding. This makes it well suited for handling large product catalogs and high read traffic common in e-commerce platforms. As a result, MongoDB provides flexibility, scalability, and performance advantages for managing product data.

Section C: Trade-offs

MongoDB does not enforce strict schema constraints, which can lead to data inconsistency if proper validation is not implemented at the application level. In contrast, relational databases provide strong schema enforcement and referential integrity through constraints.

MongoDB offers weaker support for complex multi-table transactions and joins compared to MySQL. While MongoDB supports transactions, they are generally less efficient for highly relational data. Therefore, MongoDB is less suitable for transactional workloads that require strong consistency and complex relationships.
