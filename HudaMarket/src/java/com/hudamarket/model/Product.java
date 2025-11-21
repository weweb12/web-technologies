package com.hudamarket.model;

/**
 * Product model (JavaBean)
 * ------------------------
 * Represents one row from the products table.
 * We only include basic fields that we need for now.
 */
public class Product {

    private int id;
    private int categoryId;
    private String name;
    private String slug;
    private String shortDescription;
    private String description;
    private double price;         // DECIMAL in DB, double in Java for simplicity
    private int stockQty;
    private String image;

    public Product() {
    }

    public Product(int id, int categoryId, String name, String slug,
                   String shortDescription, String description,
                   double price, int stockQty, String image) {
        this.id = id;
        this.categoryId = categoryId;
        this.name = name;
        this.slug = slug;
        this.shortDescription = shortDescription;
        this.description = description;
        this.price = price;
        this.stockQty = stockQty;
        this.image = image;
    }

    // Getters and setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSlug() {
        return slug;
    }

    public void setSlug(String slug) {
        this.slug = slug;
    }

    public String getShortDescription() {
        return shortDescription;
    }

    public void setShortDescription(String shortDescription) {
        this.shortDescription = shortDescription;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getStockQty() {
        return stockQty;
    }

    public void setStockQty(int stockQty) {
        this.stockQty = stockQty;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }
}
