<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://jakarta.apache.org/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pfm - Gestion Financiera Personal</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/styles.css' />">
    <script src="<c:url value='/assets/js/main.js' />" defer></script>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
</head>
<body class="landing">
<header>
    <div class="logo">
        <img src="<c:url value='/imagenes/1.png' />" alt="Pfm">
    </div>
    <nav>
        <ul>
            <li><a href="#hero">Acerca</a></li>
            <li><a href="#features">Productos y servicios</a></li>
            <li><a href="<c:url value='/login.jsp' />" class="login">Iniciar sesion</a></li>
            <li><a href="<c:url value='/register.jsp' />" class="register">Registrarse</a></li>
        </ul>
    </nav>
</header>
<section class="hero" id="hero">
    <div class="hero-content">
        <h1>Administra tu dinero</h1>
        <h2>Finanzas simples, futuro seguro</h2>
        <p>Tu aliado confiable en la administracion de tus finanzas. Nuestra aplicacion esta disenada para ofrecerte una experiencia intuitiva y completa en el manejo de tus recursos economicos.</p>
        <a href="#features" class="btn">Conoce mas</a>
    </div>
    <div class="hero-image">
        <img src="<c:url value='/imagenes/Finances.png' />" alt="Finanzas">
    </div>
</section>
<section class="features" id="features">
    <div class="feature">
        <h3>Registrar transacciones</h3>
    </div>
    <div class="feature">
        <h3>Creacion de presupuesto</h3>
    </div>
    <div class="feature">
        <h3>Generacion de informes</h3>
    </div>
    <div class="feature">
        <h3>Alertas y recordatorios</h3>
    </div>
    <div class="feature">
        <h3>Centro de ayuda</h3>
    </div>
</section>
<section class="control">
    <h2>Lleva el control de tu dinero</h2>
    <div class="control-cards">
        <div class="card">
            <img src="<c:url value='/imagenes/Shiny Happy Stats and Graphs.png' />" alt="Finanzas a tu Alcance">
            <h3>Finanzas a tu Alcance</h3>
            <p>Controla tus finanzas desde cualquier lugar con nuestra app movil.</p>
            <a href="<c:url value='/register.jsp' />" class="btn small">Descubre mas aqui</a>
        </div>
        <div class="card">
            <img src="<c:url value='/imagenes/E-commerce.png' />" alt="Ahorra y Gana">
            <h3>Ahorra y Gana</h3>
            <p>Gana recompensas por alcanzar tus objetivos de ahorro.</p>
            <a href="<c:url value='/register.jsp' />" class="btn small">Empieza a ahorrar</a>
        </div>
        <div class="card">
            <img src="<c:url value='/imagenes/Dayflow Torso.png' />" alt="Financiamiento Inteligente">
            <h3>Financiamiento Inteligente</h3>
            <p>Encuentra las mejores opciones de financiamiento personal.</p>
            <a href="#features" class="btn small">Conoce mas</a>
        </div>
    </div>
</section>
<section class="faq">
    <h2>Respondemos tus dudas</h2>
    <div class="faq-questions">
        <div class="faq-question">
            <h3>Como puedo crear una cuenta?</h3>
        </div>
        <div class="faq-question">
            <h3>Es segura mi informacion financiera en la aplicacion?</h3>
        </div>
        <div class="faq-question">
            <h3>Como puedo contactar al soporte tecnico?</h3>
        </div>
        <div class="faq-question">
            <h3>Como puedo restablecer mi contrasena?</h3>
        </div>
    </div>
</section>
</body>
</html>
