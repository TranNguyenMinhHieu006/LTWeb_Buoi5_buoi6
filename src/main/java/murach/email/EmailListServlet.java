package murach.email;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import murach.business.User;
import murach.data.UserIO;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;

public class EmailListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String email = trim(request.getParameter("email"));
            String firstName = trim(request.getParameter("firstName"));
            String lastName = trim(request.getParameter("lastName"));

            User user = new User(firstName, lastName, email);
            if (email.isEmpty() || firstName.isEmpty() || lastName.isEmpty()) {
                request.setAttribute("user", user);
                request.setAttribute("registrationError",
                        "Please enter your email, first name, and last name.");
                preparePageData(request);
                forward(request, response, "/email/index.jsp");
                return;
            }

            String path = getEmailListPath();
            if (!UserIO.add(user, path)) {
                throw new ServletException("Could not save the email list entry.");
            }
            request.getSession().setAttribute("user", user);
        }

        preparePageData(request);
        String page = "add".equals(action) ? "/email/thanks.jsp" : "/email/index.jsp";
        forward(request, response, page);
    }

    private void preparePageData(HttpServletRequest request) throws ServletException {
        request.setAttribute("currentDate", new Date());

        ArrayList<User> users = UserIO.getUsers(getEmailListPath());
        if (users == null) {
            throw new ServletException("Could not read the email list.");
        }
        request.getSession().setAttribute("users", users);
    }

    private String getEmailListPath() throws ServletException {
        String path = getServletContext().getRealPath("/WEB-INF/EmailList8.txt");
        if (path == null) {
            throw new ServletException("The email list file path is unavailable.");
        }

        File file = new File(path);
        try {
            if (!file.exists() && !file.createNewFile()) {
                throw new IOException("Could not create " + path);
            }
        } catch (IOException e) {
            throw new ServletException("Could not initialize the email list file.", e);
        }
        return path;
    }

    private void forward(HttpServletRequest request, HttpServletResponse response, String path)
            throws ServletException, IOException {
        getServletContext().getRequestDispatcher(path).forward(request, response);
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
