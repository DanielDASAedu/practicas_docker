-- Recuperar los nombres de los usuarios y la base de datos.
\getenv app_user POSTGRES_APP_USER
\getenv admin_user POSTGRES_USER
\getenv db_name POSTGRES_DB

-- Crear la tabla de departamentos y usuarios.
CREATE TABLE IF NOT EXISTS public.departments (

    id SERIAL PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    localization VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS public.employees (
    id SERIAL PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    job VARCHAR(100),

    dept_id INT,

    CONSTRAINT fk_department
        FOREIGN KEY (dept_id) 
        REFERENCES departments (id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Permitir la conexión a la base de datos.
GRANT CONNECT ON DATABASE :"db_name"
TO :"app_user";

-- Permitir utilizar el esquema public.
GRANT USAGE ON SCHEMA public
TO :"app_user";

-- Permisos sobre las tablas existentes.
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO :"app_user";

-- Permisos sobre las secuencias.
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO :"app_user";

-- Permisos por defecto para futuras tablas.
ALTER DEFAULT PRIVILEGES
FOR ROLE :"admin_user"
IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLES TO :"app_user";

-- Permisos por defecto para futuras secuencias.
ALTER DEFAULT PRIVILEGES
FOR ROLE :"admin_user"
IN SCHEMA public
GRANT USAGE, SELECT
ON SEQUENCES TO :"app_user";