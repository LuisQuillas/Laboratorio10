package pe.edu.pucp.lab10.dto;


public class CursoDTO {

    private int idCurso;
    private String codigo;
    private String nombre;
    private int creditos;
    private DocenteDTO docente; // relación con docente

    // Constructor vacío
    public CursoDTO() {
    }

    // Constructor con parámetros
    public CursoDTO(int idCurso, String codigo, String nombre, int creditos, DocenteDTO docente) {
        this.idCurso = idCurso;
        this.codigo = codigo;
        this.nombre = nombre;
        this.creditos = creditos;
        this.docente = docente;
    }

    // Constructor con parámetros (sin id, para registrar)
    public CursoDTO(String codigo, String nombre, int creditos, DocenteDTO docente) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.creditos = creditos;
        this.docente = docente;
    }

    public int getIdCurso() {
        return idCurso;
    }

    public void setIdCurso(int idCurso) {
        this.idCurso = idCurso;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getCreditos() {
        return creditos;
    }

    public void setCreditos(int creditos) {
        this.creditos = creditos;
    }

    public DocenteDTO getDocente() {
        return docente;
    }

    public void setDocente(DocenteDTO docente) {
        this.docente = docente;
    }
}
