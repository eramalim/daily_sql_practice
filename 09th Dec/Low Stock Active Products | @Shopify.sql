/*Business Context
An e-commerce warehouse tracks every catalog item with its current stock quantity, its minimum reorder threshold, and its catalog status. 
Inventory planners need a daily restock list showing active items that have fallen below their reorder level.*/

-- Write your query for: 740. Low Stock Active Products | @Shopify
select product_id,
product_name,
stock_qty,
reorder_level,
(reorder_level - stock_qty) as units_short
from inventory where status = 'Active' and
stock_qty < reorder_level order by units_short desc, product_id
