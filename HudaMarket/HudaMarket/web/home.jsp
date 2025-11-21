<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.hudamarket.model.Category"%>
<%@page import="com.hudamarket.model.Product"%>

<%-- 
    home.jsp
    --------
    Professional-looking homepage for Huda Market.
    Data is passed from HomeServlet as request attributes:
      - "categories"       -> List<Category>
      - "featuredProducts" -> List<Product>
 --%>

<%
    List<Category> categories =
        (List<Category>) request.getAttribute("categories");

    List<Product> featuredProducts =
        (List<Product>) request.getAttribute("featuredProducts");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Huda Market - Home</title>
        <link rel="stylesheet" href="assets/css/style.css" />
    </head>
    <body>

        <%-- ================= HEADER / NAVBAR ================= --%>
        <header class="top-bar">
            <div class="top-bar-inner">
                <div class="brand">
                    <img src="assets/img/Logo.png" alt="Huda Market Logo" class="brand-logo">
                    <div class="brand-text">
                        <span class="brand-name">Huda Market</span>
                        <span class="brand-tagline">More than a store, part of your journey.</span>
                    </div>
                </div>

                <nav class="main-nav">
                    <ul>
                        <li><a href="home" class="nav-link active">Home</a></li>
                        <li class="nav-has-dropdown">
                            <span class="nav-link">Categories ▾</span>
                            <ul class="nav-dropdown">
                                <% if (categories != null) {
                                       for (Category c : categories) { %>
                                    <li><a href="#" class="nav-link"><%= c.getName() %></a></li>
                                <%   }
                                   } %>
                            </ul>
                        </li>
                        <li><a href="#" class="nav-link">Contact</a></li>
                        <li><a href="#" class="nav-link">Login</a></li>
                    </ul>
                </nav>
            </div>
        </header>

        <%-- ================= HERO SECTION ================= --%>
        <section class="hero-section">
            <div class="hero-overlay">
                <div class="hero-content">
                    <h1>Welcome to Huda Market</h1>
                    <p>
                        Discover carefully selected Islamic essentials – from prayer mats and books
                        to miswak, perfumes, and more.
                    </p>
                    <a href="#categories" class="btn-primary">Shop Categories</a>
                </div>
            </div>
        </section>

        <main class="page-content">

            <%-- ================= CATEGORIES ================= --%>
            <section id="categories" class="section section-categories">

                <div class="section-header">
                    <h2>Shop by Category</h2>
                    <p>Browse our main collections.</p>
                </div>

                <% if (categories != null && !categories.isEmpty()) { %>
                    <div class="card-grid">
                        <% for (Category c : categories) { %>
                            <article class="card category-card">
                                <div class="card-body">
                                    <h3><%= c.getName() %></h3>
                                    <p><%= c.getDescription() != null ? c.getDescription() : "" %></p>
                                    <a href="#" class="card-link">View <%= c.getName() %></a>
                                </div>
                            </article>
                        <% } %>
                    </div>
                <% } else { %>
                    <p class="empty-text">No categories found.</p>
                <% } %>
            </section>

            <%-- ================= FEATURED PRODUCTS ================= --%>
            <section class="section">
                <div class="section-header">
                    <h2>Featured Products</h2>
                    <p>A glimpse of what we offer.</p>
                </div>

                <% if (featuredProducts != null && !featuredProducts.isEmpty()) { %>
                    <div class="card-grid product-grid">
                        <% for (Product p : featuredProducts) { %>
                            <article class="card product-card">
                                <% if (p.getImage() != null) { %>
                                    <div class="card-image-wrapper">
                                        <img src="assets/img/<%= p.getImage() %>"
                                             alt="<%= p.getName() %>" class="card-image">
                                    </div>
                                <% } %>

                                <div class="card-body">
                                    <h3 class="product-title"><%= p.getName() %></h3>
                                    <p class="product-price">AED <%= p.getPrice() %></p>
                                    <p class="product-desc"><%= p.getShortDescription() %></p>
                                </div>

                                <div class="card-footer">
                                    <button class="btn-secondary" disabled>
                                        View details (coming soon)
                                    </button>
                                </div>
                            </article>
                        <% } %>
                    </div>
                <% } else { %>
                    <p class="empty-text">No products found.</p>
                <% } %>
            </section>

        </main>

        <%-- ================= FOOTER ================= --%>
        <footer class="site-footer">
            <div class="footer-inner">
                <p>© <%= java.time.Year.now() %> Huda Market. All rights reserved.</p>
                <p class="footer-small">
                    This website is a student project for INT322 Web Technologies.
                </p>
            </div>
        </footer>

    </body>
</html>
