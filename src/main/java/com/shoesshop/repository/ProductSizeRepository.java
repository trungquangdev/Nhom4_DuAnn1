package com.shoesshop.repository;

import com.shoesshop.entity.ProductSize;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface ProductSizeRepository extends JpaRepository<ProductSize, Long> {
    // Đổi "Value" thành tên field lưu số size trong class Size.java của bạn (vd: SizeNumber, Name...)
    Optional<ProductSize> findByProduct_IdAndSize_Value(Long productId, Integer value);
}