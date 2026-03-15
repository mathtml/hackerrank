package com.hackerrank.sample.service;

import com.hackerrank.sample.model.Model;
import jakarta.validation.Valid;

public interface ModelService {

    void create(@Valid Model model);

    void erase();

}