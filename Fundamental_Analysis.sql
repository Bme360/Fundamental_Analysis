CREATE database Fundamental_analysis

use Fundamental_analysis
go


create table Companies
(
    CompanyID int primary key,
    FullName nvarchar(MAX) NOT NULL,
    Ticker nvarchar(6) NOT NULL,
    Industry nvarchar(MAX) NOT NULL,
    Price float NOT NULL,
    MarketValue decimal(18,2) NOT NULL,
    [P/E] float NULL,
    Beta float NOT NULL,
    FieldOfActivity nvarchar(MAX) NOT NULL,
    DirectorGeneral nvarchar(50) NOT NULL,
    YearIncorporated int NOT NULL,
    Headquarters nvarchar(MAX) NOT NULL
)




create schema PANW


create table PANW.AnnualAndQuarterly
(
	AnnualAndQuarterlyID int primary key,
	CompanyID int,
	[Year] int not null,
	Quarterly int not null,
	foreign key (CompanyID) references Companies(CompanyID)
)


create table PANW.IncomeStatement
(
	IncomeStatementID int primary key ,
	CompanyID int not null,
	Revenue decimal(18,2) not null,
	CostOfGoodsSold decimal(18,2) not null,
	GrossProfit decimal(18,2) not null,
	OperatingExpenses decimal(18,2) not null,
	OperatingIncome decimal(18,2) not null,
	IncomeTaxes decimal(18,2) not null,
	NetIncome decimal(18,2) not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (CompanyID) references Companies(CompanyID),
	foreign key (AnnualAndQuarterlyID) references PANW.AnnualAndQuarterly(AnnualAndQuarterlyID) 
)



create table PANW.BalanceSheet
(
	BalanceSheetID int primary key ,
	CompanyID int not null,
	TotalAssets decimal(18,2) not null,
	TotalLiabilities decimal(18,2) not null,
	TotalStockholdersEquity decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references PANW.AnnualAndQuarterly(AnnualAndQuarterlyID) ,
	foreign key (CompanyID) references Companies(CompanyID)
)



