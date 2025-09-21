require 'httparty'
require 'dotenv/load'
require 'json'

BASE_URL = ENV['FIPE_API_BASE']

MARCAS_BR = [
  "Fiat", "Volkswagen", "Chevrolet", "Ford"
]

def listar_modelos_fipe
  marcas = JSON.parse(HTTParty.get("#{BASE_URL}/cars/brands").body)

  marcas.each do |marca|
    next unless MARCAS_BR.include?(marca["name"])
    puts "Marca: #{marca['name']} (ID: #{marca['code']})"

    modelos = JSON.parse(HTTParty.get("#{BASE_URL}/cars/brands/#{marca['code']}/models").body)

    modelos.each do |modelo|
      puts " - Modelo: #{modelo['name']} (ID: #{modelo['code']})"
    end
  end
end

listar_modelos_fipe
