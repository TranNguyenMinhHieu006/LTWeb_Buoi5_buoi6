package murach.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import murach.data.ProductIO;
import murach.model.Cart;
import murach.model.LineItem;
import murach.model.Product;

import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        if ("add".equals(action)) {
            String productPath = getServletContext().getRealPath("/WEB-INF/cart-products.txt");
            if (productPath == null) {
                throw new ServletException("Cart product data path is unavailable.");
            }
            Product product = ProductIO.getProduct(request.getParameter("productCode"), productPath);
            if (product != null) {
                cart.addItem(new LineItem(product, 1));
            }
        } else if ("update".equals(action)) {
            String productCode = request.getParameter("productCode");
            int quantity = 1;
            try {
                quantity = Integer.parseInt(request.getParameter("quantity"));
            } catch (NumberFormatException ignored) {
                quantity = 1;
            }
            if (quantity < 1) {
                quantity = 1;
            }
            for (LineItem item : cart.getItems()) {
                if (item.getProduct().getID().equals(productCode)) {
                    item.setQuantity(quantity);
                    break;
                }
            }
        } else if ("remove".equals(action)) {
            String productCode = request.getParameter("productCode");
            cart.getItems().removeIf(item ->
                    item.getProduct().getID().equals(productCode));
        } else if ("finish".equals(action)) {
            session.removeAttribute("cart");
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }
}
