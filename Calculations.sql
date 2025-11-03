-- 1
--** Revenue growth rate  with % **--
--*** Checks the company's expansion rate.
-- High growth = good.

with Revenue_growth_rate as 

(
	select ticker ,year , Revenue , PrevYearRevenue ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100  as Revenue_growth_rateall
			from(select c.Ticker as Ticker,a.year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.Year)) AS PrevYearRevenue
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID
	group by c.Ticker,a.year,i.Revenue
	)a

union all

	select ticker,year, Revenue , PrevYearRevenue ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100  as Revenue_growth_rateall
	from(	select c.Ticker as Ticker,a.year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.year)) AS PrevYearRevenue
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID
			group by c.Ticker,a.year,i.Revenue
		)a

union all

	select ticker ,year, Revenue , PrevYearRevenue ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100 as Revenue_growth_rateall
			from(select c.Ticker as Ticker,a.Year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.Year)) AS PrevYearRevenue
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID
	group by c.Ticker,i.Revenue,a.Year
	 )a

)
select ticker,avg(Revenue_growth_rateall) as AvgRevenue_growth_rateall
,rank()over(order by avg(Revenue_growth_rateall) desc) as Rating

from Revenue_growth_rate
group by ticker
order by avg(Revenue_growth_rateall) desc


-- 2
--** Gross profit ratio
-- ** The company's efficiency in producing the product or service

-- Effective for SaaS companies when it is above 75%. High profitability = good.


with Gross_profit_ratio as 

(
	select c.Ticker,(i.GrossProfit/i.Revenue)*100 as Gross_profit_ratioall
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.GrossProfit/i.Revenue)*100 as Gross_profit_ratioall
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.GrossProfit/i.Revenue)*100 as Gross_profit_ratioall
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

)
select ticker,avg(Gross_profit_ratioall) as Gross_profit_ratioall
,rank()over(order by avg(Gross_profit_ratioall) desc) as Rating

from Gross_profit_ratio
group by ticker

-------------------------------------------------------
-------------OR-----------
-------------------------------------------------------

with 
PANW as	(
		select pa.Year,pi.GrossProfit,pi.Revenue
		from PANW.IncomeStatement pi join PANW.AnnualAndQuarterly pa
		on pi.AnnualAndQuarterlyID = pa.AnnualAndQuarterlyID
		
		)

,ZS	as	(
		select za.Year,zi.GrossProfit,zi.Revenue
		from ZS.IncomeStatement zi join ZS.AnnualAndQuarterly za
		on zi.AnnualAndQuarterlyID = za.AnnualAndQuarterlyID
		
		)

,CRWD as(
		select ca.Year,ci.GrossProfit,ci.Revenue
		from CRWD.IncomeStatement ci join CRWD.AnnualAndQuarterly ca
		on ci.AnnualAndQuarterlyID = ca.AnnualAndQuarterlyID
		
		)

		select AVG(PANW) as AVG_PANW,AVG(ZS) AS AVG_ZS,AVG(CRWD) as AVG_CRWD
from(select p.Year as year,(sum(p.GrossProfit)/sum(p.Revenue)) as PANW
		,(sum(z.GrossProfit)/sum(z.Revenue)) as ZS
		,(sum(c.GrossProfit)/sum(c.Revenue)) as CRWD
		
from PANW p join zs z
on p.year =z.year
join CRWD c
on z.year = c.year
group by p.Year)k


--3 
--** Operating profit ratio **--
--** Profitability after covering production costs and all operating expenses (such as R&D, sales and marketing, administration and general)

-- Measures overall managerial efficiency. High = good.


with Operating_profit_ratio as 

(
	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_profit_ratioall
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_profit_ratioall
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_profit_ratioall
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

)
select ticker,avg(Operating_profit_ratioall) as Operating_profit_ratioall
,rank()over(order by avg(Operating_profit_ratioall) desc) as Rating
from Operating_profit_ratio
group by ticker


-- 4 
--*** Net profit ratio
-- The final profitability after all expenses, including taxes and interest.
-- This figure is important, but less analytical than operating margin as it is affected by one-time factors.

--High = good.

with Net_profit_ratio as 

