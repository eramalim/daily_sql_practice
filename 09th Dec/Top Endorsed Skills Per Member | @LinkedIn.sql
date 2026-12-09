/*Business Context
A professional networking platform records skill endorsements given by one member to another. 
Due to an import retry, the same endorser occasionally appears twice for the same member and skill. 
The profile team wants to surface each member's most-endorsed skill(s), provided the skill has enough distinct backing.*/

-- Write your query for: 741. Top Endorsed Skills Per Member | @LinkedIn
with endorsment as(
    select member_name,
    skill_name,
    count(distinct endorser_name) as endorsement_count,
    dense_rank() over(
        partition by member_name
        order by count(distinct endorser_name) desc
    ) as rn 
    from skill_endorsements group by member_name,skill_name
    having count(distinct endorser_name) >=2
)


select member_name,
skill_name, endorsement_count from endorsment where rn =1 
order by member_name asc, skill_name asc
