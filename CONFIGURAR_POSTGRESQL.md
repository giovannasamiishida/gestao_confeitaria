# Configuração do PostgreSQL

O PostgreSQL precisa de um usuário configurado. Escolha uma das opções abaixo:

## Opção 1: Criar usuário com seu nome de usuário (Recomendado)

Execute no terminal:
```bash
sudo -u postgres createuser -s $USER
```

Depois disso, o arquivo `config/database.yml` funcionará sem precisar de senha.

## Opção 2: Usar usuário postgres com senha

1. Defina uma senha para o usuário postgres:
```bash
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'sua_senha';"
```

2. Edite o arquivo `config/database.yml` e descomente/configure:
```yaml
development:
  <<: *default
  database: app_confeitaria_development
  username: postgres
  password: sua_senha
```

## Opção 3: Criar um usuário específico para o projeto

```bash
sudo -u postgres createuser -P app_confeitaria
# Digite uma senha quando solicitado
```

Depois edite `config/database.yml`:
```yaml
development:
  <<: *default
  database: app_confeitaria_development
  username: app_confeitaria
  password: senha_que_você_definiu
```

## Após configurar, execute:

```bash
bundle exec rake db:create
bundle exec rake db:migrate
```


