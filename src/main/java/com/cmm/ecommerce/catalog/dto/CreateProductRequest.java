package com.cmm.ecommerce.catalog.dto;

import com.cmm.ecommerce.catalog.Category;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

public record CreateProductRequest(
        @NotBlank String name,
        String description,
        @PositiveOrZero long priceCents,
        @PositiveOrZero int stock,
        @NotNull Category category
) {}
