package com.hackerrank.sample.repository;

import com.hackerrank.sample.model.Seller;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.UUID;

public interface SellerRepository extends JpaRepository<Seller, UUID> {
}
