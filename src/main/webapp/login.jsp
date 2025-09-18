<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar sesion</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/styles.css' />">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
</head>
<body class="auth-body login-page">
<div class="logo">
    <a href="<c:url value='/index.jsp' />"><img src="<c:url value='/imagenes/1.png' />" alt="Logo"></a>
</div>
<div class="auth-container">
    <div class="login-box">
        <h2>Bienvenido de nuevo</h2>
        <p>Inicia sesion para continuar</p>
        <c:if test="${not empty success}">
            <div class="message success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="message error">${error}</div>
        </c:if>
        <form action="<c:url value='/auth' />" method="post">
            <div class="input-group">
                <input type="email" name="correo" placeholder="Correo" required>
                <span class="icon">@</span>
            </div>
            <div class="input-group">
                <input type="password" name="contrasena" placeholder="Contrasena" required>
                <span class="icon">*</span>
            </div>
            <button type="submit" class="auth-button">Ingresar</button>
        </form>
        <p style="margin-top:20px;">No tienes cuenta? <a class="auth-link" href="<c:url value='/register.jsp' />">Registrate</a></p>
    </div>
</div>
</body>
</html>