create table PANW.CashFlowStatement
(
	CashFlowStatementID int primary key ,
	CompanyID int not null,
	CashFromOperatingActivities decimal(18,2) not null,
	CashFromInvestingActivities decimal(18,2) not null,
	CashFromFinancingActivities decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references PANW.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


create table PANW.AnalystEPSEstimates
(
	AnalystEPSEstimatesID int primary key ,
	CompanyID int not null,
	CONSENSUS_ESTIMATE float not null,
	REPORTED_EPS float not null,
	REVENUE_ESTIMATE decimal(18,2)  not null,
	ACTUAL_REVENUE decimal(18,2) not null ,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references PANW.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


create schema ZS

create table ZS.AnnualAndQuarterly
(
	AnnualAndQuarterlyID int primary key,
	CompanyID int,
	[Year] int not null,
	Quarterly int not null,
	foreign key (CompanyID) references Companies(CompanyID)
)


create table ZS.IncomeStatement
(
	IncomeStatementID int primary key ,
	CompanyID int not null,
	Revenue decimal(18,2) not null,
	CostOfGoodsSold decimal(18,2) not null,
	GrossProfit decimal(18,2) not null,
	OperatingExpenses decimal(18,2) not null,
	OperatingIncome decimal(18,2) not null,
	IncomeTaxes decimal(18,2) not null,
	NetIncome decimal(18,2) not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (CompanyID) references Companies(CompanyID),
	foreign key (AnnualAndQuarterlyID) references ZS.AnnualAndQuarterly(AnnualAndQuarterlyID) 
)



create table ZS.BalanceSheet
(
	BalanceSheetID int primary key ,
	CompanyID int not null,
	TotalAssets decimal(18,2) not null,
	TotalLiabilities decimal(18,2) not null,
	TotalStockholdersEquity decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references ZS.AnnualAndQuarterly(AnnualAndQuarterlyID) ,
	foreign key (CompanyID) references Companies(CompanyID)
)



create table ZS.CashFlowStatement
(
	CashFlowStatementID int primary key ,
	CompanyID int not null,
	CashFromOperatingActivities decimal(18,2) not null,
	CashFromInvestingActivities decimal(18,2) not null,
	CashFromFinancingActivities decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references ZS.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


create table ZS.AnalystEPSEstimates
(
	AnalystEPSEstimatesID int primary key ,
	CompanyID int not null,
	CONSENSUS_ESTIMATE float not null,
	REPORTED_EPS float not null,
	REVENUE_ESTIMATE decimal(18,2)  not null,
	ACTUAL_REVENUE decimal(18,2) not null ,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references ZS.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


create schema CRWD

create table CRWD.AnnualAndQuarterly
(
	AnnualAndQuarterlyID int primary key,
	CompanyID int,
	[Year] int not null,
	Quarterly int not null,
	foreign key (CompanyID) references Companies(CompanyID)
)


create table CRWD.IncomeStatement
(
	IncomeStatementID int primary key ,
	CompanyID int not null,
	Revenue decimal(18,2) not null,
	CostOfGoodsSold decimal(18,2) not null,
	GrossProfit decimal(18,2) not null,
	OperatingExpenses decimal(18,2) not null,
	OperatingIncome decimal(18,2) not null,
	IncomeTaxes decimal(18,2) not null,
	NetIncome decimal(18,2) not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (CompanyID) references Companies(CompanyID),
	foreign key (AnnualAndQuarterlyID) references CRWD.AnnualAndQuarterly(AnnualAndQuarterlyID) 
)



create table CRWD.BalanceSheet
(
	BalanceSheetID int primary key ,
	CompanyID int not null,
	TotalAssets decimal(18,2) not null,
	TotalLiabilities decimal(18,2) not null,
	TotalStockholdersEquity decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references CRWD.AnnualAndQuarterly(AnnualAndQuarterlyID) ,
	foreign key (CompanyID) references Companies(CompanyID)
)



create table CRWD.CashFlowStatement
(
	CashFlowStatementID int primary key ,
	CompanyID int not null,
	CashFromOperatingActivities decimal(18,2) not null,
	CashFromInvestingActivities decimal(18,2) not null,
	CashFromFinancingActivities decimal(18,2)  not null,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references CRWD.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


create table CRWD.AnalystEPSEstimates
(
	AnalystEPSEstimatesID int primary key ,
	CompanyID int not null,
	CONSENSUS_ESTIMATE float not null,
	REPORTED_EPS float not null,
	REVENUE_ESTIMATE decimal(18,2)  not null,
	ACTUAL_REVENUE decimal(18,2) not null ,
	AnnualAndQuarterlyID int not null ,
	foreign key (AnnualAndQuarterlyID) references CRWD.AnnualAndQuarterly(AnnualAndQuarterlyID),
	foreign key (CompanyID) references Companies(CompanyID)
)


insert into Companies(CompanyID,FullName,Ticker,Industry,Price,MarketValue,[P/E],Beta,FieldOfActivity,DirectorGeneral,YearIncorporated,Headquarters)
values
(1,'PALO ALTO NETWORKS, INC.','PANW',
'Software & IT Services',207.89 
, 140714700000 ,128.5305,0.94,
'Provides cybersecurity solutions, Network security management solution, Prisma AIRS to protect customers, entire AI ecosystem and Provides several more solutions…',
'Nikesh Arora',	2005,	'3000 Tannery Way, SANTA CLARA, CA, 95054 US'),

(2,'ZSCALER, INC.','ZS',
'Software & IT Services',300.25 , 47529820000 ,null,1.06,
'For secure internet browsing, for secure access to private applications, both based on principles...',
'Jay Chaudhry',	2007,	'120 Holger Way, SAN JOSE, CA, 95134 US'),

(3,'CROWDSTRIKE HOLDINGS, INC.','CRWD',
'Software & IT Services',484.65 
, 121625389215 ,null,1.16,
'Expands its activities to protect workloads, protect identities, and threat intelligence…',
'George Kurtz',	2011,	'206 E. 9TH STREET, SUITE 1400, AUSTIN, TX, 78701 US')



--********** PANW ************--

insert into PANW.AnnualAndQuarterly(AnnualAndQuarterlyID,CompanyID,[Year],Quarterly)
values
(1,1,2025,4),
(2,1,2025,3),
(3,1,2025,2),
(4,1,2025,1),

(5,1,2024,4),
(6,1,2024,3),
(7,1,2024,2),
(8,1,2024,1),

(9,1,2023,4),
(10,1,2023,3),
(11,1,2023,2),
(12,1,2023,1),

(13,1,2022,4),
(14,1,2022,3),
(15,1,2022,2),
(16,1,2022,1),

(17,1,2021,4),
(18,1,2021,3),
(19,1,2021,2),
(20,1,2021,1),

(21,1,2020,4),
(22,1,2020,3),
(23,1,2020,2),
(24,1,2020,1)



insert into PANW.IncomeStatement(IncomeStatementID,CompanyID,Revenue,CostOfGoodsSold,GrossProfit,OperatingExpenses,OperatingIncome,IncomeTaxes,NetIncome,AnnualAndQuarterlyID)
values

(1,1,2536300000,679000000,1857300000,1360100000,497200000,338000000,253800000,1),
(2,1,2289000000,619300000,1669700000,1450900000,218800000,48400000,262100000,2),
(3,1,2257400000,599200000,1658200000,1417800000,240400000,57500000,267300000,3),
(4,1,2138800000,554100000,1584700000,1298200000,286500000,17900000,350700000,4),

(5,1,2189500000,573700000,1615800000,1377400000,238400000,-38700000,357700000,5),
(6,1,1984800000,513600000,1471200000,1294500000,176700000,-27600000,278800000,6),
(7,1,1975100000,499100000,1476000000,1422400000,53600000,-1611400000,1746900000,7),
(8,1,1878100000,472800000,1405300000,1190100000,215200000,88400000,194200000,8),

(9,1,1953300000,506800000,1446500000,1193000000,253500000,88800000,227700000,9),
(10,1,1720900000,474800000,1246100000,1167400000,78700000,23200000,107800000,10),
(11,1,1655100000,466200000,1188900000,1149000000,39900000,200000,84200000,11),
(12,1,1563400000,461900000,1101500000,1086300000,15200000,14400000,20000000,12),

(13,1,1550500000,492300000,1058200000,1042800000,15400000,14000000,3300000,13),
(14,1,1386700000,440500000,946200000,993800000,-47600000,20700000,-73200000,14),
(15,1,1316900000,405300000,911600000,985500000,-73900000,12700000,-93500000,15),
(16,1,1247400000,380600000,866800000,949500000,-82700000,12400000,-103600000,16),

(17,1,1219300000,358900000,860400000,920800000,-60400000,17000000,-119300000,17),
(18,1,1073900000,330600000,743300000,853700000,-110400000,-5300000,-145100000,18),
(19,1,1016900000,307600000,709300000,798100000,-88800000,12300000,-142300000,19),
(20,1,946000000,277800000,668200000,712700000,-44500000,9900000,-92200000,20),

(21,1,950400000,290400000,660000000,677800000,-17800000,10500000,-58900000,21),
(22,1,869400000,258300000,611100000,667600000,-56500000,7000000,-74800000,22),
(23,1,816700000,233100000,583600000,636500000,-52900000,12600000,-73700000,23),
(24,1,771900000,217700000,554200000,606000000,-51800000,5100000,-59600000,24)



insert into PANW.BalanceSheet(BalanceSheetId,CompanyID,TotalAssets,TotalLiabilities,TotalStockholdersEquity,AnnualAndQuarterlyID)
values

(1,1,22002800000,14772300000,7230500000,2),
(2,1,20951700000,14576400000,6375300000,3),
(3,1,20374600000,14462800000,5911800000,4),

(4,1,19990900000,14821200000,5169700000,5),
(5,1,17930800000,13463000000,4467800000,6),
(6,1,18292000000,13934800000,4357200000,7),
(7,1,14808500000,12638000000,2170500000,8),

(8,1,14501100000,12752700000,1748400000,9),
(9,1,14170500000,12938100000,1232400000,10),
(10,1,13163400000,1243400000,729000000,11),
(11,1,12543800000,12035800000,508000000,12),

(12,1,12253600000,12043600000,210000000,13),
(13,1,11100000000,10762400000,337600000,14),
(14,1,10400500000,10282700000,117800000,15),
(15,1,10426400000,9907500000,518900000,16),

(16,1,10241600000,9607100000,634500000,17),
(17,1,9562100000,8564900000,997200000,18),
(18,1,9488400000,8451100000,1037300000,19),
(19,1,8726500000,7979500000,747000000,20),

(20,1,9065400000,7963600000,1101800000,21),
(21,1,6501800000,5757100000,744700000,22),
(22,1,7184100000,5575600000,1608500000,23),
(23,1,6824800000,5308400000,1516400000,24)





insert into PANW.CashFlowStatement(CashFlowStatementID,CompanyID,CashFromOperatingActivities,CashFromInvestingActivities,CashFromFinancingActivities,AnnualAndQuarterlyID)
values
(1,1,-2695200000,1442200000,404800000,1),
(2,1,628700000,-517600000,47100000,2),
(3,1,556900000,-380800000,-232200000,3),
(4,1,1509600000,-543800000,219700000,4),

(5,1,512700000,-168500000,-179300000,5),
(6,1,528900000,113100000,-10494000000,6),
(7,1,690000000,-1325500000,-72600000,7),
(8,1,1526000000,-129000000,-41800000,8),

(9,1,414100000,362600000,-1634800000,9),
(10,1,432100000,87900000,128200000,10),
(11,1,694600000,-1164500000,-250800000,11),
(12,1,1236700000,-1319800000,31100000,12),

(13,1,523700000,-472100000,-353100000,13),
(14,1,389500000,42900000,66300000,14),
(15,1,482600000,-274300000,-558500000,15),
(16,1,588900000,-229900000,38700000,16),

(17,1,325800000,-2400000,-335600000,17),
(18,1,277800000,-207600000,-298500000,18),
(19,1,364500000,-384400000,-5400000,19),
(20,1,534900000,-886200000,-464500000,20),

(21,1,333700000,-667600000,1805500000,21),
(22,1,169900000,274700000,-959300000,22),
(23,1,306900000,436400000,-6100000,23),
(24,1,225200000,244500000,167100000,24)


--insert into PANW.AnalystEPSEstimates(AnalystEPSEstimatesID,CompanyID,CONSENSUS_ESTIMATE,REPORTED_EPS,REVENUE_ESTIMATE,ACTUAL_REVENUE,AnnualAndQuarterlyID)
--values
--(1,1,0.89,0.95,2500000000,1),
--(2,1,0.77,0.8,2280000000,2),
--(3,1,0.75,0.81,2240000000,3),
--(4,1,0.74,0.78,2120000000,4),
--(5,1,0.7045,0.755,2160000000,5),
--(6,1,0.6265,0.66,1970000000,6),
--(7,1,0.29,0.4,1970000000,7),
--(8,1,0.24,0.315,1840000000,8),
--(9,1,0.645,0.72,1960000000,9),
--(10,1,0.115,0.19,1710000000,10),
--(11,1,0.06,0.17,1650000000,11),
--(12,1,0.05,0.06,1550000000,12)

--********** ZS ************--

insert into ZS.AnnualAndQuarterly(AnnualAndQuarterlyID,CompanyID,[Year],Quarterly)
values
(1,2,2025,4),
(2,2,2025,3),
(3,2,2025,2),
(4,2,2025,1),

(5,2,2024,4),
(6,2,2024,3),
(7,2,2024,2),
(8,2,2024,1),

(9,2,2023,4),
(10,2,2023,3),
(11,2,2023,2),
(12,2,2023,1),

(13,2,2022,4),
(14,2,2022,3),
(15,2,2022,2),
(16,2,2022,1),

(17,2,2021,4),
(18,2,2021,3),
(19,2,2021,2),
(20,2,2021,1),

(21,2,2020,4),
(22,2,2020,3),
(23,2,2020,2),
(24,2,2020,1)

insert into ZS.IncomeStatement(IncomeStatementID,CompanyID,Revenue,CostOfGoodsSold,GrossProfit,OperatingExpenses,OperatingIncome,IncomeTaxes,NetIncome,AnnualAndQuarterlyID)
values

(1,2,719226000,172240000,546986000,579280000,-32242000,15675000,-17578000,1),
(2,2,678034000,155978000,522056000,547467000,-25411000,8688000,-4125000,2),
(3,2,647900000,148498000,499402000,539542000,-40140000,-8813000,-7724000,3),
(4,2,627955000,141462000,486493000,517160000,-30667000,7637000,-12051000,4),

(5,2,592868000,130205000,462663000,489613000,-26950000,9740000,-14878000,5),
(6,2,553201000,118331000,434870000,437883000,-3013000,1742000,19124000,6),
(7,2,524999000,117199000,407800000,453257000,-45457000,7964000,-28469000,7),
(8,2,496703000,111394000,385309000,431366000,-46057000,8997000,-33483000,8),

(9,2,455006000,102682000,352324000,396876000,-44552000,4648000,-30674000,9),
(10,2,418800000,95849000,322951000,378697000,-55746000,6685000,-46046000,10),
(11,2,387598000,87604000,299994000,365232000,-65238000,3692000,-57453000,11),
(12,2,355548000,76697000,278851000,347938000,-69087000,4746000,-68162000,12),

(13,2,318059000,68308000,249751000,332280000,-82529000,2498000,-97652000,13),
(14,2,286807000,64022000,222785000,309382000,-86597000,-490000,-101405000,14),
(15,2,255563000,57783000,197780000,281712000,-83932000,2161000,-100420000,15),
(16,2,230517000,52169000,178348000,252719000,-74371000,2479000,-90801000,16),

(17,2,197074000,45478000,151596000,218993000,-67397000,845000,-81023000,17),
(18,2,176404000,38977000,137427000,181277000,-43850000,1837000,-58459000,18),
(19,2,157044000,34135000,122909000,176807000,-53898000,1671000,-67541000,19),
(20,2,142578000,31727000,110851000,153518000,-42667000,498000,-55006000,20),

(21,2,125887000,31358000,94529000,139416000,-44887000,457000,-49549000,21),
(22,2,110524000,24579000,85945000,106459000,-20514000,421000,-19337000,22),
(23,2,101268000,20238000,81030000,111310000,30280000,716000,-29154000,23),
(24,2,93590000,19558000,74032000,92307000,-18275000,794000,-17076000,24)


insert into ZS.BalanceSheet(BalanceSheetId,CompanyID,TotalAssets,TotalLiabilities,TotalStockholdersEquity,AnnualAndQuarterlyID)
values

(1,2,6419888000,4620615000,1799273000,1),
(2,2,5339628000,3534689000,1804939000,2),
(3,2,5005968000,3398622000,1607346000,3),
(4,2,4709002000,3280457000,1428545000,4),

(5,2,4704968000,3430866000,1274102000,5),
(6,2,4198751000,3105612000,1093139000,6),
(7,2,3934226000,2975370000,958856000,7),
(8,2,3635584000,2828059000,807525000,8),

(9,2,3608317000,2883205000,725112000,9),
(10,2,3200712000,2599438000,601274000,10),
(11,2,3039956000,2511299000,528657000,11),
(12,2,2835732000,2404457000,431275000,12),

(13,2,2832665000,2259365000,573300000,13),
(14,2,2524544000,1992967000,531577000,14),
(15,2,2422021000,1882654000,539367000,15),
(16,2,2271118000,1740919000,530199000,16),

(17,2,2257631000,1728736000,528895000,17),
(18,2,2062276000,1554169000,508107000,18),
(19,2,1969417000,1466713000,502704000,19),
(20,2,1852947000,1360842000,492105000,20),

(21,2,1833458000,1348629000,484829000,21),
(22,2,735964000,401170000,334794000,22),
(23,2,676425000,357261000,319164000,23),
(24,2,636228000,322176000,314052000,24)


insert into ZS.CashFlowStatement(CashFlowStatementID,CompanyID,CashFromOperatingActivities,CashFromInvestingActivities,CashFromFinancingActivities,AnnualAndQuarterlyID)
values
(1,2,250604000,-247582000,395111000,1),
(2,2,211081000,21702000,-399000,2),
(3,2,179433000,518000,24910000,3),
(4,2,331335000,-201660000,890000,4),

(5,2,203557000,-74188000,34514000,5),
(6,2,173414000,-360242000,7439000,6),
(7,2,142069000,-86205000,20999000,7),
(8,2,260806000,-162545000,1256000,8),

(9,2,135936000,-180415000,31388000,9),
(10,2,108469000,-91274000,1090000,10),
(11,2,89481000,70054000,12532000,11),
(12,2,128457000,-57702000,980000,12),

(13,2,103138000,291488000,23691000,13),
(14,2,77241000,106515000,1318000,14),
(15,2,48262000,-23873000,13734000,15),
(16,2,93271000,-67000,2594000,16),

(17,2,44736000,103120000,21452000,17),
(18,2,73368000,-64790000,2665000,18),
(19,2,30404000,-50112000,13039000,19),
(20,2,53532000,-97886000,459000000,20),

(21,2,31635000,-1018700000,1004324000,21),
(22,2,20822000,21440000,5796000,22),
(23,2,5431000,-7276000,903000000,23),
(24,2,21429000,-33626000,3059000,24)



--********** CRWD ************--

insert into CRWD.AnnualAndQuarterly(AnnualAndQuarterlyID,CompanyID,[Year],Quarterly)
values
(1,3,2025,2),
(2,3,2025,1),

(3,3,2024,4),
(4,3,2024,3),
(5,3,2024,2),
(6,3,2024,1),

(7,3,2023,4),
(8,3,2023,3),
(9,3,2023,2),
(10,3,2023,1),

(11,3,2022,4),
(12,3,2022,3),
(13,3,2022,2),
(14,3,2022,1),

(15,3,2021,4),
(16,3,2021,3),
(17,3,2021,2),
(18,3,2021,1),

(19,3,2020,4),
(20,3,2020,3),
(21,3,2020,2),
(22,3,2020,1),

(23,3,2019,4),
(24,3,2019,3)

insert into CRWD.IncomeStatement(IncomeStatementID,CompanyID,Revenue,CostOfGoodsSold,GrossProfit,OperatingExpenses,OperatingIncome,IncomeTaxes,NetIncome,AnnualAndQuarterlyID)
values

(1,3,1168952000,310283000,858669000,971648000,-112979000,5971000,-77675000,1),
(2,3,1103434000,289143000,814291000,938947000,-124656000,21106000,-110207000,2),

(3,3,1058538000,273990000,784548000,869849000,-85301000,46268000,-92282000,3),
(4,3,1010178000,255087000,755091000,810814000,-55723000,6281000,-16822000,4),
(5,3,963872000,237401000,726471000,712813000,13658000,10914000,47013000,5),
(6,3,921036000,225003000,696033000,689097000,6936000,7667000,42820000,6),

(7,3,845335000,208572000,636763000,607092000,29671000,13609000,53699000,7),
(8,3,786014000,195004000,591010000,587847000,3163000,9603000,26665000,8),
(9,3,731626000,182917000,548709000,564082000,-15373000,4611000,8472000,9),
(10,3,692580000,169230000,523350000,542806000,-19456000,4409000,491000,10),

(11,3,637367000,175604000,461763000,523263000,-61500000,5314000,-47481000,11),
(12,3,580882000,158228000,422654000,479076000,-56422000,8870000,-54956000,12),
(13,3,535153000,140567000,394586000,442893000,-48307000,4780000,-49285000,13),
(14,3,487834000,126832000,361002000,384885000,-23883000,3440000,-31523000,14),

(15,3,431010000,112620000,318390000,341924000,-23534000,13582000,-41980000,15),
(16,3,380051000,101664000,278387000,318651000,-40264000,4473000,-50455000,16),
(17,3,337690000,90432000,247258000,294661000,-47403000,4238000,-57318000,17),
(18,3,302843000,78505000,224338000,255685000,-31347000,50062000,-85049000,18),

(19,3,264929000,66732000,198197000,214000000,-15803000,2832000,-19002000,19),
(20,3,232460000,61527000,170933000,195092000,-24159000,451000,-24531000,20),
(21,3,198971000,54391000,144580000,174571000,-29991000,441000,-29874000,21),
(22,3,178078000,46895000,131183000,153759000,-22576000,1036000,-19222000,22),

(23,3,152109000,43417000,108692000,139825000,-31133000,333000,-28408000,23),
(24,3,125119000,37355000,87764000,126282000,-38518000,434000,-35505000,24)



insert into CRWD.BalanceSheet(BalanceSheetId,CompanyID,TotalAssets,TotalLiabilities,TotalStockholdersEquity,AnnualAndQuarterlyID)
values

(1,3,9288859000,5494168000,3794691000,1),
(2,3,8720362000,5229348000,3491014000,2),

(3,3,8701578000,5382661000,3318917000,3),
(4,3,7782958000,4687347000,3095611000,4),
(5,3,7202474000,4311884000,2890590000,5),
(6,3,6841985000,4273203000,2568782000,6),

(7,3,6646520000,4309431000,2337089000,7),
(8,3,5831056000,3770209000,2060847000,8),
(9,3,5520458000,3650358000,1870100000,9),
(10,3,5137858000,3503499000,1634359000,10),

(11,3,5026540000,3539106000,1487434000,11),
(12,3,4469443000,3131811000,1337632000,12),
(13,3,4154236000,2910889000,1243347000,13),
(14,3,3835835000,2718838000,2226997000,14),

(15,3,3618381000,2580738000,1037643000,15),
(16,3,3299617000,2340047000,959570000,16),
(17,3,3136045000,2224644000,911401000,17),
(18,3,2881171000,2027774000,853397000,18),

(19,3,2732533000,1860659000,871874000,19),
(20,3,1749509000,934724000,814785000,20),
(21,3,1616952000,824937000,792015000,21),
(22,3,1519396000,766243000,753153000,22),

(23,3,1404906000,662299000,742607000,23),
(24,3,1256054000,539012000,717042000,24)



insert into CRWD.CashFlowStatement(CashFlowStatementID,CompanyID,CashFromOperatingActivities,CashFromInvestingActivities,CashFromFinancingActivities,AnnualAndQuarterlyID)
values
(1,3,332832000,-48779000,74187000,1),
(2,3,384107000,-101830000,2134000,2),

(3,3,345722000,-325019000,46386000,3),
(4,3,326136000,-105581000,844000,4),
(5,3,326641000,-54890000,62496000,5),
(6,3,383228000,-51098000,-2518000,6),

(7,3,347016000,20395000,33460000,7),
(8,3,273518000,-468836000,2053000,8),
(9,3,244781000,41760000,49737000,9),
(10,3,300892000,66031000,7908000,10),

(11,3,273293000,-319140000,29134000,11),
(12,3,242851000,-97419000,4976000,12),
(13,3,209906000,-79149000,38759000,13),
(14,3,214957000,-60950000,4568000,14),

(15,3,159718000,-93660000,26178000,15),
(16,3,159058000,-44735000,7554000,16),
(17,3,108475000,-41175000,36190000,17),
(18,3,147533000,-384946000,2609000,18),

(19,3,114463000,-17301000,760529000,19),
(20,3,88501000,-98375000,5171000,20),
(21,3,55025000,-23608000,27542000,21),
(22,3,98577000,634711000,6893000,22),

(23,3,66107000,-572115000,27310000,23),
(24,3,38635000,-27262000,-968000,24)


