--- Consultas de selección en la base de datos kitchens

--- Ejemplo para consultar todos los registros de la tabla restaurants
select * from kitchens.restaurants

--- Ejemplo para consultar todos los registros de la tabla dishes
select * from kitchens.dishes

--- Ejemplo para consultar registros con una condición específica en la tabla dishes
select * from kitchens.dishes
where price < 10.00

--- Ejemplo para consultar campos específicos de un registro en la tabla dishes
select * from kitchens.providers

--- Ejemplo para consultar todos los registros de la tabla ingredients
select * from kitchens.ingredients

--- Ejemplo para consultar el nombre y categoría de un ingrediente específico
select name, category from kitchens.ingredients
where id = 3

--- Ejemplo para consultar todos los registros de la tabla dishes_ingredients
select * from kitchens.dishes_ingredients