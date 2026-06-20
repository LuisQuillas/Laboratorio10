<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-title">
        Gestión de Gastos &ndash; <c:out value="${sessionScope.usuario.nombre}"/>
    </div>
    <div class="navbar-links">
        <a href="${pageContext.request.contextPath}/usuarios">Usuarios</a>
        <a href="${pageContext.request.contextPath}/transacciones">Transacciones</a>
        <a class="logout" href="${pageContext.request.contextPath}/logout">Cerrar sesión</a>
    </div>
</nav>
