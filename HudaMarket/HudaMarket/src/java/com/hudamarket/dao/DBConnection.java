package com.hudamarket.dao;

// Import basic JDBC classes
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection
 * ------------
 * This helper class gives us a Connection object to the MySQL database.
 * We will call DBConnection.getConnection() in all our DAO classes.
 */
public class DBConnection {

    // URL of our MySQL database.
    // - localhost  : MySQL is running on the same machine as GlassFish
    // - 3306       : default MySQL port
    // - huda_market: database name we created in MySQL
    private static final String URL =
            "jdbc:mysql://localhost:3306/huda_market?useSSL=false&serverTimezone=UTC";

    // MySQL username and password.
    // CHANGE these values to match your MySQL installation.
    private static final String USER = "root";        // or your username
    private static final String PASSWORD = "Lq63HmYj@";

    /**
     * Static initializer block.
     * This runs ONE TIME when the class is loaded.
     * We use it to load the MySQL JDBC driver.
     */
    static {
        try {
            // This tells Java which JDBC driver to use for MySQL.
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL JDBC Driver loaded successfully.");
        } catch (ClassNotFoundException e) {
            // If you see this error in the server log, the driver JAR is missing.
            e.printStackTrace();
        }
    }

    /**
     * Returns a new Connection to the database.
     * Every time we call this method, we get a fresh Connection object.
     * The caller (DAO) is responsible for closing the connection.
     */
    public static Connection getConnection() throws SQLException {
        // DriverManager talks to MySQL using the driver we loaded above.
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
