# Finanzas Personales - V1

Aplicacion web basada en Servlets + JSP para gestionar usuarios y cuentas personales. Esta version inicial incluye landing page publica, autenticacion con sesiones y CRUD de cuentas.

## Caracteristicas
- Landing page "index.jsp" con enlaces a registro e inicio de sesion.
- Registro de usuarios y login con manejo de sesiones `HttpSession`.
- Panel `dashboard.jsp` con resumen de cuentas del usuario autenticado.
- CRUD de cuentas (crear, listar, editar, eliminar) con DAO y JDBC.
- Estilos reutilizados de la maqueta HTML original y compatibilidad con Tomcat 10.1.x.

## Tecnologias
- Java 17, Maven, Empaquetado WAR
- Jakarta Servlet 6.0, JSP, JSTL 3.0.1
- Tomcat 10.1.x
- MySQL 8 + JDBC Driver 8.3

## Estructura principal
```
src/
  main/
    java/com/app/...
    resources/db.properties
    webapp/
      index.jsp, login.jsp, register.jsp, dashboard.jsp
      accounts/list.jsp, accounts/form.jsp
      assets/css/styles.css
      assets/js/main.js
      imagenes/
database/finanzas_personales.sql
pom.xml
```

## Rutas por defecto
- `GET /` -> `index.jsp`
- `GET /login.jsp`
- `GET /register.jsp`
- `POST /register`
- `POST /auth` (login)
- `GET /auth?action=logout`
- `GET /dashboard`
- `GET|POST /accounts`

## Credenciales iniciales
Crea el usuario desde `register.jsp` tras desplegar la aplicacion. No se incluye usuario por defecto.
