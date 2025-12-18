select * from warehouses;

-- No null values
select * from warehouses where warehouseCode is null or warehouseName is null or warehousePctCap is null