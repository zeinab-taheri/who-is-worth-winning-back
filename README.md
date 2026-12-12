# Who's actually worth winning back?

A retention analysis of a simulated retailer's members (iO-Sphere data analyst training). All figures are aggregated: no individual customer data is shared.

![Leave rate by member group](chart.png)

## The question
Why are members leaving, and which lapsed members are worth trying to win back?

## Data and definitions
- **Member:** a registered customer (guests excluded, as they can't be followed over time)
- **Cohort:** 96,635 members who ordered in 2022
- **Left:** no order at all in 2023 (data runs January 2022 to December 2023)

## Findings
1. **87.5% left** (84,547 of 96,635).
2. **More orders, less leaving:** 90.1% of one-time buyers left, against 50.1% of members with five or more orders.
3. **Recency matters on its own:** among two-order members, 77.1% of those whose last order was July–December left, against 85.3% for January–June. The gap holds at every order level and is statistically significant (p < 0.001).
4. **A trap avoided:** members who returned items looked more loyal, but the gap disappeared when comparing members with the same number of orders.

## Recommendation
A simple rule (3+ orders in 2022, last order July–December) picks **4,072 members**. 40.2% of them came back on their own, against 12.5% overall, and they spent about £108 each in 2022, against £31 for the average member.

Rather than a campaign for everyone, I recommend a **randomised test** on this group: half get a win-back offer, half don't (about 1,535 per group), comparing leave rates over 12 months. The control group shows who would come back anyway, so only the real effect of the offer is counted. First step: check marketing consent.

## Limits
- The data shows who left, not why.
- Guests are out of scope.
- Members with no profile left less, which the data can't yet explain.

## Tools
BigQuery (SQL), Excel, Power BI

## Files
- `sql/cohort.sql`: cohort and leaver queries
- `chart.png`: leave rate by member group
- Presentation PDF: the full 7-slide deck
