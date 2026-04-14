USE wordpress;

INSERT INTO wp_users (user_login, user_pass, user_nicename, user_email, user_registered, user_status, display_name)
VALUES
('usuario1',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario1', 'usuario1@example.com', NOW(), 0, 'usuario1'),
('usuario2',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario2', 'usuario2@example.com', NOW(), 0, 'usuario2'),
('usuario3',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario3', 'usuario3@example.com', NOW(), 0, 'usuario3'),
('usuario4',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario4', 'usuario4@example.com', NOW(), 0, 'usuario4'),
('usuario5',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario5', 'usuario5@example.com', NOW(), 0, 'usuario5'),
('usuario6',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario6', 'usuario6@example.com', NOW(), 0, 'usuario6'),
('usuario7',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario7', 'usuario7@example.com', NOW(), 0, 'usuario7'),
('usuario8',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario8', 'usuario8@example.com', NOW(), 0, 'usuario8'),
('usuario9',  '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario9', 'usuario9@example.com', NOW(), 0, 'usuario9'),
('usuario10', '$P$BK6i1yRr97FQAkDW3vH70uUys4qDgZ.', 'usuario10', 'usuario10@example.com', NOW(), 0, 'usuario10');

-- Rol: Suscriptor
INSERT INTO wp_usermeta (user_id, meta_key, meta_value)
SELECT ID, 'wp_capabilities', 'a:1:{s:10:"subscriber";b:1;}' FROM wp_users WHERE user_login LIKE 'usuario%';

INSERT INTO wp_usermeta (user_id, meta_key, meta_value)
SELECT ID, 'wp_user_level', '0' FROM wp_users WHERE user_login LIKE 'usuario%';
