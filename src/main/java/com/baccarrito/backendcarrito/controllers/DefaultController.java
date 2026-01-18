package com.baccarrito.backendcarrito.controllers;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;


@RestController
@CrossOrigin
public class DefaultController {
    @GetMapping("/mensaje")
    public String mensaje() {
        System.out.println("Llamado al backend");
        return "{\"mensaje\": \"Integracion OK al backend\"}";
    }
    
}
