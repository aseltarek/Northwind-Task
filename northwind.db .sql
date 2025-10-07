-- Q1: What is the category ID for Meat & Poultry?
SELECT * FROM Categories
SELECT  
     categoryid ,
     categoryname
FROM 
      Categories
WHERE 
    categoryname='Meat/Poultry'


-- Q2: What is the name of the most expensive product that it out of stock in the “Meat” category ?
SELECT 
    P.unitPrice,
    p.unitsinstock,
    c.CategoryName
 FROM 
     Products AS p
JOIN 
     Categories  as c 
using(categoryid)
where  
     p.UnitsInStock= 0 AND c.CategoryName='Meat/Poultry'
order by p.UnitPrice desc 
limit 1 

-- Q3: For this product in the previous question , what are the order IDs when it was sold with 25% discount with quantity over 50?
SELECT 
    c.CategoryName,
    o.quantity,
    o.discount,
    o.orderid
FROM 
     Products AS p
JOIN 
     Categories  as c 
using(categoryid)
JOIN 
    [Order Details] as o
USING(productid)
where  
     p.UnitsInStock= 0 AND c.CategoryName='Meat/Poultry'
     AND  o.discount=0.25 and quantity > 50
order by p.UnitPrice desc 
limit 1 
 

-- Q4: What is the most common title for the employees that are based in USA or UK and their title of courtesy are "Dr."?
select 
     count(*) as NUM_TITLE ,
     title ,
     titleofcourtesy,
     country
from
     Employees
where  
     country in ('USA','UK') AND titleofcourtesy='Dr.'
GROUP BY title
order by NUM_TITLE DESC
limit 1 



-- Q5: Some shipments returned as the address wasn't clear. It was being shipped to a country inside America and to a street have "rue" in it's name. 
SELECT 
       shipname,
       shipregion,
       shipcountry,
       shipaddress
FROM 
    Orders
WHERE shipregion LIKE '%America%'
AND shipaddress  like '%rue%'
            













