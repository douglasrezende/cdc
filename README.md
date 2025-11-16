# CDC Spring Boot Demo

Este projeto demonstra **CDC (Change Data Capture)** usando **Debezium** com **MySQL**, **Kafka** e consumo em tempo real em uma aplicação **Spring Boot**.

---

## 🗂 Estrutura do Projeto

- `docker-compose.yml` → Define MySQL, Zookeeper, Kafka e Kafka Connect  
- `src/main/java/...` → Código Spring Boot com listener Kafka  
- `Dockerfile` → Para build do container da aplicação Spring Boot  
- `README.md` → Este documento

---

## 🔗 Fluxo CDC

MySQL (testdb.funcionarios)
│
▼
Debezium (Kafka Connect)
│
▼
Kafka Topic: dbserver1.testdb.funcionarios
│
▼
Spring Boot Listener (FuncionarioListener)
│
▼
Console / Aplicação


- Qualquer **INSERT, UPDATE ou DELETE** no MySQL será capturado e enviado ao Kafka, que por sua vez é consumido pelo Spring Boot.

---

## 📝 Pré-requisitos

- Docker e Docker Compose
- Git
- Java 17+
- Maven

---

## 🚀 Rodando o ambiente Docker

1. Navegue até a pasta do projeto:

```bash
cd /caminho/do/projeto

Suba todos os containers:
docker-compose up -d

Verifique se estão ativos:
docker ps


Deve aparecer:

mysql (3306)

zookeeper (22181)

kafka (29092)

connect (18083)

Criando a tabela funcionarios

Entre no container MySQL:

docker exec -it mysql mysql -uapp -p
# senha: app


Crie o banco e a tabela (caso não existam):

CREATE DATABASE IF NOT EXISTS testdb;
USE testdb;

CREATE TABLE IF NOT EXISTS funcionarios (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(50)
);


Configuração do conector Debezium

Registrar conector no Kafka Connect:

curl -X POST http://localhost:18083/connectors \
-H "Content-Type: application/json" \
-d '{
  "name": "mysql-connector",
  "config": {
    "connector.class": "io.debezium.connector.mysql.MySqlConnector",
    "database.hostname": "mysql",
    "database.port": "3306",
    "database.user": "app",
    "database.password": "app",
    "database.server.id": "184054",
    "database.include.list": "testdb",
    "table.include.list": "testdb.funcionarios",
    "topic.prefix": "dbserver1",
    "schema.history.internal.kafka.bootstrap.servers": "kafka:9092",
    "schema.history.internal.kafka.topic": "schema-changes.testdb",
    "include.schema.changes": "false"
  }
}'


curl http://localhost:18083/connectors/mysql-connector/status


estando a captura de dados

Inserir um registro de teste

USE testdb;
INSERT INTO funcionarios (id, nome, cargo) VALUES (1, 'Douglas', 'Desenvolvedor');

Verifique o console do Spring Boot:

@Component
public class FuncionarioListener {
    @KafkaListener(topics = "dbserver1.testdb.funcionarios", groupId = "cdc-group")
    public void listen(String message) {
        System.out.println("Mensagem recebida do CDC: " + message);
    }
}

A mensagem inserida aparecerá no console.

Build e execução do Spring Boot

Build do JAR:

mvn clean package

Rodar localmente:
java -jar target/cdc-0.0.1-SNAPSHOT.jar


Ou via Docker (com Dockerfile):

docker build -t cdc-app .
docker run --network host cdc-app


A aplicação precisa acessar Kafka na mesma rede/host definido no Docker Compose.


Limpeza

Parar e remover containers:

docker-compose down


docker-compose down


Remover volumes (opcional):

docker-compose down -v


Referências

Debezium


