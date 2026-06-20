<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar transacción - Gestión de Gastos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="common/navbar.jsp"/>

<div class="container">
    <h2>Registrar transacción</h2>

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
        <form method="post" action="${pageContext.request.contextPath}/transacciones">
            <input type="hidden" name="action" value="crear">

            <label for="titulo">Título</label>
            <input type="text" id="titulo" name="titulo" value="<c:out value='${transaccion.titulo}'/>">

            <label for="tipo">Tipo</label>
            <select id="tipo" name="tipo">
                <option value="">-- Seleccione --</option>
                <option value="ingreso" ${transaccion.tipo eq 'ingreso' ? 'selected' : ''}>Ingreso</option>
                <option value="egreso" ${transaccion.tipo eq 'egreso' ? 'selected' : ''}>Egreso</option>
            </select>

            <label for="monto">Monto</label>
            <input type="number" id="monto" name="monto" step="0.01" min="0" value="<c:out value='${montoIngresado}'/>">

            <label for="descripcion">Descripción (opcional)</label>
            <textarea id="descripcion" name="descripcion" rows="3"><c:out value="${transaccion.descripcion}"/></textarea>

            <div class="form-actions">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/transacciones">Cancelar</a>
                <button type="submit" class="btn btn-primary">Registrar</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
