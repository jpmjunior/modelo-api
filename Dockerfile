# Etapa 1: Construir o projeto usando a imagem do Maven
FROM maven:3.9.9-eclipse-temurin-21-alpine AS build

# Define o diretório de trabalho
WORKDIR /app

# Copia os arquivos do projeto para o contêiner
COPY ./pom.xml ./
COPY ./src ./src

# Executa o comando para compilar o projeto
RUN --mount=type=cache,target=/root/.m2 mvn -B clean package -DskipTests


# Etapa 2: Usar uma imagem menor do JRE para rodar a aplicação
FROM eclipse-temurin:21-jre-alpine AS deploy

# Nome do projeto no pom.xml
ARG ARTIFACT_ID=modelo-api

# Define o diretório de trabalho
WORKDIR /app

# Copia o arquivo JAR gerado na fase anterior
COPY --from=build /app/target/${ARTIFACT_ID}-*.jar /app/app.jar

# Expõe a porta 8080
EXPOSE 8080

# Comando para iniciar a aplicação
ENTRYPOINT ["java", "-jar", "/app/app.jar"]