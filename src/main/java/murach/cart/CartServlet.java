package murach.cart;

import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

import murach.data.ProductIO;
import murach.model.Cart;
import murach.model.LineItem;
import murach.model.Product;

public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ServletContext sc = getServletContext();
        HttpSession session = request.getSession();

        String action = request.getParameter("action");
        if (action == null) {
            action = "cart";
        }

        String url = "/views/shopping.jsp";
        if (action.equals("shop")) {
            if (session.getAttribute("products") == null) {
                String path = sc.getRealPath("/WEB-INF/products.txt");
                ArrayList<Product> products = ProductIO.getProducts(path);
                session.setAttribute("products", products);
            }
            url = "/views/shopping.jsp";
        } else if (action.equals("view")) {
            if (session.getAttribute("cart") == null) {
                session.setAttribute("cart", new Cart());
            }
            url = "/views/cart/cart.jsp";
        } else if (action.equals("cart")) {
            String productCode = request.getParameter("productCode");
            String quantityString = request.getParameter("quantity");

            Cart cart = (Cart) session.getAttribute("cart");
            if (cart == null) {
                cart = new Cart();
            }

            String path = sc.getRealPath("/WEB-INF/products.txt");
            Product product = ProductIO.getProduct(productCode, path);

            if (product != null) {
                if (quantityString == null) {
                    cart.addItem(new LineItem(product, 1));
                } else {
                    int quantity;
                    try {
                        quantity = Integer.parseInt(quantityString);
                        if (quantity < 0) {
                            quantity = 1;
                        }
                    } catch (NumberFormatException nfe) {
                        quantity = 1;
                    }

                    LineItem lineItem = new LineItem(product, quantity);
                    if (quantity > 0) {
                        cart.updateItem(lineItem);
                    } else {
                        cart.removeItem(lineItem);
                    }
                }
            }

            session.setAttribute("cart", cart);
            url = "/views/cart/cart.jsp";
        } else if (action.equals("checkout")) {
            url = "/views/cart/checkout.jsp";
        }

        sc.getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
