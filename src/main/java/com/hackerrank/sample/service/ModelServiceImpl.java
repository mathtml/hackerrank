package com.hackerrank.sample.service;

import com.hackerrank.sample.model.Model;
import com.hackerrank.sample.repository.ModelRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ModelServiceImpl implements ModelService {

    @Autowired
    private ModelRepository repository;

    @Override
    public void create(Model model) {
        repository.save(model);
    }

    @Override
    public void erase() {
        repository.deleteAll();
    }
}