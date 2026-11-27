-- Create database
CREATE DATABASE social_media_db;

-- Create tables
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
  post_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
  comment_id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES posts(post_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE likes (
  like_id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES posts(post_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (username, email, full_name, created_at) VALUES
  ('kevin_m', 'kevin.m@gmail.com', 'Kevin Maina', '2026-11-02 09:15:00'),
  ('faith_w', 'faith.w@gmail.com', 'Faith Wanjiku', '2026-11-02 11:40:00'),
  ('brian_k', 'brian.k@gmail.com', 'Brian Kiprop', '2026-11-03 08:20:00'),
  ('mercy_a', 'mercy.a@gmail.com', 'Mercy Akinyi', '2026-11-04 15:10:00'),
  ('dennis_n', 'dennis.n@gmail.com', 'Dennis Njoroge', '2026-11-05 13:05:00');

INSERT INTO posts (user_id, content, created_at) VALUES
  (1, 'Finally set up PostgreSQL and pgAdmin on my laptop.', '2026-11-06 10:00:00'),
  (1, 'Anyone else finding joins a bit tricky at first?', '2026-11-07 14:25:00'),
  (2, 'Good morning everyone, hope your week is going well.', '2026-11-08 07:50:00'),
  (2, 'Took notes on primary keys and foreign keys today.', '2026-11-09 16:30:00'),
  (3, 'Working through the social media database tasks.', '2026-11-10 11:15:00'),
  (3, 'SQL feels way easier once you practice on real tables.', '2026-11-11 18:05:00'),
  (4, 'Testing out count and group by queries.', '2026-11-12 09:40:00'),
  (4, 'Almost ready to submit my sql file.', '2026-11-13 17:20:00');

INSERT INTO comments (post_id, user_id, comment_text, created_at) VALUES
  (1, 2, 'Nice! Took me a minute to connect too.', '2026-11-06 10:20:00'),
  (1, 3, 'Glad you got it running.', '2026-11-06 11:00:00'),
  (2, 4, 'Left joins got me at first as well.', '2026-11-07 15:00:00'),
  (3, 1, 'Morning Faith, going good so far.', '2026-11-08 08:10:00'),
  (3, 5, 'Morning! Having a calm day.', '2026-11-08 08:35:00'),
  (4, 1, 'Foreign keys really help keep things clean.', '2026-11-09 17:00:00'),
  (5, 2, 'Which task are you on right now?', '2026-11-10 12:00:00'),
  (6, 4, 'Same here, practicing helps a lot.', '2026-11-11 18:30:00'),
  (7, 3, 'Group by is super useful once you get used to it.', '2026-11-12 10:15:00'),
  (8, 2, 'All the best with the submission!', '2026-11-13 17:45:00');

INSERT INTO likes (post_id, user_id, created_at) VALUES
  (1, 2, '2026-11-06 10:22:00'),
  (1, 3, '2026-11-06 11:05:00'),
  (1, 4, '2026-11-06 12:10:00'),
  (2, 3, '2026-11-07 15:10:00'),
  (2, 5, '2026-11-07 16:00:00'),
  (3, 1, '2026-11-08 08:12:00'),
  (3, 4, '2026-11-08 09:00:00'),
  (5, 1, '2026-11-10 12:05:00'),
  (6, 2, '2026-11-11 18:35:00'),
  (8, 3, '2026-11-13 17:50:00');

-- Retrieve data
SELECT * FROM users;
SELECT * FROM posts;
SELECT * FROM comments;

-- Posts by a specific user
SELECT * FROM posts WHERE user_id = 1;

-- Users with usernames starting with 'a'
SELECT * FROM users WHERE username ILIKE 'a%';

-- Posts created after a specific date
SELECT * FROM posts WHERE created_at > '2026-11-09 00:00:00';

-- Posts ordered newest first
SELECT * FROM posts ORDER BY created_at DESC;

-- Counts
SELECT COUNT(*) AS total_users FROM users;
SELECT COUNT(*) AS total_posts FROM posts;
SELECT COUNT(*) AS total_comments FROM comments;

-- Posts with author username
SELECT p.post_id, p.content, p.created_at, u.username
FROM posts p
JOIN users u ON p.user_id = u.user_id;

-- Comments with author username
SELECT c.comment_id, c.comment_text, c.created_at, u.username
FROM comments c
JOIN users u ON c.user_id = u.user_id;

-- Comments with the post they belong to
SELECT c.comment_id, c.comment_text, p.post_id, p.content
FROM comments c
JOIN posts p ON c.post_id = p.post_id;

-- All posts with comments (including posts without comments)
SELECT p.post_id, p.content, c.comment_id, c.comment_text
FROM posts p
LEFT JOIN comments c ON p.post_id = c.post_id;

-- Posts with like count
SELECT p.post_id, p.content, COUNT(l.like_id) AS total_likes
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content
ORDER BY p.post_id;

-- Users with their posts
SELECT u.username, p.post_id, p.content
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id;

-- Task 6: Update and delete
UPDATE users
SET full_name = 'Kevin Mwangi Maina'
WHERE user_id = 1;

UPDATE posts
SET content = 'Anyone else finding joins a bit tricky at first? UPDATE: getting clearer now.'
WHERE post_id = 2;

DELETE FROM comments
WHERE comment_id = 10;

-- Delete related likes and comments before deleting post 8
DELETE FROM likes WHERE post_id = 8;
DELETE FROM comments WHERE post_id = 8;
DELETE FROM posts WHERE post_id = 8;

--Alter table and add index
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
CREATE INDEX idx_posts_user_id ON posts(user_id);

-- Final challenge
-- 1. Total posts per user (including 0)
SELECT u.username, COUNT(p.post_id) AS post_count
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username
ORDER BY post_count DESC;

-- 2. Top 5 most liked posts
SELECT p.content, u.username, COUNT(l.like_id) AS like_count
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.username
ORDER BY like_count DESC
LIMIT 5;

-- 3. Users who haven't made any posts
SELECT u.user_id, u.username, u.full_name, u.email
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
WHERE p.post_id IS NULL;

-- 4. Posts that have comments, with username, post content, and comment text
SELECT u.username, p.content, c.comment_text
FROM posts p
JOIN users u ON p.user_id = u.user_id
JOIN comments c ON p.post_id = c.post_id
ORDER BY p.post_id, c.comment_id;
CREATE TABLE IF NOT EXISTS users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS posts (
  post_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS comments (
  comment_id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES posts(post_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS likes (
  like_id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES posts(post_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);