package com.hudamarket.dao;

import com.hudamarket.model.Category;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * CategoryDAO
 * -----------
 * Responsible for reading Category data from the database.
 * For now we only need one method: getAllCategories().
 */
public class CategoryDAO {

    /**
     * Returns a List of all categories from the categories table.
     */
    public List<Category> getAllCategories() {
        List<Category> list = new ArrayList<>();

        // SQL SELECT statement to fetch all categories
        String sql = "SELECT id, name, slug, description FROM categories";

        // Basic JDBC pattern: get connection -> prepare statement -> execute query
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            // Loop over each row in the result set
            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setSlug(rs.getString("slug"));
                c.setDescription(rs.getString("description"));

                list.add(c); // add to the list
            }

        } catch (Exception e) {
            // In a real app we might log this.
            // For your project, printing the stack trace is enough.
            e.printStackTrace();
        }

        return list;
    }
}
