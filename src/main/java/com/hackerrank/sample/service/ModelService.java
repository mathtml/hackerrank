package com.hackerrank.sample.service;

import com.hackerrank.sample.model.Model;
import jakarta.validation.Valid;

import java.util.List;

public interface ModelService {

    void create(Model model);

    List<Model> getAll();

    void erase();
}