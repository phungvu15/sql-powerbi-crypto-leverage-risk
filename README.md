# Crypto Leverage Risk Analysis

![SQL](https://img.shields.io/badge/SQL-336791?logo=postgresql&logoColor=white) ![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white) ![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=white)

**Liquidation data for 12 coins analysed in SQL Server and turned into a Power BI report that shows how much leverage is too much.**

<img width="411" height="536" alt="PowerBI" src="https://github.com/user-attachments/assets/7f7bf01b-d1b9-4910-8181-2cf3cf750cbe" />


## Business problem
Risk & customer-education team at a crypto exchange: too many customers lose their whole position to liquidation. The team wants to set a sensible default leverage limit, warn customers at the right moment, and needs evidence for both.

## Business questions
1. At what leverage do positions start getting liquidated within 24 hours?
2. Did November get riskier than October?
3. Which coins are riskiest at 20x?
4. How much does holding for a week instead of a day raise the risk?
5. Do the best traders one month stay on top the next month?

## Dataset
- Source: [Crypto leverage & trader files (3 CSVs, Oct–Nov 2026)](data/)
- leverage-oct-vs-nov (384 rows: 12 coins × 2 months × long/short × 8 leverage levels), leverage-survival (288 rows: 8 coins, held 1 day vs 1 week), random-traders (500 traders’ Oct and Nov returns). The numbers look simulated, so describe it as a practice dataset.

## Tools
- SQL
- SQL Server
- Power BI

## Process
1. **Create the database and import the 3 CSVs** — created a SQL Server database and imported the three CSVs with DBeaver.
2. **Check the data** — confirmed row counts (384 / 288 / 500), 32 rows per coin, percentages within 0–100 and no duplicate traders.
3. **Make clean views** — built three views that turn text into numbers and fractions into percentages.
4. **Q1 — Did November get riskier?** — compared the share of positions liquidated within 24h in October and November at every leverage level.
5. **Q2 — Which coins are riskiest at 20x?** — ranked the 12 coins by November liquidation rate at 20x long.
6. **Q4 — Holding for a day vs a week** — showed that holding a leveraged position for a week multiplies the liquidation rate.
7. **Q5–Q6 — Traders: skill or luck?** — found that only 1% of traders made money in both months and that October’s top 10% finished mid-table in November.
8. **Find your Mac’s address (for Power BI in Windows)** — found the address Windows uses to reach SQL Server on the Mac.
9. **Get data → SQL Server** — opened the SQL Server connector and entered the server and database.
10. **Sign in with your database login** — signed in with the same SQL login that DBeaver uses.
11. **Pick the 3 views → Load** — loaded vw_leverage, vw_survival and vw_traders into Power BI.
12. **Fix two column settings** — set leverage to “Don’t summarize” so Power BI treats it as a label.
13. **Make a _Measures table** — created an empty table to keep all measures in one place.
14. **Write 4 measures (DAX)** — wrote measures for liquidation %, hold-time liquidation %, the Oct→Nov change and % of traders profitable.
15. **Add the KPI cards** — added 4 cards, each filtered to one situation (e.g. 20x long in November).
16. **Line chart: risk by leverage, Oct vs Nov** — added a line chart of liquidation % by leverage with a line for each month.
17. **Line chart: format the X-axis** — switched the leverage axis to categorical and turned on markers.
18. **Bar chart: riskiest coins** — ranked coins by November liquidation % at 20x long.
19. **Column chart: 1 day vs 1 week** — compared liquidation after 1 day vs 1 week for a 10x long.
20. **Add a Coin slicer** — added a coin slicer and stopped it from filtering the coin ranking.
21. **Add insights, title and tidy up** — added a title, a text box with 3 insights, and lined everything up.
22. **Traders page: skill or luck?** — built a second page showing October results don’t predict November.
23. **Save, screenshot and upload to GitHub** — saved the .pbix, took a dashboard screenshot and published the repo with a README.

## Key insights
- Up to 5x leverage, no position in any coin except DOT was liquidated within 24 hours; above 10x the rate climbs fast (20x long: 28.5%, 50x: 77.5%, 100x: 94.0% in November).
- November was riskier than October: at 50x long the 24h liquidation rate rose 13.8 points. BTC at 20x long went from 2.4% to 19.7%.
- Longs were liquidated about twice as often as shorts at 20x (28.5% vs 13.2%).
- Time is risk: a 10x long has a 3.8% chance of liquidation in a day but 53.6% over a week.
- Only 1% of traders (5 of 500) made money in both months, and October’s top 10% averaged rank 233 of 500 in November: past results did not predict future results.

## Recommendations
- Set the default maximum leverage for new customers at 5x, with higher levels opt-in only.
- Show a warning before opening a position above 10x that states the historical 24h and 1-week liquidation rate for that coin and leverage.
- Add a reminder for leveraged positions held longer than 24 hours.
- Don’t market “top trader” leaderboards as a guide to copy: rankings did not persist month to month.

## Repository structure
```
sql-powerbi-crypto-leverage-risk/
├── data/
│   ├── leverage-oct-vs-nov-2026.csv
│   ├── leverage-survival-by-coin-2026-11.csv
│   └── random-traders-oct-nov-2026.csv
├── sql/
│   └── crypto_leverage_analysis.sql
├── powerbi/
│   └── crypto_leverage_risk.pbix
├── images/
│   └── dashboard.png
└── README.md
```

## How to use
1. Download the dataset from the link above (or use the files in `data/`).
2. Import the 3 CSVs into a SQL Server database called `crypto_leverage` (tables `leverage`, `survival`, `traders`), run `sql/crypto_leverage_analysis.sql`, then open the .pbix and point it at your server.

## Author
Phung Vu · [LinkedIn](https://www.linkedin.com/in/PhungVu) · chloevu1553@icloud.com
