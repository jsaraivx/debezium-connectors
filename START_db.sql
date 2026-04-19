-- Drop tables if they exist
DROP TABLE IF EXISTS user_actions;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create user_actions table
CREATE TABLE user_actions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    action_type VARCHAR(50) NOT NULL, -- 'Create post', 'Update post', 'Send message', 'Add new friend'
    target_id INTEGER, -- ID of the post, message, or other user involved
    content TEXT, -- Text of post or message
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

BEGIN TRANSACTION;
-- Insert initial data for testing
INSERT INTO users (username, first_name, last_name, email, bio) VALUES
('jdoe', 'John', 'Doe', 'john@example.com', 'Tech enthusiast and coffee lover.'),
('asmith', 'Alice', 'Smith', 'alice@example.com', 'Traveling the world one pixel at a time.');

INSERT INTO user_actions (user_id, action_type, content) VALUES
(1, 'Create post', 'Hello world! This is my first post on this new network.'),
(2, 'Add new friend', 'Target user ID: 1');
COMMIT;