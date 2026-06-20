<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar usuario - Gestión de Gastos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="common/navbar.jsp"/>

<div class="container">
    <h2>Registrar usuario</h2>

    <c:if test="${not empty errores}">
        <div class="alert alert-error">
            <ul>
                <c:forEach var="e" items="${errores}">
                    <li>${e}</li>
                </c:forEach>
            </ul>
        </div>
    </c:if>

    <div class="card">
        <form method="post" action="${pageContext.request.contextPath}/usuarios">
            <input type="hidden" name="action" value="crear">

            <label for="nombre">Nombre</label>
            <input type="text" id="nombre" name="nombre" value="<c:out value='${usuario.nombre}'/>">

            <label for="apellido">Apellido</label>
            <input type="text" id="apellido" name="apellido" value="<c:out value='${usuario.apellido}'/>">

            <label for="dni">DNI</label>
            <input type="text" id="dni" name="dni" maxlength="8" value="<c:out value='${usuario.dni}'/>">

            <label for="correo">Correo</label>
            <input type="email" id="correo" name="correo" value="<c:out value='${usuario.correo}'/>">

            <label for="pass">Contraseña</label>
            <input type="password" id="pass" name="pass">
            <small>Mínimo 8 caracteres, con letras y números.</small>

            <div class="form-actions">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/usuarios">Cancelar</a>
                <button type="submit" class="btn btn-primary">Registrar</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
