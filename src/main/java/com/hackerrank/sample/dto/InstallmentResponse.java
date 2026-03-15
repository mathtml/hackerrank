package com.hackerrank.sample.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class InstallmentResponse {

    private Integer max;
    private BigDecimal value;
    private BigDecimal totalWithInterest;

}