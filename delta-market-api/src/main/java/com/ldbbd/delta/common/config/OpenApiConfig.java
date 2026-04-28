package com.ldbbd.delta.common.config;

import io.swagger.v3.oas.models.ExternalDocumentation;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI deltaOpenApi() {
        return new OpenAPI()
            .info(new Info()
                .title("三角洲行情助手 API")
                .description("仅用于行情分析、价格提醒、趋势参考")
                .version("v1.0.0")
                .contact(new Contact().name("Delta Team")))
            .externalDocs(new ExternalDocumentation().description("README").url("https://example.com"));
    }
}
