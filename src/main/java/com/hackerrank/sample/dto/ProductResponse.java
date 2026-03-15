package com.hackerrank.sample.dto;


import com.hackerrank.sample.enums.ProductCondition;
import com.hackerrank.sample.enums.ProductStatus;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class ProductResponse {

    private UUID id;
    private String name;
    private String subtitle;
    private String description;

    private BigDecimal price;
    private String currency;

    private ProductCondition conditionType;

    private Integer availableQuantity;
    private Integer soldQuantity;

    private ProductStatus status;

    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    private List<ProductImageResponse> images;
    private List<FeatureResponse> features;

    private PaymentResponse payments;

}