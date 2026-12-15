package com.datsneaker.controller;

import com.datsneaker.entity.Account;
import com.datsneaker.entity.Product;
import com.datsneaker.repository.OrderRepository;
import com.datsneaker.service.ProductService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {
    private final ProductService products;
    private final OrderRepository orders;

    public AdminController(ProductService products, OrderRepository orders) {
        this.products = products;
        this.orders = orders;
    }

    private boolean isAdmin(HttpSession session) {
        Account account = (Account) session.getAttribute("loggedInUser");
        return account != null && "ADMIN".equals(account.getRole());
    }

    @GetMapping
    public String dashboard(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("productCount", products.all().size());
        model.addAttribute("orderCount", orders.count());
        model.addAttribute("orders", orders.findAllByOrderByCreatedAtDesc());
        return "admin/dashboard";
    }

    @GetMapping("/products")
    public String list(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("products", products.all());
        return "admin/products";
    }

    @GetMapping("/products/new")
    public String createForm(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("product", new Product());
        return "admin/product-form";
    }

    @GetMapping("/products/edit/{id}")
    public String editForm(@PathVariable Long id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("product", products.get(id));
        return "admin/product-form";
    }

    @PostMapping("/products/save")
    public String save(@ModelAttribute Product product, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        products.save(product);
        return "redirect:/admin/products";
    }

    @PostMapping("/products/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        products.delete(id);
        return "redirect:/admin/products";
    }
}
