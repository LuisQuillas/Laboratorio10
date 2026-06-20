<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, pe.edu.pucp.lab10.dto.DocenteDTO" %>
<% String cp = request.getContextPath();
   List<DocenteDTO> docentes = (List<DocenteDTO>) request.getAttribute("docentes"); %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Curso</title>
    <link rel="stylesheet" href="<%= cp %>/css/style.css">
</head>
<body>
<div class="wrapper">
    <div class="card">
        <h1>Registro de Curso Nuevo</h1>
        <form method="post" action="<%= cp %>/registrarCurso">
            <div class="campo">
                <label for="codigo">Código:</label>
                <input type="text" id="codigo" name="codigo" placeholder="Ej: TEL131" required>
            </div>
            <div class="campo">
                <label for="nombre">Nombre:</label>
                <input type="text" id="nombre" name="nombre" placeholder="Ej: Ingeniería Web" required>
            </div>
            <div class="campo">
                <label for="creditos">Créditos:</label>
                <input type="number" id="creditos" name="creditos" min="1" placeholder="Ej: 4" required>
            </div>
            <div class="campo">
                <label for="idDocente">Docente:</label>
                <select id="idDocente" name="idDocente" required>
                    <% if (docentes != null) {
                         for (DocenteDTO d : docentes) { %>
                        <option value="<%= d.getIdDocente() %>">
                            <%= d.getIdDocente() %> - <%= d.getNombre() %>
                        </option>
                    <%   }
                       } %>
                </select>
            </div>
            <button type="submit" class="btn">Registrar Curso</button>
        </form>
    </div>
</div>
</body>
</html>

