package com.hackerrank.sample.service;

import com.hackerrank.sample.dto.PaymentResponse;

import java.math.BigDecimal;

public interface PaymentService {

    PaymentResponse calculatePayments(BigDecimal price);

}