CREATE TABLE IF NOT EXISTS user_favorites (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL,
  model_id INT NOT NULL,
  model_name VARCHAR(255) NOT NULL,
  brand_name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   UNIQUE (user_id, model_id) 
);
