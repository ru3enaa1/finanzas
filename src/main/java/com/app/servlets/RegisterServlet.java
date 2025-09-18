package com.app.servlets;

import com.app.dao.UserDAO;
import com.app.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "RegisterServlet", urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nombre = trimOrNull(request.getParameter("nombre"));
        String apellido = trimOrNull(request.getParameter("apellido"));
        String correo = trimOrNull(request.getParameter("correo"));
        String contrasena = trimOrNull(request.getParameter("contrasena"));

        if (nombre == null || apellido == null || correo == null || contrasena == null) {
            request.setAttribute("error", "Todos los campos son obligatorios.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        try {
            if (userDAO.emailExists(correo)) {
                request.setAttribute("error", "Ya existe un usuario con ese correo.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            userDAO.save(new User(nombre, apellido, correo, contrasena));
            request.setAttribute("success", "Registro exitoso. Ahora puedes iniciar sesion.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error registrando usuario", e);
        }
    }

    private String trimOrNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
