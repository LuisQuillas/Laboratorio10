<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Transacciones - Gestión de Gastos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="common/navbar.jsp"/>

<div class="container">
    <div class="header-row">
        <h2>Mis transacciones</h2>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/transacciones?action=nuevo">
            + Registrar transacción
        </a>
    </div>

    <table class="table">
        <thead>
        <tr>
            <th>ID</th>
            <th>Título</th>
            <th>Monto</th>
            <th>Tipo</th>
            <th>Descripción</th>
            <th>Fecha</th>
            <th>Acciones</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty transacciones}">
                <tr><td colspan="7" class="empty">No hay transacciones registradas.</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="t" items="${transacciones}">
                    <tr>
                        <td>${t.idtransacciones}</td>
                        <td><c:out value="${t.titulo}"/></td>
                        <td><fmt:formatNumber value="${t.monto}" type="number" minFractionDigits="2"/></td>
                        <td>
                            <span class="tag ${t.tipo eq 'ingreso' ? 'tag-ingreso' : 'tag-egreso'}">
                                <c:out value="${t.tipo}"/>
                            </span>
                        </td>
                        <td><c:out value="${t.descripcion}"/></td>
                        <td><fmt:formatDate value="${t.fecha}" pattern="dd/MM/yyyy"/></td>
                        <td>
                            <a class="btn btn-danger btn-sm"
                               href="${pageContext.request.contextPath}/transacciones?action=borrar&id=${t.idtransacciones}"
                               onclick="return confirm('¿Eliminar esta transacción?');">
                                Borrar
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>
</body>
</html>
