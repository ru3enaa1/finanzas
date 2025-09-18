package com.app.servlets;

import com.app.dao.AccountDAO;
import com.app.model.Account;
import com.app.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "DashboardServlet", urlPatterns = "/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AccountDAO accountDAO = new AccountDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getAuthenticatedUser(request, response);
        if (user == null) {
            return;
        }
        try {
            List<Account> accounts = accountDAO.findByUser(user.getId());
            double totalSaldo = accounts.stream().mapToDouble(Account::getSaldo).sum();
            request.setAttribute("accounts", accounts);
            request.setAttribute("totalSaldo", totalSaldo);
            request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("No se pudo cargar el dashboard", e);
        }
    }

    private User getAuthenticatedUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return null;
        }
        Object userObj = session.getAttribute("user");
        if (userObj instanceof User user) {
            return user;
        }
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return null;
    }
}
