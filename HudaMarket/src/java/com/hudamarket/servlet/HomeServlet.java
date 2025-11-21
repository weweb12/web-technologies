package com.hudamarket.servlet;

import com.hudamarket.dao.CategoryDAO;
import com.hudamarket.dao.ProductDAO;
import com.hudamarket.model.Category;
import com.hudamarket.model.Product;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CategoryDAO categoryDAO = new CategoryDAO();
        ProductDAO productDAO = new ProductDAO();

        List<Category> categories = categoryDAO.getAllCategories();
        List<Product> featuredProducts = productDAO.getFeaturedProducts();

        request.setAttribute("categories", categories);
        request.setAttribute("featuredProducts", featuredProducts);

        request.getRequestDispatcher("home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Not used on the home page
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }
}
