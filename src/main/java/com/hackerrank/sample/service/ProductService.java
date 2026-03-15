package com.hackerrank.sample.service;

import com.hackerrank.sample.dto.ProductListResponse;
import com.hackerrank.sample.dto.ProductResponse;

import java.util.List;
import java.util.UUID;

public interface ProductService {

    ProductResponse getProductById(UUID id);

    List<ProductListResponse> listProducts();
}