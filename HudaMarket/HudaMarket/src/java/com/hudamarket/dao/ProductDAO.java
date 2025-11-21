package com.hudamarket.dao;

import com.hudamarket.model.Product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * ProductDAO
 * ----------
 * Handles reading product data from the database.
 * For the home page we only need some "featured" products.
 */
public class ProductDAO {

    /**
     * Returns a list of "featured" products for the home page.
     * For simplicity, we just select the first 8 active products.
     */
    public List<Product> getFeaturedProducts() {
        List<Product> list = new ArrayList<>();

        String sql = "SELECT id, category_id, name, slug, short_description, " +
                     "description, price, stock_qty, image " +
                     "FROM products " +
                     "WHERE is_active = 1 " +
                     "ORDER BY created_at DESC " +
                     "LIMIT 8";   // show 8 products on the home page

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setCategoryId(rs.getInt("category_id"));
                p.setName(rs.getString("name"));
                p.setSlug(rs.getString("slug"));
                p.setShortDescription(rs.getString("short_description"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getDouble("price"));
                p.setStockQty(rs.getInt("stock_qty"));
                p.setImage(rs.getString("image"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
