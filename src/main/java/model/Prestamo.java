package model;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

@Entity
public class Prestamo implements Serializable {
    
    @Id
    private int idPrestamo;
    
    @ManyToOne
    private Usuario usuario;
    
    @ManyToOne
    private Empleado empleado;
    
    @Temporal(TemporalType.DATE)
    private Date fechaPrestamo;
    
    private String estado;
    
    @Temporal(TemporalType.DATE)
    private Date fechaDevolucion;

    public Prestamo() {
    }

    public Prestamo(int idPrestamo, Usuario usuario, Empleado empleado, Date fechaPrestamo, String estado, Date fechaDevolucion) {
        this.idPrestamo = idPrestamo;
        this.usuario = usuario;
        this.empleado = empleado;
        this.fechaPrestamo = fechaPrestamo;
        this.estado = estado;
        this.fechaDevolucion = fechaDevolucion;
    }

    public int getIdPrestamo() {
        return idPrestamo;
    }

    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

    public Empleado getEmpleado() {
        return empleado;
    }

    public void setEmpleado(Empleado empleado) {
        this.empleado = empleado;
    }

    public Date getFechaPrestamo() {
        return fechaPrestamo;
    }

    public void setFechaPrestamo(Date fechaPrestamo) {
        this.fechaPrestamo = fechaPrestamo;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Date getFechaDevolucion() {
        return fechaDevolucion;
    }

    public void setFechaDevolucion(Date fechaDevolucion) {
        this.fechaDevolucion = fechaDevolucion;
    }
}