(
	select c.Ticker,(i.NetIncome/i.Revenue)*100 as Net_profit_ratioall
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.NetIncome/i.Revenue)*100 as Net_profit_ratioall
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.NetIncome/i.Revenue)*100 as Net_profit_ratioall
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

)
select ticker,avg(Net_profit_ratioall) as Net_profit_ratioall
,rank()over(order by avg(Net_profit_ratioall) desc) as Rating
from Net_profit_ratio
group by ticker


-- 5
---*** FCF
--- How much cash the company has actually generated, which can be used for dividend distributions, acquisitions, or growth.

--Positive and high = good.


with
FCF as

(
	select c.Ticker,
	((pc.CashFromOperatingActivities)+(pc.CashFromInvestingActivities)) as FCF
	from PANW.CashFlowStatement pc join Companies c
	on pc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	(zc.CashFromOperatingActivities+zc.CashFromInvestingActivities) as FCF
	from zs.CashFlowStatement zc join Companies c
	on zc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	(cc.CashFromOperatingActivities+cc.CashFromInvestingActivities) as FCF
	from crwd.CashFlowStatement cc join Companies c
	on cc.CompanyID=c.CompanyID

)

select Ticker,FCF,rank()over(order by avg(FCF)desc) as Rating
from(
select f.Ticker as Ticker,avg(FCF) as FCF
from FCF f
group by f.Ticker)a
group by Ticker,FCF


-----------------------FCF (FCF Margin)

with
FCF_Margin as

