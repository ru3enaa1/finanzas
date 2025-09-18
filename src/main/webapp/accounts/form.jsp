<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de cuenta</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/styles.css' />">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<c:if test="${empty sessionScope.user}">
    <c:redirect url="/login.jsp" />
</c:if>
<div class="dashboard-layout">
    <aside class="sidebar">
        <div class="logo">
            <a href="<c:url value='/dashboard' />"><img src="<c:url value='/imagenes/2.png' />" alt="Pfm"></a>
        </div>
        <nav class="menu">
            <a href="<c:url value='/dashboard' />"><span class="icon">&#128202;</span> Dashboard</a>
            <a href="<c:url value='/accounts' />" class="active"><span class="icon">&#128179;</span> Cuentas</a>
            <a href="#" style="pointer-events:none; opacity:0.5;"><span class="icon">&#128184;</span> Transacciones (v2)</a>
        </nav>
        <a class="logout-link" href="<c:url value='/auth?action=logout' />">Cerrar sesion</a>
    </aside>
    <main class="main-content" style="align-items:center;">
        <div class="account-actions" style="align-self:flex-end; margin-bottom:20px;">
            <a href="<c:url value='/accounts' />">Volver al listado</a>
        </div>
        <div class="account-form">
            <h2>
                <c:choose>
                    <c:when test="${account.id gt 0}">Editar cuenta</c:when>
                    <c:otherwise>Nueva cuenta</c:otherwise>
                </c:choose>
            </h2>
            <c:if test="${not empty error}">
                <div class="message error">${error}</div>
            </c:if>
            <form action="<c:url value='/accounts' />" method="post">
                <c:if test="${account.id gt 0}">
                    <input type="hidden" name="id" value="${account.id}">
                </c:if>
                <label>Nombre
                    <input type="text" name="nombre" value="${account.nombre}" required>
                </label>
                <label>Tipo
                    <input type="text" name="tipo" value="${account.tipo}" required>
                </label>
                <label>Saldo
                    <input type="number" name="saldo" step="0.01" value="${account.saldo}" required>
                </label>
                <button type="submit">Guardar</button>
            </form>
        </div>
    </main>
</div>
</body>
</html>
