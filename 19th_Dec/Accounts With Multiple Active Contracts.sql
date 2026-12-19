/*Business Context
A B2B CRM tracks customer contracts with their status and annual contract value (ACV). 
Account executives want to identify multi-product enterprise accounts that currently hold at least 2 active contracts.*/

-- Write your query for: 773. Accounts With Multiple Active Contracts | @Salesforce
select account_name,
count(contract_id) as active_contracts,
sum(annual_value) as total_acv
from contracts where status = 'Active'
group by account_name having count(contract_id)>= 2
order by total_acv desc, account_name
