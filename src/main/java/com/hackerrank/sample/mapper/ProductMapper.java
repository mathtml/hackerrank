package com.hackerrank.sample.mapper;

import com.hackerrank.sample.dto.*;
import com.hackerrank.sample.model.Product;

import java.util.List;

public class ProductMapper {

    public static ProductResponse toResponse(Product product, PaymentResponse payments) {

        ProductResponse response = new ProductResponse();

        response.setId(product.getId());
        response.setName(product.getName());
        response.setSubtitle(product.getSubtitle());
        response.setDescription(product.getDescription());
        response.setPrice(product.getPrice());
        response.setCurrency(product.getCurrency());
        response.setConditionType(product.getConditionType());
        response.setAvailableQuantity(product.getAvailableQuantity());
        response.setSoldQuantity(product.getSoldQuantity());
        response.setStatus(product.getStatus());
        response.setCreatedAt(product.getCreatedAt());
        response.setUpdatedAt(product.getUpdatedAt());

        response.setPayments(payments);

        response.setImages(mapImages(product));
        response.setFeatures(mapFeatures(product));

        return response;
    }

    private static List<ProductImageResponse> mapImages(Product product) {

        if (product.getImages() == null) {
            return List.of();
        }

        return product.getImages()
                .stream()
                .map(image -> new ProductImageResponse(
                        image.getId(),
                        image.getImageUrl()
                ))
                .toList();
    }

    private static List<FeatureResponse> mapFeatures(Product product) {

        if (product.getFeatures() == null) {
            return List.of();
        }

        return product.getFeatures()
                .stream()
                .map(feature -> new FeatureResponse(
                        feature.getId(),
                        feature.getName(),
                        feature.getVl_value()
                ))
                .toList();
    }
}