# Ejecutar el entorno de desarrollo con el usuario local y en modo dettached
LOCAL_UID="$(id -u)" \
LOCAL_GID="$(id -g)" \
docker compose -f compose.dev.yml up -d


# Para mostrar por pantalla los logs del contenedor de la api
docker compose -f compose.dev.yml logs -f api

# Acceso a la base de datos
Cuando ambos servicios estén preparados, tendrás:

pgAdmin 4
http://localhost:5050

# Detener los servicios
docker compose -f compose.dev.yml down

# Detener todos los servicios y borrarlo todo
docker compose -f compose.dev.yml down -v --rmi all --remove-orphans

# En caso de modificar el docker compose
docker compose -f compose.dev.yml up --build

# Probar endpoints de departamentos y empleados
Importar pruebas_bruno_endpoints_api.yml en Bruno. Probar pruebas una vez desplegado todos los servicios