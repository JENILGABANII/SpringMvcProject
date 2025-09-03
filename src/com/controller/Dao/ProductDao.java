package com.controller.Dao;

import com.controller.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import javax.transaction.Transactional;
import java.util.List;

@Component
public class ProductDao {
    @Autowired
    private HibernateTemplate hibernateTemplate;

    // Create a product
    @Transactional
    public void createProduct(Product product) {
        try {
            this.hibernateTemplate.saveOrUpdate(product);
        } catch (Exception e) {
            throw new RuntimeException("Failed to create product: " + e.getMessage(), e);
        }
    }

    // Get all products
    public List<Product> getProducts() {
        return this.hibernateTemplate.loadAll(Product.class);
    }

    // Delete a single product
    @Transactional
    public void deleteProduct(int pid) {
        Product product = this.hibernateTemplate.load(Product.class, pid);
        if (product != null) {
            this.hibernateTemplate.delete(product);
        }
    }

    // Get a single product
    public Product getProduct(int pid) {
        return this.hibernateTemplate.get(Product.class, pid);
    }
}