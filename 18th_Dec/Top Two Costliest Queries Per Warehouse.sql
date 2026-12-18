/*Business Context
A cloud data warehouse logs every executed SQL query along with the virtual warehouse it ran on and the compute credits it consumed. 
FinOps engineers want to inspect the two most expensive credit tiers in each warehouse to optimize heavy workloads.*/

-- Write your query for: 771. Top Two Costliest Queries Per Warehouse | @Snowflake
with warehouse_credits as(
    select warehouse_name,
    query_id,
    credits_used,
    dense_rank() over(
        partition by warehouse_name
        order by credits_used desc
    ) as cost_rank
    from query_history
)

select warehouse_name,
query_id, 
credits_used,
cost_rank from warehouse_credits
where cost_rank <=2
