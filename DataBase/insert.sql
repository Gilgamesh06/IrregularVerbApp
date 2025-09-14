-- datos de la entidad persona  5 Personas
INSERT INTO person(first_name,last_name,email,birthdate) VALUES
                   ('Juan', 'Pérez', 'juan.perez@example.com', '1990-05-15'),
                   ('María', 'Gómez', 'maria.gomez@example.com', '1985-11-22'),
                   ('Carlos', 'Rodríguez', 'carlos.rodriguez@example.com', '1992-03-30'),
                   ('Ana', 'Martínez', 'ana.martinez@example.com', '1988-07-08'),
                   ('Luis', 'Fernández', 'luis.fernandez@example.com', '1995-12-01');



-- datos de la entidad usuario 5 usuario relacion uno a uno con persona
INSERT INTO "user"(username, password, role,person_id) VALUES
                   ('Juan', 'Contraseña123','user',1),
                   ('María', 'MiClaveSegura!','user',2),
                   ('Carlos', 'Passw0rd!','user',3),
                   ('Ana', '1234Abcd!','admin',4),
                   ('Luis', 'Seguridad202','admin',5);


-- datos de la entidad verb 20 verbos irregulares
INSERT INTO verb (translation, infinitive, past_simple, particicle) VALUES
('ser', 'be', 'was/were', 'been'),
('tener', 'have', 'had', 'had'),
('hacer', 'do', 'did', 'done'),
('ir', 'go', 'went', 'gone'),
('decir', 'say', 'said', 'said'),
('ver', 'see', 'saw', 'seen'),
('comer', 'eat', 'ate', 'eaten'),
('dar', 'give', 'gave', 'given'),
('tomar', 'take', 'took', 'taken'),
('encontrar', 'find', 'found', 'found'),
('pensar', 'think', 'thought', 'thought'),
('hablar', 'speak', 'spoke', 'spoken'),
('conocer', 'know', 'knew', 'known'),
('escribir', 'write', 'wrote', 'written'),
('leer', 'read', 'read', 'read'),
('perder', 'lose', 'lost', 'lost'),
('pagar', 'pay', 'paid', 'paid'),
('sentir', 'feel', 'felt', 'felt'),
('mantener', 'keep', 'kept', 'kept'),
('dejar', 'let', 'let', 'let'),
('traer', 'bring', 'brought', 'brought');

-- datos de la entidad info 
INSERT INTO test (type, score, difficulty,user_id) VALUES
('infinite', 85.5, 'Media',2),
('past simple', 92.0, 'Alta',2),
('random', 78.0, 'Baja',3);

-- datos de la entidad test
INSERT INTO generate (verb_id, test_id) VALUES
(1 , 1),
(18, 1), 
(5 , 1), 
(4 , 1), 
(8 , 1), 
(3 , 1),  
(2 , 1), 
(10, 1), 
(12, 2), 
(14, 2), 
(1 , 3),
(2 , 3),
(6 , 3),
(9 , 3),
(11, 3);

INSERT INTO history (date, test_id) VALUES
('2025-09-01', 1),  -- Historial con fecha 1 de septiembre de 2025 y info_id 1
('2025-09-10', 2);  -- Historial con fecha 10 de septiembre de 2025 y info_id 2
