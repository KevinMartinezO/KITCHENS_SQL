--- Ejemplos de sentencias SQL para crear las tablas del esquema kitchens ---
-----------------------------------------------------------------------------

--- Creación del esquema kitchens
create schema kitchens

--- Creación de la tabla restaurants
create table kitchens.restaurants (
    id int IDENTITY(1,1) primary key,
    name nvarchar(100) not null,
    address nvarchar(200) not null unique,
    phone nvarchar(20) not null unique,
)

--- Eliminación de la tabla restaurants
drop table kitchens.restaurants

--- Creación de la tabla dishes
create table kitchens.dishes (
    id int IDENTITY(1,1) PRIMARY KEY,
    restaurant_id int not null,
    name nvarchar(100) not null,
    price decimal(10,2) not null,
    type nvarchar(100) not null
)

--- Agregar clave foránea a la tabla dishes
alter table kitchens.dishes
--- Clave foránea que referencia a la tabla restaurants
add constraint fk_dishes_restaurants
--- Llave foránea sobre la columna restaurant_id
foreign key (restaurant_id) references kitchens.restaurants(id)

--- Creación de la tabla providers
create table kitchens.providers (
    id int IDENTITY(1,1) primary key,
    name nvarchar(100) not null,
    phone nvarchar(20) not null unique,
    address nvarchar(200) not null unique
)

--- Creación de la tabla ingredients
create table kitchens.ingredients (
    id int IDENTITY(1,1) primary key,
    provider_id int not null,
    name nvarchar(100) not null,
    category nvarchar(100) not null
)

--- Agregar clave foránea a la tabla ingredients
alter table kitchens.ingredients
--- Clave foránea que referencia a la tabla providers
add constraint fk_ingredients_providers
--- Llave foránea sobre la columna provider_id
foreign key (provider_id) references kitchens.providers(id)

--- Creación de la tabla dishes_ingredients para la relación muchos a muchos
create table kitchens.dishes_ingredients (
    dish_id int not null,
    ingredient_id int not null,
    availability_date date not null
)

--- Agregar claves foráneas a la tabla dishes_ingredients
alter table kitchens.dishes_ingredients
--- Clave primaria compuesta por dish_id e ingredient_id
add constraint pk_di primary key (dish_id, ingredient_id)

--- Clave foránea para dish_id
alter table kitchens.dishes_ingredients
--- Llave foránea sobre la columna dish_id
add constraint fk_di_dishes foreign key (dish_id) references kitchens.dishes(id)

--- Clave foránea para ingredient_id
alter table kitchens.dishes_ingredients
--- Llave foránea sobre la columna ingredient_id
add constraint fk_di_ingredients foreign key (ingredient_id) references kitchens.ingredients(id)

--- Agregar una nueva columna 'active' a la tabla dishes_ingredients
alter table kitchens.dishes_ingredients add active bit not null default 1