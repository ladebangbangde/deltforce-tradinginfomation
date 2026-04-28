package com.ldbbd.delta;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@EnableScheduling
@MapperScan("com.ldbbd.delta.**.mapper")
@SpringBootApplication
public class DeltaMarketApiApplication {

    public static void main(String[] args) {
        SpringApplication.run(DeltaMarketApiApplication.class, args);
    }
}
