<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar sesión - Gestión de Gastos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-wrapper">
    <div class="card login-card">
        <h1>Gestión de Gastos</h1>
        <p class="subtitle">Inicia sesión para continuar</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <label for="correo">Correo</label>
            <input type="email" id="correo" name="correo" value="${correo}" required>

            <label for="pass">Contraseña</label>
            <input type="password" id="pass" name="pass" required>

            <button type="submit" class="btn btn-primary btn-block">Ingresar</button>
        </form>
    </div>
</div>
</body>
</html>
