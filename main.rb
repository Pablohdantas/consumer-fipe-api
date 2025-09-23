require_relative "managers/car_manager"

USER_ID = 1
car_manager = CarManager.new(USER_ID)

loop do
  puts "\n=== MENU FIPE ==="
  puts "1. Listar modelos disponíveis"
  puts "2. Adicionar carro aos favoritos"
  puts "3. Ver favoritos"
  puts "4. Remover carro dos favoritos"
  puts "0. Sair"
  print "Escolha: "
  opcao = gets.chomp.to_i

  case opcao
  when 1
    modelos = car_manager.listar_modelos
    modelos.each_with_index do |m, i|
      puts "#{i + 1}. #{m["brand_name"]} - #{m["model_name"]} (ID: #{m["model_id"]})"
    end

  when 2
    modelos = car_manager.listar_modelos
    modelos.each_with_index do |m, i|
      puts "#{i + 1}. #{m["brand_name"]} - #{m["model_name"]}"
    end
    print "Escolha o número do modelo para adicionar: "
    escolha = gets.chomp.to_i
    if escolha.between?(1, modelos.size)
      car_manager.adicionar_carro(modelos[escolha - 1])
      puts "Carro adicionado aos favoritos!"
    else
      puts "Opção inválida!"
    end

  when 3
    favoritos = car_manager.listar_favoritos
    if favoritos.empty?
      puts "Nenhum favorito encontrado!"
    else
      favoritos.each_with_index do |f, i|
        puts "#{i + 1}. #{f["brand_name"]} - #{f["model_name"]}"
      end
    end

  when 4
    favoritos = car_manager.listar_favoritos
    if favoritos.empty?
      puts "Nenhum favorito para remover!"
    else
      favoritos.each_with_index do |f, i|
        puts "#{i + 1}. #{f["brand_name"]} - #{f["model_name"]}"
      end
      print "Digite o número do carro que deseja remover: "
      escolha = gets.chomp.to_i
      if escolha.between?(1, favoritos.size)
        modelo = favoritos[escolha - 1]
        car_manager.remover_carro(modelo["model_id"])
        puts "Carro removido dos favoritos!"
      else
        puts "Opção inválida!"
      end
    end

  when 0
    puts "Saindo..."
    break

  else
    puts "Opção inválida!"
  end
end
