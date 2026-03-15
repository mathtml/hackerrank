package com.hackerrank.sample.exception;

import com.hackerrank.sample.dto.ApiErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.NoHandlerFoundException;
import org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerMapping;

import java.util.List;
import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    private final RequestMappingHandlerMapping handlerMapping;

    public GlobalExceptionHandler(RequestMappingHandlerMapping handlerMapping) {
        this.handlerMapping = handlerMapping;
    }

    // erro quando produto não existe
    @ExceptionHandler(ProductNotFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ApiErrorResponse handleProductNotFound(ProductNotFoundException ex) {

        return new ApiErrorResponse(
                "product_not_found",
                ex.getMessage(),
                HttpStatus.NOT_FOUND.value()
        );
    }

    // erro quando UUID é inválido (ex: /products/abc)
    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    public Map<String, Object> handleInvalidUUID(MethodArgumentTypeMismatchException ex) {

        return Map.of(
                "error", "invalid_id_format",
                "message", "O valor '" + ex.getValue() + "' não é um UUID válido.",
                "status", 400
        );
    }

    // erro quando rota não existe
    @ExceptionHandler(NoHandlerFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public Map<String, Object> handleRouteNotFound(NoHandlerFoundException ex) {

        List<String> routes = handlerMapping.getHandlerMethods()
                .entrySet()
                .stream()
                .flatMap(entry ->
                        entry.getKey().getMethodsCondition().getMethods().stream()
                                .map(method -> {
                                    assert entry.getKey().getPathPatternsCondition() != null;
                                    return method + " " +
                                            entry.getKey().getPathPatternsCondition()
                                                    .getPatternValues()
                                                    .iterator()
                                                    .next();
                                })
                )
                .toList();

        return Map.of(
                "error", "route_not_found",
                "message", "A rota " + ex.getRequestURL() + " não existe",
                "status", 404,
                "available_routes", routes
        );
    }
}