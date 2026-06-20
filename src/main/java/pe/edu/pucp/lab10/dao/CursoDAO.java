package pe.edu.pucp.lab10.dao;

import pe.edu.pucp.lab10.dto.CursoDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


public class CursoDAO {

    public boolean registrar(CursoDTO curso) {
        String sql = "INSERT INTO curso (codigo, nombre, creditos, id_docente) VALUES (?, ?, ?, ?)";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, curso.getCodigo());
            ps.setString(2, curso.getNombre());
            ps.setInt(3, curso.getCreditos());
            if (curso.getDocente() != null) {
                ps.setInt(4, curso.getDocente().getIdDocente());
            } else {
                ps.setNull(4, java.sql.Types.INTEGER);
            }

            int filas = ps.executeUpdate();
            if (filas > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        curso.setIdCurso(keys.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
