# 🖥️ Modelo API

Projeto modelo para desenvolvimento de APIs REST com Spring Boot.

## 🛠️ Tecnologias Utilizadas

Este projeto utiliza as seguintes tecnologias e frameworks:

* **Spring Boot**: Framework para facilitar o desenvolvimento de aplicações Spring.
* **Java 21**: Linguagem de programação.
* **Maven**: Ferramenta de automação de build.
* **Spring Data JPA**: Para persistência de dados com Hibernate.
* **Spring Web**: Para construir APIs RESTful.
* **Spring Boot Actuator**: Para monitoramento e gerenciamento da aplicação.
* **Spring Validation**: Para validação de dados de entrada.
* **Flyway**: Para versionamento e migrações de banco de dados.
* **PostgreSQL**: Banco de dados relacional.
* **H2 Database**: Banco de dados em memória para desenvolvimento e testes.
* **Lombok**: Para reduzir o boilerplate code (código repetitivo).
* **ModelMapper**: Para mapeamento de objetos DTOs para entidades e vice-versa.
* **Springdoc OpenAPI UI**: Para geração e visualização da documentação da API (Swagger UI).
* **Spring Boot DevTools**: Para agilizar o desenvolvimento com reinícios rápidos.

---

## 🚀 Como executar

### ✅ Pré-requisitos

* Java 21 instalado.
* Maven 3.8+ instalado.
* Banco de dados PostgreSQL (ou H2 para testes).
* Configurar o arquivo `application.properties` ou `application.yml` com as credenciais corretas do banco de dados.

---

### ✅ Executando com IntelliJ

Para executar no IntelliJ, configurar o build para ler o arquivo `.env` e garantir que o banco de dados esteja acessível.

Obs.: Na configuração padrão o projeto irá conectar no banco de dados em execução no docker, definido em `docker-compose.yml`,
caso necessário ajuste os dados de conexão com o banco no arquivo `.env`.

---

### ✅ Executando com Docker

**Suba os containers**:
   ```bash
   docker-compose up -d
   ```

**Para parar os containers**:
   ```bash
   docker-compose down
   ```

**Reconstruir e subir os containers** (útil após alterações no código):
  ```bash
  docker-compose up -d --build
  ```

**Para limpar completamente o ambiente** (incluindo volumes):
   ```bash
   docker-compose down -v
   ```

**Visualizar containers em execução**:
  ```bash
  docker-compose ps
  ```

**Acessar o banco de dados**:
  ```bash
  docker exec -it pinpei_db psql -U db_user -d db_test
  ```

**Verificar espaço do cache**
  ```bash
  docker buildx du
  ```

**Logs de build, confirmar se o cache foi usado**
  ```bash
  --progress=plain
  ```

**Limpar cache**
  ```bash
  docker builder prune
  ```

---

### ✅ Comandos Maven

Baixa as dependências e compila as classes:

```bash
mvn compile
```

Compila e executa testes automatizados:

```bash
mvn test
```

Gerando o JAR no diretório `target`:

```bash
mvn clean package
```

Exclui o diretório `target`:

```bash
mvn clean
```

---

## ⚙️ Configuração do Banco de Dados

Por padrão, o projeto suporta:

* **PostgreSQL** → para produção e desenvolvimento.
* **H2 Database** → para testes ou execução local rápida.

Configuração no arquivo:
`src/main/resources/application.properties` ou `application.yml`

**Exemplo:**

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/seu_banco
spring.datasource.username=seu_usuario
spring.datasource.password=sua_senha
```

---

## 📄 Documentação da API

Execução na IDE:

```
http://localhost:8080/swagger-ui.html
```

Execução com Docker:

```
http://localhost:8082/swagger-ui.html
```

---

## 🩺 Monitoramento

Execução na IDE:

```
http://localhost:8080/actuator
```

Execução com Docker:

```
http://localhost:8082/actuator
```

Exemplo de endpoints: `/health`, `/metrics`, etc.

---

## 🛠️ Principais comandos

| Ação                           | Comando                                              |
| ------------------------------ | ---------------------------------------------------- |
| Executar a aplicação           | `mvn spring-boot:run`                                |
| Executar testes                | `mvn test`                                           |
| Gerar pacote `.jar`            | `mvn clean package`                                  |
| Executar com perfil específico | `mvn spring-boot:run -Dspring-boot.run.profiles=dev` |

---

## 🧪 Testes

O projeto possui dependências para testes unitários e de integração:

* **Spring Boot Starter Test**
* **H2 Database** (para testes em memória)

Execute os testes com:

```bash
mvn test
```

---

## 🗺️ Estrutura do Projeto

```
src
 └── main
      ├── java
      │    └── br.com.pinheiroapps.modeloapi
      └── resources
           ├── application.properties
           └── db/migration (migrations Flyway)
```

---
