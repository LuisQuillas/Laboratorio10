<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Usuarios - Gestión de Gastos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="common/navbar.jsp"/>

<div class="container">
    <div class="header-row">
        <h2>Lista de usuarios</h2>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/usuarios?action=nuevo">
            + Registrar usuario
        </a>
    </div>

    <table class="table">
        <thead>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Apellido</th>
            <th>DNI</th>
            <th>Correo</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty usuarios}">
                <tr><td colspan="5" class="empty">No hay usuarios registrados.</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="u" items="${usuarios}">
                    <tr>
                        <td>${u.idusuarios}</td>
                        <td><c:out value="${u.nombre}"/></td>
                        <td><c:out value="${u.apellido}"/></td>
                        <td><c:out value="${u.dni}"/></td>
                        <td><c:out value="${u.correo}"/></td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>
</body>
</html>
