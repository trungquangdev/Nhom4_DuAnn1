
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

}
