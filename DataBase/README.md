# Database

* Aunque se va a implementar el **ORM** de Spring Boot JPA. Es buen practica diseñar y implementar y probar la base de datos.

    ## Diagrama

    ![IrregularVerbsApp Database Diagram](/Diagrams/db/db.png)

    ## PostgreSQL

    * La base de datos elegida es postgreSQL 
    * Los pasos a seguir para crear la base de datos son los siguientes

        ### Pasos 

        * **Ingresar a PosgreSQL**

            ```bash
                sudo -u postgres psql
            ```
        * **Creacion de un usuario**

            ```sql
                CREATE USER solus WITH PASSWORD '123456';
            ```
        *  **Creacion de un rol**

            ```sql
                CREATE ROLE admin;
            ```
        * **Asignar permisos a un rol**

            ```sql
                ALTER ROLE admin CREATEDB;
            ```

        * **Asignar rol a usuario**

            ```sql
                GRANT admin TO solus;
            ```
        * **Crear Base de datos**

            ```sql
                CREATE DATABASE irregular_verbs OWNER solus;
            ```
        * **Ingresar con usuario Definido**

            ```sql
                psql -h localhost -p 5432 -U "solus" -d irregular_verbs;
            ```
        ---

        * [**`SQL CREATE TABLES`**](/DataBase/db.sql)  sql para crear las entidades en base al diagrama definido

        * [**`SQL INSERT`**](/DataBase/insert.sql) sql que tiene los datos de prueba para verificar el funcionamiento de la base de datos 
