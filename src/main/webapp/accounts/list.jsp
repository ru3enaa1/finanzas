<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://jakarta.apache.org/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis cuentas</title>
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
    <main class="main-content">
        <header class="topbar" style="justify-content: space-between;">
            <h1>Tus cuentas</h1>
            <div class="account-actions">
                <a href="<c:url value='/accounts?action=new' />">Nueva cuenta</a>
            </div>
        </header>
        <c:if test="${not empty param.success}">
            <div class="message success">${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="message error">${param.error}</div>
        </c:if>
        <c:choose>
            <c:when test="${not empty accounts}">
                <table class="accounts-table">
                    <thead>
                    <tr>
                        <th>Nombre</th>
                        <th>Tipo</th>
                        <th>Saldo</th>
                        <th>Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="account" items="${accounts}">
                        <tr>
                            <td>${account.nombre}</td>
                            <td>${account.tipo}</td>
                            <td>$ <fmt:formatNumber value="${account.saldo}" type="number" minFractionDigits="2" /></td>
                            <td>
                                <a href="<c:url value='/accounts?action=edit&id=${account.id}' />">Editar</a>
                                <a href="<c:url value='/accounts?action=delete&id=${account.id}' />" onclick="return confirm('Eliminar cuenta?');">Eliminar</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <p>No tienes cuentas registradas. <a href="<c:url value='/accounts?action=new' />">Crea una nueva.</a></p>
            </c:otherwise>
        </c:choose>
    </main>
</div>
</body>
</html>
