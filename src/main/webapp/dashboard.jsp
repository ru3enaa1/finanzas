<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://jakarta.apache.org/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://jakarta.apache.org/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de control</title>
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
            <a href="<c:url value='/dashboard' />" class="active"><span class="icon">&#128202;</span> Dashboard</a>
            <a href="<c:url value='/accounts' />"><span class="icon">&#128179;</span> Cuentas</a>
            <a href="#" style="pointer-events:none; opacity:0.5;"><span class="icon">&#128184;</span> Transacciones (v2)</a>
        </nav>
        <a class="logout-link" href="<c:url value='/auth?action=logout' />">Cerrar sesion</a>
    </aside>
    <main class="main-content">
        <div class="topbar">
            <div class="progress">
                <span class="piggy">&#128176;</span>
                <span class="progress-text">${fn:length(accounts)} cuentas</span>
            </div>
            <div class="user-badge">
                <c:out value="${sessionScope.user.nombre}" />
            </div>
        </div>
        <section class="info-card">
            <div class="info-text">
                <h3>Controla tus finanzas</h3>
                <p>Consulta tus cuentas y monitorea el saldo consolidado en tiempo real. Continua registrando cuentas para planear tu futuro financiero.</p>
                <p style="margin-top:10px;">Saldo total: <strong>$ <fmt:formatNumber value="${totalSaldo}" type="number" minFractionDigits="2" /></strong></p>
            </div>
            <div class="info-img">
                <img src="<c:url value='/imagenes/wallet.png' />" alt="Wallet">
            </div>
        </section>
        <section class="financial-section">
            <h3>Tus cuentas recientes</h3>
            <c:choose>
                <c:when test="${not empty accounts}">
                    <ul>
                        <c:forEach var="account" items="${accounts}" varStatus="status">
                            <c:if test="${status.index lt 3}">
                                <li>${account.nombre} - ${account.tipo} - $ <fmt:formatNumber value="${account.saldo}" type="number" minFractionDigits="2" /></li>
                            </c:if>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p>Registra tu primera cuenta para comenzar.</p>
                </c:otherwise>
            </c:choose>
        </section>
        <section class="graphic">
            <img src="<c:url value='/imagenes/BG.png' />" alt="Progreso">
        </section>
    </main>
</div>
</body>
</html>
