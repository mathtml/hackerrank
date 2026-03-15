package com.hackerrank.sample.controller;

import com.hackerrank.sample.dto.ProductListResponse;
import com.hackerrank.sample.dto.ProductResponse;
import com.hackerrank.sample.service.ProductService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/products")
public class ProductController {

    private final ProductService service;

    @GetMapping()
    public List<ProductListResponse> listProducts() {
        return service.listProducts();
    }

    public ProductController(ProductService service) {
        this.service = service;
    }
    @GetMapping("/{id}")
    public ProductResponse getProductById(@PathVariable UUID id) {
        return service.getProductById(id);
    }

}