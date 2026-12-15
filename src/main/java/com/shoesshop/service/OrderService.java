package com.shoesshop.service;

import com.shoesshop.entity.*;
import com.shoesshop.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.math.BigDecimal;
import java.util.Map;

@Service
public class OrderService {
    private final OrderRepository orderRepository;
    private final OrderItemRepository itemRepository;
    private final ProductRepository productRepository;
    private final ProductSizeRepository productSizeRepository;

    public OrderService(OrderRepository orderRepository,
                        OrderItemRepository itemRepository,
                        ProductRepository productRepository,
                        ProductSizeRepository productSizeRepository) {
        this.orderRepository = orderRepository;
        this.itemRepository = itemRepository;
        this.productRepository = productRepository;
        this.productSizeRepository = productSizeRepository;
    }

    @Transactional
    public CustomerOrder create(Account account, String receiver, String phone, String address,
                                String note, Map<Long, Integer> cart, Map<Long, Integer> sizes) {
        if (cart == null || cart.isEmpty()) throw new IllegalArgumentException("Giỏ hàng đang trống");
        CustomerOrder order = new CustomerOrder();
        order.setAccount(account);
        order.setReceiverName(receiver);
        order.setPhone(phone);
        order.setAddress(address);
        order.setNote(note);
        BigDecimal total = BigDecimal.ZERO;
        order = orderRepository.save(order);

        for (Map.Entry<Long, Integer> entry : cart.entrySet()) {
            Product product = productRepository.findById(entry.getKey())
                    .orElseThrow(() -> new IllegalArgumentException("Sản phẩm không tồn tại"));

            int quantity = entry.getValue();
            int sizeValue = sizes.getOrDefault(product.getId(), 40);

            if (quantity < 1) {
                throw new IllegalArgumentException("Số lượng đặt không hợp lệ: " + product.getName());
            }

            // Lấy bản ghi tồn kho theo product và size
            // Tùy tên hàm trong ProductSizeRepository của bạn, ví dụ:
            // findByProductIdAndSize_SizeValue(...) hoặc query tương ứng
            ProductSize productSize = productSizeRepository
                    .findByProduct_IdAndSize_Value(product.getId(), sizeValue)
                    .orElseThrow(() -> new IllegalArgumentException(
                            "Không tìm thấy size " + sizeValue + " cho sản phẩm: " + product.getName()));

            int currentStock = productSize.getStock() != null ? productSize.getStock() : 0;
            if (currentStock < quantity) {
                throw new IllegalArgumentException("Số lượng tồn kho không đủ: " + product.getName());
            }

            OrderItem item = new OrderItem();
            item.setOrder(order);
            item.setProduct(product);
            item.setProductName(product.getName());
            item.setSize(sizeValue);
            item.setQuantity(quantity);
            item.setPrice(product.getPrice());
            itemRepository.save(item);

            total = total.add(product.getPrice().multiply(BigDecimal.valueOf(quantity)));

            // Trừ tồn kho trên ProductSize và lưu lại
            productSize.setStock(currentStock - quantity);
            productSizeRepository.save(productSize);
        }

        order.setTotal(total);
        return orderRepository.save(order);
    }
}
