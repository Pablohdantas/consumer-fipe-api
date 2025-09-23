require 'httparty'
require 'json'
require 'dotenv/load'

class FipeService
  BASE_URL  = ENV['FIPE_API_BASE']
  MARCAS_BR = %w[Fiat Volkswagen Chevrolet Ford]

  class << self
    def listar_modelos
      marcas_filtradas.flat_map do |marca|
        buscar_modelos(marca).map do |modelo|
          {
            "model_id"   => modelo["code"],
            "model_name" => modelo["name"],
            "brand_name" => marca["name"]
          }
        end
      end
    end

    private

    def buscar_marcas
      get_json("#{BASE_URL}/cars/brands")
    end

    def marcas_filtradas
      buscar_marcas.select { |m| MARCAS_BR.include?(m["name"]) }
    end

    def buscar_modelos(marca)
      get_json("#{BASE_URL}/cars/brands/#{marca['code']}/models")
    end

    def get_json(url)
      response = HTTParty.get(url)
      JSON.parse(response.body)
    rescue StandardError => e
      warn "Erro ao acessar #{url}: #{e.message}"
      []
    end
  end
end
