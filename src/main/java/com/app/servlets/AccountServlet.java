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
import java.util.Optional;

@WebServlet(name = "AccountServlet", urlPatterns = "/accounts")
public class AccountServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AccountDAO accountDAO = new AccountDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getAuthenticatedUser(request, response);
        if (user == null) {
            return;
        }

        String action = request.getParameter("action");
        if (action == null || action.isBlank()) {
            listAccounts(request, response, user);
            return;
        }

        try {
            switch (action) {
                case "new" -> showForm(request, response, new Account(user.getId(), "", "", 0.0));
                case "edit" -> showEditForm(request, response, user);
                case "delete" -> deleteAccount(request, response, user);
                default -> listAccounts(request, response, user);
            }
        } catch (SQLException e) {
            throw new ServletException("Error gestionando cuentas", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getAuthenticatedUser(request, response);
        if (user == null) {
            return;
        }

        String idParam = request.getParameter("id");
        String nombre = request.getParameter("nombre");
        String tipo = request.getParameter("tipo");
        String saldoParam = request.getParameter("saldo");

        if (isBlank(nombre) || isBlank(tipo) || isBlank(saldoParam)) {
            request.setAttribute("error", "Todos los campos son obligatorios.");
            request.setAttribute("account", buildAccount(idParam, user.getId(), nombre, tipo, saldoParam));
            request.getRequestDispatcher("/accounts/form.jsp").forward(request, response);
            return;
        }

        double saldo;
        try {
            saldo = Double.parseDouble(saldoParam);
        } catch (NumberFormatException ex) {
            request.setAttribute("error", "El saldo debe ser numerico.");
            request.setAttribute("account", buildAccount(idParam, user.getId(), nombre, tipo, saldoParam));
            request.getRequestDispatcher("/accounts/form.jsp").forward(request, response);
            return;
        }

        try {
            if (isBlank(idParam)) {
                accountDAO.save(new Account(user.getId(), nombre.trim(), tipo.trim(), saldo));
                response.sendRedirect(request.getContextPath() + "/accounts?success=Cuenta creada");
            } else {
                int id = Integer.parseInt(idParam);
                Account account = new Account(id, user.getId(), nombre.trim(), tipo.trim(), saldo);
                accountDAO.update(account);
                response.sendRedirect(request.getContextPath() + "/accounts?success=Cuenta actualizada");
            }
        } catch (SQLException e) {
            throw new ServletException("No se pudo guardar la cuenta", e);
        }
    }

    private void listAccounts(HttpServletRequest request, HttpServletResponse response, User user) throws ServletException, IOException, SQLException {
        List<Account> accounts = accountDAO.findByUser(user.getId());
        request.setAttribute("accounts", accounts);
        request.getRequestDispatcher("/accounts/list.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response, Account account) throws ServletException, IOException {
        request.setAttribute("account", account);
        request.getRequestDispatcher("/accounts/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User user) throws ServletException, IOException, SQLException {
        String idParam = request.getParameter("id");
        if (isBlank(idParam)) {
            response.sendRedirect(request.getContextPath() + "/accounts");
            return;
        }
        int id = Integer.parseInt(idParam);
        Optional<Account> accountOpt = accountDAO.findById(id, user.getId());
        if (accountOpt.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/accounts?error=Cuenta no encontrada");
            return;
        }
        showForm(request, response, accountOpt.get());
    }

    private void deleteAccount(HttpServletRequest request, HttpServletResponse response, User user) throws IOException, SQLException {
        String idParam = request.getParameter("id");
        if (!isBlank(idParam)) {
            int id = Integer.parseInt(idParam);
            accountDAO.delete(id, user.getId());
        }
        response.sendRedirect(request.getContextPath() + "/accounts?success=Cuenta eliminada");
    }

    private Account buildAccount(String idParam, int userId, String nombre, String tipo, String saldoParam) {
        double saldo = 0.0;
        if (!isBlank(saldoParam)) {
            try {
                saldo = Double.parseDouble(saldoParam);
            } catch (NumberFormatException ignored) {
            }
        }
        Account account = new Account(userId, nombre == null ? "" : nombre.trim(), tipo == null ? "" : tipo.trim(), saldo);
        if (!isBlank(idParam)) {
            account.setId(Integer.parseInt(idParam));
        }
        return account;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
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
