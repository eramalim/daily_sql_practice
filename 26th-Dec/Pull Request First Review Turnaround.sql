/*An engineering productivity platform stores pull requests in pull_requests and reviewer submissions in pr_reviews. A pull request can receive zero, 
one, or multiple reviews. 
Engineering managers want to measure each repository's average wait time in hours from when a PR is opened until its very first review.*/

WITH first_reviews AS (
    SELECT
        pr_id,
        MIN(reviewed_at) AS first_reviewed_at
    FROM pr_reviews
    GROUP BY pr_id
)

SELECT
    p.repo_name,
    COUNT(*) AS reviewed_prs,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (fr.first_reviewed_at - p.opened_at)) / 3600.0
        )::numeric,
        2
    ) AS avg_hours_to_review
FROM pull_requests p
JOIN first_reviews fr
    ON p.pr_id = fr.pr_id
GROUP BY p.repo_name
HAVING COUNT(*) >= 3
ORDER BY
    avg_hours_to_review ASC,
    p.repo_name ASC;
