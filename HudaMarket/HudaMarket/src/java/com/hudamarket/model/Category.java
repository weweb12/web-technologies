package com.hudamarket.model;

/**
 * Category model (JavaBean)
 * -------------------------
 * Represents one row from the categories table.
 * Fields match columns: id, name, slug, description.
 */
public class Category {

    private int id;
    private String name;
    private String slug;
    private String description;

    // Empty constructor (required for JavaBeans)
    public Category() {
    }

    // Convenience constructor to create a Category quickly
    public Category(int id, String name, String slug, String description) {
        this.id = id;
        this.name = name;
        this.slug = slug;
        this.description = description;
    }

    // Getters and setters for each field.
    // These allow JSP and other classes to read/write the values.

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
