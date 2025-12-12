# App Confeitaria - Sistema de Gestão

Sistema de gestão para confeitaria desenvolvido em Ruby on Rails com design moderno, minimalista e responsivo.

## Requisitos

- Ruby 3.2.0 ou superior
- Rails 7.1.0 ou superior
- PostgreSQL
- Node.js (para Tailwind CSS)

## Instalação

1. Certifique-se de ter Ruby 3.2.0+ e Node.js instalados

2. Instale as dependências:
```bash
bundle install
npm install
```

3. Compile os estilos do Tailwind CSS:
```bash
npm run build:css
```

4. Configure o banco de dados PostgreSQL e atualize o arquivo `config/database.yml` com suas credenciais, depois execute:
```bash
rails db:create
rails db:migrate
```

5. Inicie o servidor:
```bash
rails server
```

Acesse `http://localhost:3000` no navegador.

**Nota:** Durante o desenvolvimento, você pode manter o Tailwind CSS em modo watch executando em um terminal separado:
```bash
npm run build:css -- --watch
```

## Funcionalidades

### Vendas
- Visualização de vendas em formato de extrato
- Cadastro de novas vendas com formulário expansível
- Campos incluídos:
  - Produto (nome, quantidade, valor unitário)
  - Cliente (nome, telefone)
  - Informações de entrega (data, retirada/entrega, status)
  - Pagamento (método, status)
  - Informações adicionais (tipo de evento, observação)

## Design

O sistema utiliza um design limpo, minimalista e moderno, semelhante a aplicativos bancários, com:
- Interface responsiva (web e mobile)
- Cores suaves e profissionais
- Animações suaves
- Formulários intuitivos

