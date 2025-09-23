require_relative "../db/connection"

class UserFavoritesRepository
  def self.create(user_id, model_id, model_name, brand_name)
    sql = <<~SQL
      INSERT INTO user_favorites (user_id, model_id, model_name, brand_name)
      VALUES ($1, $2, $3, $4)
      ON CONFLICT (user_id, model_id) DO NOTHING
    SQL

    Database.connection.exec_params(sql, [user_id, model_id, model_name, brand_name])
  end

  def self.delete(id)
    sql = "DELETE FROM user_favorites WHERE id = $1"
    Database.connection.exec_params(sql, [id])
  end
  
  def self.delete_by_user_and_model(user_id, model_id)
    sql = "DELETE FROM user_favorites WHERE user_id = $1 AND model_id = $2"
    Database.connection.exec_params(sql, [user_id, model_id])
  end

  def self.all_for_user(user_id)
    sql = "SELECT * FROM user_favorites WHERE user_id = $1 ORDER BY created_at DESC"
    Database.connection.exec_params(sql, [user_id]).to_a
  end
end
