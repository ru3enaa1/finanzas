<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de cuenta</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/styles.css' />">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
</head>
<body class="auth-body register-page">
<div class="corner-glow top-left"></div>
<div class="corner-glow bottom-right"></div>
<div class="logo">
    <a href="<c:url value='/index.jsp' />"><img src="<c:url value='/imagenes/1.png' />" alt="Logo"></a>
</div>
<div class="auth-container register-wrapper">
    <div class="illustration">
        <img src="<c:url value='/imagenes/Imagen.png' />" alt="Ilustracion">
    </div>
    <div class="form-container">
        <h2>Registro de cuenta</h2>
        <p>Ya tienes cuenta? <a class="auth-link" href="<c:url value='/login.jsp' />">Inicia sesion</a></p>
        <c:if test="${not empty error}">
            <div class="message error">${error}</div>
        </c:if>
        <form action="<c:url value='/register' />" method="post">
            <div class="input-group">
                <input type="text" name="nombre" placeholder="Nombre" required>
                <span class="icon">N</span>
            </div>
            <div class="input-group">
                <input type="text" name="apellido" placeholder="Apellido" required>
                <span class="icon">A</span>
            </div>
            <div class="input-group">
                <input type="email" name="correo" placeholder="Correo" required>
                <span class="icon">@</span>
            </div>
            <div class="input-group">
                <input type="password" name="contrasena" placeholder="Contrasena" required>
                <span class="icon">*</span>
            </div>
            <button type="submit">Registrarse</button>
        </form>
    </div>
</div>
</body>
</html>
