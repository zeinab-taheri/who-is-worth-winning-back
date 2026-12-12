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

## How I worked it out (Excel)
Columns used: H = orders in 2022, J = 2022 spend, N = last order month, T = left (1 = no 2023 order).

**Helper columns**
```
Order band (U):   =IF(H2>=5,"5+",TEXT(H2,"0"))
Last order (V):   =IF(N2<=6,"Jan to Jun","Jul to Dec")
My rule (W):      =IF(AND(H2>=3,N2>=7),0,1)    0 = target group
```

**Leave rates:** a PivotTable with Rows = order band, Columns = last order, Values = Average of left (the leave rate) and Count of members (n).

**Testing the rule**
```
Came back, flagged:   =COUNTIFS(W:W,0,T:T,0)     → 1,636
Left, flagged:        =COUNTIFS(W:W,0,T:T,1)     → 2,436
Accuracy:             (correct predictions) / 96,635 → 86.7%
Came back rate:       1,636 / 4,072              → 40.2%
```

**Is the recency gap real?** A two-proportion z-test on 77.1% (n 7,123) against 85.3% (n 4,349): z = −10.69, p < 0.001.

**Sample size per group**
```
=ROUNDUP(2*(1.96+0.84)^2*0.573*(1-0.573)/0.05^2,0)   → 1,535
```
(leave rate 59.8% → 54.8%, 95% confidence, 80% power)

**Revenue**
```
Target group spend:   =SUMIFS(J:J,W:W,0)   → £438,899 (£107.78 per member)
All members:          =SUM(J:J)            → £3,003,246 (£31.08 per member)
```

## Tools
BigQuery (SQL), Excel, Power BI

## Files
- `sql/cohort.sql`: cohort and leaver queries
- `chart.png`: leave rate by member group
- Presentation PDF: the full 7-slide deck
