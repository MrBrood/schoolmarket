package com.schoolmarket.xyzshow;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;


@MapperScan(basePackages = "com.schoolmarket.xyzshow.mapper")
@SpringBootApplication
public class XyzShowApplication {

	public static void main(String[] args) {
		SpringApplication.run(XyzShowApplication.class, args);
	}

}
