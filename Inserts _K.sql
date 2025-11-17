--- Ejemplos de sentencias SQL para insertar, eliminar y actualizar registros en la tabla kitchens.restaurants ---
------------------------------------------------------------------------------------------------------------------

--- Ejemplo para insertar nuevos registros en la tabla restaurants
insert into kitchens.restaurants (
    name,
    address,
    phone
) values (
    'Pasta Palace',
    '123 Noodle St',
    '555-1234'
), (
    'Burger Barn',
    '456 Patty Ave',
    '555-5678'
), (
    'Sushi Central',
    '789 Roll Rd',
    '555-9012'
)

--- Ejemplo para eliminar un registro de la tabla restaurants
delete from kitchens.restaurants
where id = 7

--- Ejemplo para actualizar un registro existente en la tabla restaurants
update kitchens.restaurants
set phone = '555-0000'
where name = 'Burger Barn'

--- Ejemplo para insertar un nuevo registro en la tabla restaurants
insert into kitchens.restaurants (
    name,
    address,
    phone
) values (
    'Taco Tower',
    '321 Salsa Blvd',
    '555-3456'
)

--- Ejemplos de sentencias SQL para insertar, eliminar y actualizar registros en la tabla kitchens.dishes ---
-------------------------------------------------------------------------------------------------------------

--- Ejemplo para insertar nuevos registros en la tabla dishes
insert into kitchens.dishes (
    restaurant_id,
    name,
    price,
    type
) values (
    1,
    'Spaghetti Carbonara',
    12.99,
    'Main Course'
), (
    2,
    'Cheeseburger',
    9.49,
    'Main Course'
), (
    1,
    'Bruschetta',
    6.99,
    'Appetizer'
)

--- Ejemplo para eliminar un registro de la tabla dishes
delete from kitchens.dishes
where id = 9

--- Ejemplo para actualizar un registro existente en the tabla dishes
update kitchens.dishes 
set price = 10.99
where name = 'Cheeseburger'

--- Ejemplo para insertar un nuevo registro en la tabla dishes
insert into kitchens.dishes (
    restaurant_id,
    name,
    price,
    type
) values (
    3,
    'California Roll',
    8.99,
    'Main Course'
)

--- Ejemplos de sentencias SQL para insertar, eliminar y actualizar registros en la tabla kitchens.providers ---
----------------------------------------------------------------------------------------------------------------

--- Ejemplo para insertar nuevos registros en la tabla providers
insert into kitchens.providers (
    name,
    phone,
    address
) values (
    'Fresh Farms',
    '555-1111',
    '100 Farm Lane'
), (
    'Oceanic Supplies',
    '555-2222',
    '200 Sea St'
), (
    'Veggie World',
    '555-3333',
    '300 Green Blvd'
)

--- Ejemplo para eliminar un registro de the tabla providers
delete from kitchens.providers
where id = 5

--- Ejemplo para actualizar un registro existente en la tabla providers
update kitchens.providers
set phone = '555-4444'
where name = 'Veggie World'

--- Ejemplo para insertar un nuevo registro en la tabla providers
insert into kitchens.providers (
    name,
    phone,
    address
) values (
    'Bakery Best',
    '555-5555',
    '400 Bread Rd'
)

--- Ejemplos de sentencias SQL para insertar, eliminar y actualizar registros en la tabla kitchens.ingredients ---
------------------------------------------------------------------------------------------------------------------

--- Ejemplo para insertar nuevos registros en la tabla ingredients
insert into kitchens.ingredients (
    provider_id,
    name,
    category
) values (
    1,
    'Tomatoes',
    'Vegetable'
), (
    2,
    'Salmon',
    'Seafood'
), (
    3,
    'Lettuce',
    'Vegetable'
)

--- Ejemplo para eliminar un registro de la tabla ingredients
delete from kitchens.ingredients
where id = 6

--- Ejemplo para actualizar un registro existente en la tabla ingredients
update kitchens.ingredients
set category = 'Fruit'
where name = 'Tomatoes'

--- Ejemplo para insertar un nuevo registro en la tabla ingredients
insert into kitchens.ingredients (
    provider_id,
    name,
    category
) values (
    1,
    'Basil',
    'Herb'
)

--- Ejemplos de sentencias SQL para insertar, eliminar y actualizar registros en la tabla kitchens.dishes_ingredients ---
-------------------------------------------------------------------------------------------------------------------------

--- Ejemplo para insertar nuevos registros en la tabla dishes_ingredients
insert into kitchens.dishes_ingredients (
    dish_id,
    ingredient_id,
    availability_date
) values (
    1,
    1,
    '2024-06-01'
), (
    2,
    2,
    '2024-06-02'
), (
    3,
    3,
    '2024-06-03'
)

--- Ejemplo para eliminar un registro de la tabla dishes_ingredients
delete from kitchens.dishes_ingredients
where dish_id = 2 and ingredient_id = 2

--- Ejemplo para actualizar un registro existente en la tabla dishes_ingredients
update kitchens.dishes_ingredients
set availability_date = '2024-06-10'
where dish_id = 1 and ingredient_id = 1

--- Ejemplo para insertar un nuevo registro en la tabla dishes_ingredients
insert into kitchens.dishes_ingredients (
    dish_id,
    ingredient_id,
    availability_date
) values (
    1,
    4,
    '2024-06-15'
)