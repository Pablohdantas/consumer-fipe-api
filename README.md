# 🚗 API FIPE Cars - Ruby Project

Este projeto consome a [API FIPE v2](https://deividfortuna.github.io/fipe/v2/) 
para listar marcas e modelos de carros brasileiros e permite salvar favoritos em um banco de dados **PostgreSQL**.  
Foi desenvolvido em Ruby como atividade acadêmica.  

---

## 📌 Funcionalidades
- Consome a **API pública FIPE** para listar marcas e modelos.  
- Salva modelos favoritos de um usuário no banco.  
- Permite:  
  - Criar favoritos  
  - Listar favoritos  
  - Remover favoritos  

---

## 🛠 Tecnologias
- **Ruby** + **Bundler**  
- **HTTParty** (consumo de API)  
- **PostgreSQL**  
- **pg** (driver Postgres para Ruby)  
- **dotenv** (variáveis de ambiente)  

---

## ⚙️ Como rodar

Clonar repositório
``` 
git clone git@github.com:Pablohdantas/consumer-fipe-api.git
cd consumer-fipe-api

```
Instalar dependências
```
bundle install

```
Criar .env conforme o .env.example
```
DB_USER=your_user
DB_PASSWORD=your_password
DB_NAME=your_db
DB_HOST=localhost
DB_PORT=5432
FIPE_API_BASE=https://fipe.parallelum.com.br/api/v2
```
Criar tabela no banco de dados
```
psql -h localhost -U seu_usuario -d fipe_db -f db/schema.sql

```
Executar projeto
```
ruby main.rb

```
## 📖 Sobre

Este projeto foi desenvolvido como atividade avaliativa da disciplina **Programação Avançada**.  
