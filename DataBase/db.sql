
-- Esta entidad almacena los datos de la persona 
CREATE TABLE person (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(200),
    birthdate DATE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL 
);

-- Esta entidad almancena el usuario de la persona
CREATE TABLE "user"(
    id SERIAL PRIMARY KEY,
    username VARCHAR(200) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    person_id INT UNIQUE NOT NULL ,

    CONSTRAINT person_id_fk FOREIGN KEY (person_id) REFERENCES person(id)

);

-- Esta entidad almacena los verbos irregulares
CREATE TABLE verb (
    id SERIAL PRIMARY KEY,
    translation VARCHAR(150) NOT NULL,
    infinitive VARCHAR(150) NOT NULL,
    past_simple VARCHAR(150) NOT NULL,
    particicle VARCHAR(150) NOT NULL
);

-- Esta entidad almacena el los datos del test
CREATE TABLE test (
    id SERIAL PRIMARY KEY,
    type VARCHAR(150) NOT NULL,
    score DOUBLE PRECISION NOT NULL,
    difficulty VARCHAR(100) NOT NULL,
    user_id INT NOT NULL,
    
    CONSTRAINT user_id_fk FOREIGN KEY (user_id) REFERENCES "user"(id)

);

-- Esta entidad almacena el test
CREATE TABLE generate (
    id SERIAL PRIMARY KEY,
    verb_id INT NOT NULL,
    test_id INT NOT NULL,

    CONSTRAINT verb_id_fk FOREIGN KEY (verb_id) REFERENCES verb(id),
    CONSTRAINT test_id_fk FOREIGN KEY (test_id) REFERENCES test(id)
);

-- Esta entidad almacena el historial de test
CREATE TABLE history (
    id SERIAL PRIMARY KEY,
    date DATE NOT NULL,
    test_id INT UNIQUE NOT NULL,

    CONSTRAINT test_id_fk FOREIGN KEY (test_id) REFERENCES test(id)
);