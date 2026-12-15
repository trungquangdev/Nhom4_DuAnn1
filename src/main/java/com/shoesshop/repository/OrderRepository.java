package com.shoesshop.repository;

import com.shoesshop.entity.CustomerOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface OrderRepository extends JpaRepository<CustomerOrder, Long> {
    List<CustomerOrder> findByAccountIdOrderByCreatedAtDesc(Long accountId);
    List<CustomerOrder> findAllByOrderByCreatedAtDesc();
}
