
package com.shoesshop.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.util.ArrayList;
import java.util.List;
@Getter
@Setter
@Entity
@Table(name = "sizes")
public class Size {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "size", nullable = false, unique = true)
    private Integer size;

    @OneToMany(mappedBy = "size")
    private List<ProductSize> productSizes = new ArrayList<>();

//    public Long getId() {
//        return id;
//    }
//
//    public void setId(Long id) {
//        this.id = id;
//    }
//
//    public Integer getSize() {
//        return size;
//    }
//
//    public void setSize(Integer size) {
//        this.size = size;
//    }
//
//    public List<ProductSize> getProductSizes() {
//        return productSizes;
//    }
//
//    public void setProductSizes(List<ProductSize> productSizes) {
//        this.productSizes = productSizes;
//    }
}