(
	select c.Ticker,
	(((pc.CashFromOperatingActivities)+(pc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from PANW.CashFlowStatement pc join Companies c
	on pc.CompanyID=c.CompanyID
	join PANW.IncomeStatement i
	on i.AnnualAndQuarterlyID=pc.AnnualAndQuarterlyID

union all
	
	select c.Ticker,
	(((zc.CashFromOperatingActivities)+(zc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from zs.CashFlowStatement zc join Companies c
	on zc.CompanyID=c.CompanyID
	join ZS.IncomeStatement i
	on i.AnnualAndQuarterlyID=zc.AnnualAndQuarterlyID

union all
	
	select c.Ticker,
	(((cc.CashFromOperatingActivities)+(cc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from crwd.CashFlowStatement cc join Companies c
	on cc.CompanyID=c.CompanyID
	join CRWD.IncomeStatement i
	on i.AnnualAndQuarterlyID=cc.AnnualAndQuarterlyID

)

select Ticker,FCF_Margin,rank()over(order by max(FCF_Margin)desc) as Rating
from(
select f.Ticker as Ticker,avg(FCF_Marginall) as FCF_Margin
from FCF_Margin f
group by f.Ticker)a
group by Ticker,FCF_Margin

-- 6
-- Debt to equity ratio
-- The degree of leverage and financial risk.
--Low = Good (indicates financial stability)

with Debt_to_equity_ratio as 

(
	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
	from PANW.BalanceSheet b join PANW.AnnualAndQuarterly a
	on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=b.CompanyID

union all

	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
			from ZS.BalanceSheet b join ZS.AnnualAndQuarterly a
			on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=b.CompanyID

union all

	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
	from CRWD.BalanceSheet b join CRWD.AnnualAndQuarterly a
	on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=b.CompanyID

)
select ticker,avg(Debt_to_equity_ratioall) as Debt_to_equity_ratioall
,rank()over(order by avg(Debt_to_equity_ratioall) ) as Rating
from Debt_to_equity_ratio
group by ticker




-- 7
--** Operating Expense Ratio: 
--** What is the lowest average Operating Expenses / Revenue ratio (high operating efficiency) among the 3 companies?



with
Operating_Expense_Ratio as

(
	select c.Ticker,
	((pc.OperatingExpenses)/(pc.Revenue)) as FCFall
	from PANW.IncomeStatement pc join Companies c
	on pc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	((zc.OperatingExpenses)/(zc.Revenue)) as FCFall
	from zs.IncomeStatement zc join Companies c
	on zc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	((cc.OperatingExpenses)/(cc.Revenue)) as FCFall
	from crwd.IncomeStatement cc join Companies c
	on cc.CompanyID=c.CompanyID

)

select Ticker,FCF,rank()over(order by max(FCF)asc) as Rating
from(
select k.Ticker as Ticker,avg(FCFall)*100 as FCF
from Operating_Expense_Ratio k
group by k.Ticker)a
group by Ticker,FCF



-----------------------------------------------------------------------------------------------------------
--Weights
--

with Revenue_growth_rate as 

(
	select ticker ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100  as Revenue_growth_rateall
			from(select c.Ticker as Ticker,a.year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.Year)) AS PrevYearRevenue
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID
	group by c.Ticker,a.year,i.Revenue
	)a

union all

	select ticker ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100  as Revenue_growth_rateall
	from(	select c.Ticker as Ticker,a.year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.year)) AS PrevYearRevenue
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID
			group by c.Ticker,a.year,i.Revenue
		)a

union all

	select ticker ,((Revenue-PrevYearRevenue)/PrevYearRevenue)*100 as Revenue_growth_rateall
			from(select c.Ticker as Ticker,a.Year as year,(i.Revenue) as Revenue
			,(LAG((i.Revenue),4) OVER (ORDER BY a.Year)) AS PrevYearRevenue
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID
	group by c.Ticker,i.Revenue,a.Year
	 )a

)

,Operating_Margin as 

(
	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_Marginall
	from PANW.IncomeStatement i join PANW.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_Marginall
			from ZS.IncomeStatement i join ZS.AnnualAndQuarterly a
			on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=i.CompanyID

union all

	select c.Ticker,(i.OperatingIncome/i.Revenue)*100 as Operating_Marginall
	from CRWD.IncomeStatement i join CRWD.AnnualAndQuarterly a
	on i.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=i.CompanyID

)

,FCF_Margin as

(
	select c.Ticker,
	(((pc.CashFromOperatingActivities)+(pc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from PANW.CashFlowStatement pc join Companies c
	on pc.CompanyID=c.CompanyID
	join PANW.IncomeStatement i
	on i.AnnualAndQuarterlyID=pc.AnnualAndQuarterlyID

union all
	
	select c.Ticker,
	(((zc.CashFromOperatingActivities)+(zc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from zs.CashFlowStatement zc join Companies c
	on zc.CompanyID=c.CompanyID
	join ZS.IncomeStatement i
	on i.AnnualAndQuarterlyID=zc.AnnualAndQuarterlyID

union all
	
	select c.Ticker,
	(((cc.CashFromOperatingActivities)+(cc.CashFromInvestingActivities))/i.Revenue)*100 as FCF_Marginall
	from crwd.CashFlowStatement cc join Companies c
	on cc.CompanyID=c.CompanyID
	join CRWD.IncomeStatement i
	on i.AnnualAndQuarterlyID=cc.AnnualAndQuarterlyID

)

, Debt_to_equity_ratio as 

(
	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
	from PANW.BalanceSheet b join PANW.AnnualAndQuarterly a
	on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=b.CompanyID

union all

	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
			from ZS.BalanceSheet b join ZS.AnnualAndQuarterly a
			on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
			join Companies c
			on c.CompanyID=b.CompanyID

union all

	select c.Ticker,(b.TotalLiabilities/b.TotalStockholdersEquity) as Debt_to_equity_ratioall
	from CRWD.BalanceSheet b join CRWD.AnnualAndQuarterly a
	on b.AnnualAndQuarterlyID=a.AnnualAndQuarterlyID
	join Companies c
	on c.CompanyID=b.CompanyID

)
,
Operating_Expense as

(
	select c.Ticker,
	((pc.OperatingExpenses)/(pc.Revenue)) as Operating_Expenseall
	from PANW.IncomeStatement pc join Companies c
	on pc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	((zc.OperatingExpenses)/(zc.Revenue)) as Operating_Expenseall
	from zs.IncomeStatement zc join Companies c
	on zc.CompanyID=c.CompanyID

union all
	
	select c.Ticker,
	((cc.OperatingExpenses)/(cc.Revenue)) as Operating_Expenseall
	from crwd.IncomeStatement cc join Companies c
	on cc.CompanyID=c.CompanyID

)

-- CTE calculation of final values ​​(average and current) for each company

,final_aggregated_metrics as
(
    select ticker, avg(revenue_growth_rateall) as avg_growth
    from revenue_growth_rate
    where revenue_growth_rateall is not null 
    group by ticker
),
aggregated_operating_margin as
(
    select ticker, avg(operating_marginall) as avg_op_margin
    from operating_margin
    group by ticker
),
aggregated_fcf_margin as
(
    select ticker, avg(fcf_marginall) as avg_fcf_margin
    from fcf_margin
    group by ticker
),
aggregated_debt_to_equity as
(
    select ticker, avg(debt_to_equity_ratioall) as avg_debt_to_equity
    from debt_to_equity_ratio
	group by ticker
),
aggregated_operating_expense as
(
    select ticker, avg(operating_expenseall) as avg_op_expense_ratio
    from operating_expense
    group by ticker
)

select
    a.ticker,
    a.avg_growth,
    b.avg_op_margin,
    c.avg_fcf_margin,
    d.avg_debt_to_equity,
    e.avg_op_expense_ratio,
    rank() over (order by a.avg_growth desc) as rank_growth,               
    rank() over (order by b.avg_op_margin desc) as rank_op_margin,           
    rank() over (order by c.avg_fcf_margin desc) as rank_fcf_margin,        
    rank() over (order by d.avg_debt_to_equity asc) as rank_debt,          
    rank() over (order by e.avg_op_expense_ratio asc) as rank_op_expense, 
	
    (
        (rank() over (order by a.avg_growth desc) * 0.35) + 
        (rank() over (order by b.avg_op_margin desc) * 0.25) + 
        (rank() over (order by c.avg_fcf_margin desc) * 0.20) + 
        (rank() over (order by d.avg_debt_to_equity asc) * 0.10) + 
        (rank() over (order by e.avg_op_expense_ratio asc) * 0.10)   
    ) as final_weighted_score
from final_aggregated_metrics a join aggregated_operating_margin b 
on a.ticker = b.ticker
join aggregated_fcf_margin c 
on a.ticker = c.ticker
join aggregated_debt_to_equity d 
on a.ticker = d.ticker
join aggregated_operating_expense e 
on a.ticker = e.ticker
order by final_weighted_score asc; 




/*
Revenue Volatility: 
Which company exhibited the highest Standard Deviation in YoY Revenue Growth over the entire given period? 
A high standard deviation indicates greater volatility/instability in growth.
*/

with 
YoY_Revenue_Growth
as
(
	select	pa.Year as year,
			pa.Quarterly as Quarterly,
			c.Ticker as Ticker,
			pi.Revenue as Revenue,
	LAG(pi.Revenue,4)over(partition by c.companyID order by pa.year) as Previous_years_income,
	((pi.Revenue-LAG(pi.Revenue,4)over(partition by c.companyID order by pa.year))/
	LAG(pi.Revenue,4)over(partition by c.companyID order by pa.year)) as Annual_growth

	from Companies c join panw.IncomeStatement pi
	on c.CompanyID=pi.CompanyID
	join PANW.AnnualAndQuarterly pa
	on pa.AnnualAndQuarterlyID=pi.AnnualAndQuarterlyID

	union all

	-- crwd

	select	 ca.Year as year
			,ca.Quarterly as Quarterly,
			c.Ticker as Ticker,
			ci.Revenue as Revenue,
	LAG(ci.Revenue,4)over(partition by c.companyID order by ca.year) as Previous_years_income,
	((ci.Revenue-LAG(ci.Revenue,4)over(partition by c.companyID order by ca.year))/
	LAG(ci.Revenue,4)over(partition by c.companyID order by ca.year)) as Annual_growth

	from Companies c join CRWD.IncomeStatement ci
	on c.CompanyID=ci.CompanyID
	join CRWD.AnnualAndQuarterly ca
	on ca.AnnualAndQuarterlyID=ci.AnnualAndQuarterlyID
	
	union all

	-- zs

	select	za.Year as year,
			za.Quarterly as Quarterly,
			c.Ticker as Ticker,
			zi.Revenue as Revenue,
	LAG(zi.Revenue,4)over(partition by c.companyID order by za.year) as Previous_years_income,
	((zi.Revenue-LAG(zi.Revenue,4)over(partition by c.companyID order by za.year))/
	LAG(zi.Revenue,4)over(partition by c.companyID order by za.year)) as Annual_growth

	from Companies c join ZS.IncomeStatement zi
	on c.CompanyID=zi.CompanyID
	join ZS.AnnualAndQuarterly za
	on za.AnnualAndQuarterlyID=zi.AnnualAndQuarterlyID

)

select y.Ticker,AVG(y.Annual_growth) as AVG_Annual_growth ,STDEV(y.Annual_growth) as Deviation_Standard 
from YoY_Revenue_Growth y
group by y.Ticker
order by STDEV(y.Annual_growth) desc