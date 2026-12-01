package murach.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import murach.data.ProductIO;
import murach.model.Product;

import java.io.IOException;
import java.util.ArrayList;

public class ProductsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productPath = getServletContext().getRealPath("/WEB-INF/cart-products.txt");
        if (productPath == null) {
            throw new ServletException("Cart product data path is unavailable.");
        }

        ArrayList<Product> products = ProductIO.getProducts(productPath);
        request.getSession().setAttribute("products", products);
        request.getRequestDispatcher("/cart/index.jsp").forward(request, response);
    }
}
