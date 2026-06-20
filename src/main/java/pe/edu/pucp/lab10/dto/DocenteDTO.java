package pe.edu.pucp.lab10.dto;


public class DocenteDTO {

    private int idDocente;
    private String nombre;
    private String especialidad;

    // Constructor vacío
    public DocenteDTO() {
    }

    // Constructor con parámetros
    public DocenteDTO(int idDocente, String nombre, String especialidad) {
        this.idDocente = idDocente;
        this.nombre = nombre;
        this.especialidad = especialidad;
    }

    public int getIdDocente() {
        return idDocente;
    }

    public void setIdDocente(int idDocente) {
        this.idDocente = idDocente;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getEspecialidad() {
        return especialidad;
    }

    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }
}
