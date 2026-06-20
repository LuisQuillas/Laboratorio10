<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="pe.edu.pucp.lab10.dto.CursoDTO, pe.edu.pucp.lab10.dto.DocenteDTO" %>
<% String cp = request.getContextPath();
   // Ejercicio 4: recuperar el DTO con request.getAttribute()
   CursoDTO curso = (CursoDTO) request.getAttribute("curso");
   DocenteDTO docente = (curso != null) ? curso.getDocente() : null;
   String docenteTexto = "—";
   if (docente != null) {
       docenteTexto = docente.getNombre();
       if (docente.getEspecialidad() != null) {
           docenteTexto += " (" + docente.getEspecialidad() + ")";
       }
   } %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Curso Registrado</title>
    <link rel="stylesheet" href="<%= cp %>/css/style.css">
</head>
<body>
<div class="wrapper">
    <div class="card">
        <% if (curso == null) { %>
            <h1 class="error">No se recibió información del curso.</h1>
            <a class="btn" href="<%= cp %>/registrarCurso">Volver al registro</a>
        <% } else { %>
            <h1 class="ok">✅ CURSO REGISTRADO EXITOSAMENTE</h1>
            <table class="detalle">
                <tr><th>Código:</th><td><%= curso.getCodigo() %></td></tr>
                <tr><th>Nombre:</th><td><%= curso.getNombre() %></td></tr>
                <tr><th>Créditos:</th><td><%= curso.getCreditos() %></td></tr>
                <tr><th>Docente Asignado:</th><td><%= docenteTexto %></td></tr>
            </table>
            <a class="btn" href="<%= cp %>/registrarCurso">Registrar otro curso</a>
        <% } %>
    </div>
</div>
</body>
</html>
