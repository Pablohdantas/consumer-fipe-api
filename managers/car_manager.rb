require_relative "../repositories/user_favorites_repository"
require_relative "../services/fipe_service"

class CarManager
  def initialize(user_id)
    @user_id = user_id
  end

  # Lista modelos 
  def listar_modelos
    FipeService.listar_modelos
  end

  # Adiciona um carro 
  def adicionar_carro(modelo)
    UserFavoritesRepository.create(
      @user_id,
      modelo["model_id"],
      modelo["model_name"],
      modelo["brand_name"]
    )
  end

  # Remove carro favorito 
  def remover_carro(model_id)
    UserFavoritesRepository.delete_by_user_and_model(@user_id, model_id)
  end

  # Lista carros favoritos
  def listar_favoritos
    UserFavoritesRepository.all_for_user(@user_id)
  end
end
