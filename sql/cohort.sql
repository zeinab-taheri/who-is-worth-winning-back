-- Cohort: one row per registered member with a 2022 order (result: 96,635 members)
SELECT
  user_crm_id,
  COUNTIF(date BETWEEN '2022-01-01' AND '2022-12-31') AS orders_2022,
  COUNTIF(date BETWEEN '2023-01-01' AND '2023-12-31') AS orders_2023
FROM `prism_acquire.transactions`
WHERE user_crm_id IS NOT NULL   -- registered members only (guests have no ID)
GROUP BY user_crm_id
HAVING orders_2022 > 0;

-- Leavers: 2022 members with no 2023 order (result: 84,547 members, 87.5%)
SELECT
  user_crm_id,
  COUNTIF(date BETWEEN '2022-01-01' AND '2022-12-31') AS orders_2022,
  COUNTIF(date BETWEEN '2023-01-01' AND '2023-12-31') AS orders_2023
FROM `prism_acquire.transactions`
WHERE user_crm_id IS NOT NULL
GROUP BY user_crm_id
HAVING orders_2022 > 0 AND orders_2023 = 0;
