package com.cmm.ecommerce.catalog.dto;

import com.cmm.ecommerce.catalog.Category;

import java.util.UUID;

public record ProductResponse(
        UUID id,
        String name,
        String description,
        long priceCents,
        int stock,
        Category category
) {}
