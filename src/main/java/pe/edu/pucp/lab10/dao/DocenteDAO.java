package pe.edu.pucp.lab10.dao;

import pe.edu.pucp.lab10.dto.DocenteDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;


public class DocenteDAO {

    public List<DocenteDTO> listar() {
        List<DocenteDTO> lista = new ArrayList<>();
        String sql = "SELECT id_docente, nombre, especialidad FROM docente ORDER BY id_docente";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public DocenteDTO buscarPorId(int idDocente) {
        String sql = "SELECT id_docente, nombre, especialidad FROM docente WHERE id_docente = ?";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idDocente);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapear(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private DocenteDTO mapear(ResultSet rs) throws SQLException {
        DocenteDTO d = new DocenteDTO();
        d.setIdDocente(rs.getInt("id_docente"));
        d.setNombre(rs.getString("nombre"));
        d.setEspecialidad(rs.getString("especialidad"));
        return d;
    }
}
