package com.hackerrank.sample.service;

import com.hackerrank.sample.dto.PaymentResponse;
import com.hackerrank.sample.dto.ProductListResponse;
import com.hackerrank.sample.dto.ProductResponse;
import com.hackerrank.sample.exception.ProductNotFoundException;
import com.hackerrank.sample.mapper.ProductMapper;
import com.hackerrank.sample.model.Product;
import com.hackerrank.sample.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
public class ProductServiceImpl implements ProductService {

    private final ProductRepository repository;
    private final PaymentService paymentService;

    public ProductServiceImpl(ProductRepository repository,
                              PaymentService paymentService) {
        this.repository = repository;
        this.paymentService = paymentService;
    }

    @Override
    public ProductResponse getProductById(UUID id) {

        Product product = repository.findById(id)
                .orElseThrow(ProductNotFoundException::new);

        PaymentResponse payments =
                paymentService.calculatePayments(product.getPrice());

        return ProductMapper.toResponse(product, payments);
    }

    @Override
    public List<ProductListResponse> listProducts() {

        return repository.findAll()
                .stream()
                .map(product -> new ProductListResponse(
                        product.getId(),
                        product.getName()
                ))
                .toList();
    }
}
