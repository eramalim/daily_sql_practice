/*Business Context
An advertising platform logs daily impressions and clicks for each marketing campaign. 
Performance marketers want to aggregate lifetime totals per campaign and identify high-reach 
campaigns that achieved a strong click-through rate (CTR).*/

-- Write your query for: 777. Ad Campaigns Exceeding Click Through Rate Target | @Meta
with performance_review as(
    select campaign_name,
    sum(impressions) as total_impressions,
    sum(clicks) as total_clicks,
    round(sum(clicks) * 100.0 / sum(impressions), 2) as ctr_pct
    from ad_performance 
    group by campaign_name having sum(impressions) >= 2000
)

select campaign_name,
total_impressions,
total_clicks,
ctr_pct from performance_review 
where ctr_pct >= 3.5
order by ctr_pct desc, campaign_name asc
