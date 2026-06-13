package com.example.demo.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.example.demo.model.Product;
import com.example.demo.repository.ProductRepository;

@Configuration
public class DataInitializer {

    @Bean
    public CommandLineRunner initializeData(ProductRepository productRepository) {
        return args -> {
            // Clear existing data
            productRepository.deleteAll();

            // Create and save sample products
            productRepository.save(new Product("Wireless Bluetooth Headphones", 
                "High-quality wireless headphones with noise cancellation, 30-hour battery life, and premium sound quality.", 
                79.99, 45, "Electronics"));

            productRepository.save(new Product("USB-C Charging Cable", 
                "Fast charging USB-C cable compatible with all devices. Length: 2 meters. Durable nylon braided design.", 
                9.99, 150, "Electronics"));

            productRepository.save(new Product("Laptop Stand", 
                "Adjustable aluminum laptop stand for better ergonomics. Supports laptops up to 17 inches.", 
                49.99, 30, "Electronics"));

            productRepository.save(new Product("Organic Coffee Beans", 
                "Premium organic coffee beans from sustainable sources. Medium roast with rich, smooth flavor. 1kg bag.", 
                24.99, 85, "Food & Beverages"));

            productRepository.save(new Product("Stainless Steel Water Bottle", 
                "Double-wall insulated water bottle keeps drinks cold for 24 hours or hot for 12 hours. Capacity: 1 liter.", 
                34.99, 60, "Sports"));

            productRepository.save(new Product("Yoga Mat", 
                "Non-slip yoga mat with 6mm thickness for comfort and stability. Eco-friendly rubber material. Includes carrying strap.", 
                29.99, 40, "Sports"));

            productRepository.save(new Product("Desk Lamp with USB Port", 
                "LED desk lamp with adjustable brightness and color temperature. Built-in USB charging port.", 
                39.99, 25, "Home & Garden"));

            productRepository.save(new Product("Python Programming Book", 
                "Comprehensive guide to Python programming for beginners and intermediate learners. 500+ pages with practical examples.", 
                45.00, 50, "Books"));
        };
    }
}
