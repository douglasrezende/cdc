package com.example.cdc;


import org.springframework.context.annotation.Profile;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Profile("!test")
@Component
public class FuncionarioListener {
    @KafkaListener(topics = "dbserver1.testdb.funcionarios", groupId = "cdc-group")
    public void listen(String message) {
        System.out.println("Mensagem recebida do CDC: " + message);
    }
}
