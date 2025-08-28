package com.cmm.ecommerce.catalog;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;

import java.util.UUID;

public interface ProductRepository extends JpaRepository<Product, UUID> {

    @Query("""
    SELECT p FROM Product p
    WHERE (:category IS NULL OR p.category = :category)
      AND (:minPrice IS NULL OR p.priceCents >= :minPrice)
      AND (:maxPrice IS NULL OR p.priceCents <= :maxPrice)
      AND (:q IS NULL OR LOWER(p.name) LIKE LOWER(CONCAT('%', :q, '%')))
  """)
    Page<Product> search(
            @Param("category") Category category,
            @Param("minPrice") Long minPrice,
            @Param("maxPrice") Long maxPrice,
            @Param("q") String q,
            Pageable pageable
    );
}
