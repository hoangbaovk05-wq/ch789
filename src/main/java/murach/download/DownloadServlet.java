package murach.download;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

import murach.data.ProductIO;
import murach.data.UserIO;
import murach.model.Product;
import murach.model.User;
import murach.util.CookieUtil;

public class DownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "viewAlbums";
        }

        if (action.equals("deleteCookies")) {
            deleteCookies(request, response);
            response.sendRedirect(request.getContextPath() + "/loadProducts");
            return;
        }

        String url = "/loadProducts";
        if (action.equals("checkUser")) {
            url = checkUser(request);
        } else if (action.equals("viewCookies")) {
            url = "/views/download/cookies.jsp";
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String url = "/loadProducts";

        if ("registerUser".equals(action)) {
            url = registerUser(request, response);
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    private String checkUser(HttpServletRequest request) {
        String productCode = request.getParameter("productCode");
        HttpSession session = request.getSession();

        ServletContext sc = getServletContext();
        String productPath = sc.getRealPath("/WEB-INF/products.txt");
        Product product = ProductIO.getProduct(productCode, productPath);
        session.setAttribute("product", product);

        User user = (User) session.getAttribute("downloadUser");
        if (user == null) {
            Cookie[] cookies = request.getCookies();
            String emailAddress = CookieUtil.getCookieValue(cookies, "emailCookie");
            if (emailAddress.isEmpty()) {
                emailAddress = CookieUtil.getCookieValue(cookies, "userEmail");
            }

            if (emailAddress.isEmpty()) {
                return "/views/download/register.jsp";
            }

            String path = sc.getRealPath("/WEB-INF/EmailList.txt");
            user = UserIO.getUser(emailAddress, path);
            if (user == null || user.getFirstName().isEmpty()) {
                String firstName = CookieUtil.getCookieValue(cookies, "firstNameCookie");
                user = new User(firstName, "", emailAddress);
            }
            session.setAttribute("downloadUser", user);
        }

        return "/views/download/download.jsp";
    }

    private String registerUser(HttpServletRequest request, HttpServletResponse response) {
        String email = trimParam(request, "email");
        String firstName = trimParam(request, "firstName");
        String lastName = trimParam(request, "lastName");

        User user = new User(firstName, lastName, email);

        ServletContext sc = getServletContext();
        String path = sc.getRealPath("/WEB-INF/EmailList.txt");
        UserIO.add(user, path);

        HttpSession session = request.getSession();
        session.setAttribute("downloadUser", user);

        // Store persistent cookies for 3 years
        int threeYears = 60 * 60 * 24 * 365 * 3;
        Cookie firstNameCookie = new Cookie("firstNameCookie", firstName);
        firstNameCookie.setMaxAge(threeYears);
        firstNameCookie.setPath("/");
        response.addCookie(firstNameCookie);

        Cookie emailCookie = new Cookie("emailCookie", email);
        emailCookie.setMaxAge(threeYears);
        emailCookie.setPath("/");
        response.addCookie(emailCookie);

        return "/views/download/download.jsp";
    }

    private String trimParam(HttpServletRequest request, String name) {
        String value = request.getParameter(name);
        return value == null ? "" : value.trim();
    }

    private void deleteCookies(HttpServletRequest request, HttpServletResponse response) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (!"JSESSIONID".equals(cookie.getName())) {
                    cookie.setMaxAge(0);
                    cookie.setPath("/");
                    response.addCookie(cookie);
                }
            }
        }
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute("downloadUser");
            session.removeAttribute("user");
            session.removeAttribute("cart");
        }
    }
}
