package murach.email;

import java.io.IOException;
import java.time.Year;
import java.util.ArrayList;
import java.util.Date;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

import murach.data.UserIO;
import murach.model.User;

public class EmailListServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        String path = getServletContext().getRealPath("/WEB-INF/EmailList.txt");

        String action = request.getParameter("action");
        if (action == null) {
            action = "join";
        }

        String url = "/views/email/join.jsp";
        if (action.equals("add")) {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");

            User user = new User(firstName, lastName, email);
            UserIO.add(user, path);
            session.setAttribute("user", user);
            url = "/views/email/thanks.jsp";
        }

        request.setAttribute("currentDate", new Date());
        request.setAttribute("currentYear", Year.now().getValue());

        ArrayList<User> users = UserIO.getUsers(path);
        session.setAttribute("users", users);

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
