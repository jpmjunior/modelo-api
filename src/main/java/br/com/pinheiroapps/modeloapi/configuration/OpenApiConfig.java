package br.com.pinheiroapps.modeloapi.configuration;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.info.Info;
import org.springdoc.core.models.GroupedOpenApi;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
@OpenAPIDefinition(
        info = @Info(
                title = "${info.build.name}",
                description = "${info.build.description}",
                version = "${info.build.version}"))
public class OpenApiConfig {

    @Bean
    public GroupedOpenApi publicApi() {
        return GroupedOpenApi
                .builder()
                .group("public") // Nome do grupo de APIs
                .pathsToMatch("/**") // Incluir todos os caminhos
                .build();
    }

}
