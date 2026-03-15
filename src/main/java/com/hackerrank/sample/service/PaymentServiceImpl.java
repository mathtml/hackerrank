package com.hackerrank.sample.service;

import com.hackerrank.sample.dto.*;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;

@Service
public class PaymentServiceImpl implements PaymentService {

    private static final BigDecimal INTEREST_RATE = BigDecimal.valueOf(0.02);

    @Override
    public PaymentResponse calculatePayments(BigDecimal price) {

        BigDecimal pixPrice = price.multiply(BigDecimal.valueOf(0.90));

        List<InstallmentResponse> installments = new ArrayList<>();

        for (int i = 1; i <= 12; i++) {

            BigDecimal installmentValue;
            BigDecimal total;

            if (i <= 3) {

                total = price;

                installmentValue = total.divide(
                        BigDecimal.valueOf(i),
                        2,
                        RoundingMode.HALF_UP
                );

            } else {

                total = price.multiply(
                        BigDecimal.ONE.add(
                                INTEREST_RATE.multiply(BigDecimal.valueOf(i))
                        )
                );

                installmentValue = total.divide(
                        BigDecimal.valueOf(i),
                        2,
                        RoundingMode.HALF_UP
                );
            }

            installments.add(
                    new InstallmentResponse(i, installmentValue, total)
            );
        }

        BigDecimal bestValue = price.divide(
                BigDecimal.valueOf(3),
                2,
                RoundingMode.HALF_UP
        );

        BestInstallmentResponse bestInstallment =
                new BestInstallmentResponse(3, bestValue);

        return new PaymentResponse(pixPrice, installments, bestInstallment);
    }
}