use World
Select c.Continent , c.Population  From Country c

Select c.Continent , SUM(CAST(c.Population AS BIGINT)) AS 'TotalPopulation' From Country c
Group By c.Continent;

Select c.Region , Round(AVG(c.LifeExpectancy),0) As 'AVGLifeExpectancy' From Country c
Group By C.Region;

Select c.Continent , MAX(c.SurfaceArea) As 'MAX Area' , MIN(c.SurfaceArea) AS 'MINArea' From Country c
Group By c.Continent;

Select c.Continent , count(c.Capital) As'NCapital'  From Country c
Group By c.Continent;

Select c.Continent , SUM(C.GNP) As 'Total GNP' , ROUND(AVG(C.GNP),0) AS 'AVG GNP' From Country c
Group By c.Continent;


