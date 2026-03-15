# 📦 Mercado Livre Product API

API REST desenvolvida em **Java + Spring Boot** que simula parte do funcionamento de um marketplace semelhante ao **Mercado Livre**, permitindo consultar produtos com suas informações completas, incluindo vendedor, categoria, imagens, características e opções de pagamento.

---

# 🚀 Tecnologias Utilizadas

- Java 21
- Spring Boot
- Spring Web
- Spring Data JPA
- Hibernate
- H2 Database
- Lombok
- Maven

---

# 🏗️ Arquitetura

O projeto segue uma arquitetura em camadas para manter a organização e separação de responsabilidades.

```
Controller → Service → Repository → Database
```

Estrutura principal do projeto:

```
src/main/java/com/hackerrank/sample

controller
service
repository
model
dto
mapper
exception
```

---

# 📊 Entidades Principais

## Product

Representa um produto disponível no marketplace.

Campos principais:

- id
- name
- subtitle
- description
- price
- currency
- conditionType
- availableQuantity
- soldQuantity
- status
- createdAt
- updatedAt

Relacionamentos:

- Category
- Seller
- Images
- Features

---

## Category

Representa a categoria do produto.

```
id
name
```

---

## Seller

Representa o vendedor do produto.

```
id
name
email
reputationScore
```

---

## ProductImage

Representa as imagens do produto.

```
id
url
```

---

## Feature

Representa as características do produto.

```
id
name
value
```

Exemplo:

- Storage: 128GB
- Color: Black

---

# 💰 Sistema de Pagamento

A API possui um **PaymentService** responsável por calcular automaticamente as formas de pagamento disponíveis para um produto.

Atualmente a API suporta:

- Pagamento via **PIX com desconto**
- **Parcelamento em até 12x**
- **Juros aplicados após a terceira parcela**

---

# 🪙 Pagamento via PIX

Pagamentos realizados via **PIX** recebem **10% de desconto** sobre o valor total do produto.

### Exemplo

Produto:

```
5200
```

Valor no PIX:

```
4680
```

Cálculo:

```
pixPrice = price * 0.90
```

---

# 💳 Parcelamento

A API permite parcelamento em até **12 vezes**.

Regras de parcelamento:

- **1x até 3x → sem juros**
- **4x até 12x → com juros**

A taxa aplicada no sistema é de:

```
2% ao mês
```

Representada no código como:

```
INTEREST_RATE = 0.02
```

---

# 📈 Cálculo dos Juros

Para parcelas acima de **3 vezes**, é aplicado um cálculo de juros simples proporcional ao número de parcelas.

Fórmula utilizada:

```
total = price * (1 + (taxa_juros * numero_de_parcelas))
```

Depois o valor é dividido pela quantidade de parcelas:

```
installment_value = total / parcelas
```

---

# 🧮 Exemplo de Cálculo

Produto com valor de:

```
5200
```

### 3x sem juros

```
5200 / 3 = 1733.33
```

Total pago:

```
5200
```

---

### 4x com juros

```
total = 5200 * (1 + (0.02 * 4))
total = 5200 * 1.08
total = 5616
```

Parcela:

```
5616 / 4 = 1404
```

---

### 10x com juros

```
total = 5200 * (1 + (0.02 * 10))
total = 5200 * 1.20
total = 6240
```

Parcela:

```
6240 / 10 = 624
```

---

# 📡 Endpoint Disponível

## Buscar produto por ID

```
GET /products/{id}
```

Exemplo:

```
GET http://localhost:8080/products/33333333-3333-3333-3333-333333333333
```

---

# 📦 Exemplo de Resposta

```json
{
  "id": "33333333-3333-3333-3333-333333333333",
  "name": "iPhone 15",
  "subtitle": "128GB Black",
  "description": "Apple smartphone",
  "price": 5200.00,
  "currency": "BRL",
  "conditionType": "NEW",
  "availableQuantity": 10,
  "soldQuantity": 2,
  "status": "ACTIVE",
  "category": {
    "id": "11111111-1111-1111-1111-111111111111",
    "name": "Electronics"
  },
  "seller": {
    "id": "22222222-2222-2222-2222-222222222222",
    "name": "Tech Store",
    "email": "tech@store.com",
    "reputationScore": 4.8
  },
  "images": [
    {
      "url": "https://example.com/image1.jpg"
    }
  ],
  "features": [
    {
      "name": "Storage",
      "value": "128GB"
    }
  ],
  "payments": {
    "pix_price": 4680.00,
    "best_installment": {
      "installments": 3,
      "value": 1733.33
    },
    "installments": [
      {
        "installments": 1,
        "value": 5200.00,
        "total": 5200.00
      }
    ]
  }
}
```

---

# 🗄️ Banco de Dados

A aplicação utiliza **H2 Database em memória** para facilitar testes e desenvolvimento.

Configuração no `application.yml`:

```yaml
spring:
  datasource:
    url: jdbc:h2:mem:testdb
    driverClassName: org.h2.Driver
    username: teste
    password: teste

  jpa:
    hibernate:
      ddl-auto: update

  h2:
    console:
      enabled: true
      path: /h2-console
```

Console do banco:

```
http://localhost:8080/h2-console
```

---

# ▶️ Como Executar o Projeto

### 1️⃣ Clonar o repositório

### 2️⃣ Entrar na pasta principal

### 3️⃣ Rodar a aplicação

```
mvn spring-boot:run
```

ou

```
./mvnw spring-boot:run
```

---

# 🧪 Testar a API

A API pode ser testada utilizando:

- Postman
- Insomnia
- curl

Exemplo:

```
GET http://localhost:8080/products/{id}
```

---

# 📌 Melhorias Futuras

- Criar produto
- Atualizar produto
- Deletar produto
- Paginação de produtos
- Busca por categoria
- Integração com APIs externas
- Testes unitários
- Documentação com Swagger/OpenAPI

---

# 👨‍💻 Autor

Matheus Gonçalves  
Backend Developer