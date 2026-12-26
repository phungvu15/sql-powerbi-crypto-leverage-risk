--DID NOVEMBER GET RISKIER?
SELECT 
side,
leverage,
  ROUND(AVG(CASE WHEN month = '2026-10' THEN liq_pct_24h END), 1) AS oct_pct,
  ROUND(AVG(CASE WHEN month = '2026-11' THEN liq_pct_24h END), 1) AS nov_pct,
  ROUND(AVG(CASE WHEN month = '2026-11' THEN liq_pct_24h END)
      - AVG(CASE WHEN month = '2026-10' THEN liq_pct_24h END), 1) AS change_pts
FROM clean_leverage 
GROUP BY side, leverage 
ORDER BY side, leverage

--WHICH COINS ARE RISKIEST AT 20X?
WITH coin_risk AS(
	SELECT 
		coin,
		AVG(CASE WHEN month = '2026-10' THEN liq_pct_24h END) AS oct_pct,
		AVG(CASE WHEN month = '2026-11' THEN liq_pct_24h END) AS nov_pct
	FROM clean_leverage 
	WHERE side = 'long' AND leverage = 20
	GROUP BY coin
)
SELECT 
	RANK() OVER (ORDER BY nov_pct DESC) AS risk_rank,
	coin,
	ROUND(oct_pct, 1) AS oct_pct,
	ROUND(nov_pct,1) AS nov_pct
FROM coin_risk 
ORDER BY risk_rank

--HOLDING FOR A DAY VS A WEEK
SELECT 
	side,
	leverage,
	ROUND(AVG(CASE WHEN hold_period = '1 day' THEN liq_pct END),1) AS one_day_pct,
	ROUND(AVG(CASE WHEN hold_period = '1 week' THEN liq_pct END),1) AS one_week_pct
FROM clean_survival 
GROUP BY side,leverage 
ORDER BY side,leverage

-- Traders:Skill or Luck?
SELECT
	oct_group,
	COUNT(*) AS traders,
	ROUND(AVG(1.0 * nov_rank),0) AS avg_nov_rank,
	SUM(CASE WHEN nov_rank <= 50 THEN 1 ELSE 0 END) AS in_nov_top_50,
	ROUND(AVG(nov_return_pct),1) AS avg_nov_return_pct
FROM clean_traders 
GROUP BY oct_group
ORDER BY avg_nov_rank
