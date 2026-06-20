package pe.edu.pucp.lab10.controller;

import pe.edu.pucp.lab10.dao.CursoDAO;
import pe.edu.pucp.lab10.dao.DocenteDAO;
import pe.edu.pucp.lab10.dto.CursoDTO;
import pe.edu.pucp.lab10.dto.DocenteDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/registrarCurso")
public class CursoServlet extends HttpServlet {

    private final CursoDAO cursoDAO = new CursoDAO();
    private final DocenteDAO docenteDAO = new DocenteDAO();


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<DocenteDTO> docentes = docenteDAO.listar();
        request.setAttribute("docentes", docentes);
        request.getRequestDispatcher("/WEB-INF/jsp/formulario.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // a. Recuperar los parámetros enviados desde el formulario JSP
        String codigo = request.getParameter("codigo");
        String nombre = request.getParameter("nombre");
        int creditos = parseInt(request.getParameter("creditos"));
        int idDocente = parseInt(request.getParameter("idDocente"));

        // b. Crear instancias de los DTOs y asignar la información recogida
        DocenteDTO docente = docenteDAO.buscarPorId(idDocente);
        CursoDTO curso = new CursoDTO(codigo, nombre, creditos, docente);

        // c. Invocar el método registrar del CursoDAO
        cursoDAO.registrar(curso);

        // d. Almacenar el CursoDTO completo con request.setAttribute()
        request.setAttribute("curso", curso);

        // e. Realizar un forward hacia resultado.jsp
        request.getRequestDispatcher("/WEB-INF/jsp/resultado.jsp").forward(request, response);
    }

    private int parseInt(String valor) {
        try {
            return Integer.parseInt(valor);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
