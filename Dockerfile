# Usando a imagem OpenJDK
FROM eclipse-temurin:17-jdk-alpine

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia o jar compilado para dentro do container
COPY target/cdc-0.0.1-SNAPSHOT.jar cdc.jar

# Expõe a porta da aplicação
EXPOSE 8080

# Comando para rodar a aplicação
ENTRYPOINT ["java","-jar","/app/cdc.jar"]
