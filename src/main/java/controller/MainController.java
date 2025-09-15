package controller;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.GenericDAO;
import model.Autor;
import model.Empleado;
import model.Libro;
import model.Prestamo;
import model.Usuario;

@WebServlet("/MainController")
public class MainController extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String DATE_FORMAT = "yyyy-MM-dd";
    private final SimpleDateFormat dateFormat = new SimpleDateFormat(DATE_FORMAT);

    public MainController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        String irA = "seleccion.jsp";

        GenericDAO<Autor> autorDAO = new GenericDAO<>();
        GenericDAO<Empleado> empleadoDAO = new GenericDAO<>();
        GenericDAO<Libro> libroDAO = new GenericDAO<>();
        GenericDAO<Prestamo> prestamoDAO = new GenericDAO<>();
        GenericDAO<Usuario> usuarioDAO = new GenericDAO<>();

        if (accion != null) {
            switch (accion.toLowerCase()) {
                case "usuarios":
                    List<Usuario> usuarios = usuarioDAO.findAll(Usuario.class);
                    request.setAttribute("listaUsuarios", usuarios);
                    irA = "clientes.jsp";
                    break;
                case "empleados":
                    List<Empleado> empleados = empleadoDAO.findAll(Empleado.class);
                    request.setAttribute("listaEmpleados", empleados);
                    irA = "empleados.jsp";
                    break;
                case "libros":
                    List<Libro> libros = libroDAO.findAll(Libro.class);
                    request.setAttribute("listaLibros", libros);
                    irA = "libros.jsp";
                    break;
                case "autores":
                    List<Autor> autores = autorDAO.findAll(Autor.class);
                    request.setAttribute("listaAutores", autores);
                    irA = "autores.jsp";
                    break;
                case "prestamos":
                    List<Prestamo> prestamos = prestamoDAO.findAll(Prestamo.class);
                    request.setAttribute("listaPrestamos", prestamos);
                    irA = "prestamos.jsp";
                    break;

                // Acciones para EDITAR
                case "editarusuario":
                    Usuario usuarioEditar = usuarioDAO.findById(Usuario.class, Integer.parseInt(request.getParameter("id")));
                    request.setAttribute("usuarioEditar", usuarioEditar);
                    irA = "clientes.jsp";
                    break;
                case "editarempleado":
                    Empleado empleadoEditar = empleadoDAO.findById(Empleado.class, Integer.parseInt(request.getParameter("id")));
                    request.setAttribute("empleadoEditar", empleadoEditar);
                    irA = "empleados.jsp";
                    break;
                case "editarautor":
                    Autor autorEditar = autorDAO.findById(Autor.class, Integer.parseInt(request.getParameter("id")));
                    request.setAttribute("autorEditar", autorEditar);
                    irA = "autores.jsp";
                    break;
                case "editarlibro":
                    Libro libroEditar = libroDAO.findById(Libro.class, request.getParameter("isbn"));
                    request.setAttribute("libroEditar", libroEditar);
                    irA = "libros.jsp";
                    break;
                case "editarprestamo":
                    Prestamo prestamoEditar = prestamoDAO.findById(Prestamo.class, Integer.parseInt(request.getParameter("idPrestamo")));
                    request.setAttribute("prestamoEditar", prestamoEditar);
                    irA = "prestamos.jsp";
                    break;

                // Acciones para ELIMINAR
                case "eliminarusuario":
                    Usuario usuarioEliminar = new Usuario();
                    usuarioEliminar.setId(Integer.parseInt(request.getParameter("id")));
                    usuarioDAO.delete(usuarioEliminar);
                    irA = "clientes.jsp";
                    break;
                case "eliminarempleado":
                    Empleado empleadoEliminar = new Empleado();
                    empleadoEliminar.setId(Integer.parseInt(request.getParameter("id")));
                    empleadoDAO.delete(empleadoEliminar);
                    irA = "empleados.jsp";
                    break;
                case "eliminarautor":
                    Autor autorEliminar = new Autor();
                    autorEliminar.setId(Integer.parseInt(request.getParameter("id")));
                    autorDAO.delete(autorEliminar);
                    irA = "autores.jsp";
                    break;
                case "eliminarlibro":
                    Libro libroEliminar = new Libro();
                    libroEliminar.setIsbn(request.getParameter("isbn"));
                    libroDAO.delete(libroEliminar);
                    irA = "libros.jsp";
                    break;
                case "eliminarprestamo":
                    Prestamo prestamoEliminar = new Prestamo();
                    prestamoEliminar.setIdPrestamo(Integer.parseInt(request.getParameter("idPrestamo")));
                    prestamoDAO.delete(prestamoEliminar);
                    irA = "prestamos.jsp";
                    break;
                default:
                    irA = "seleccion.jsp";
                    break;
            }
        }

        if (irA.endsWith(".jsp")) {
            getServletContext().getRequestDispatcher("/" + irA).forward(request, response);
        } else {
            response.sendRedirect(irA);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        GenericDAO<Autor> autorDAO = new GenericDAO<>();
        GenericDAO<Empleado> empleadoDAO = new GenericDAO<>();
        GenericDAO<Libro> libroDAO = new GenericDAO<>();
        GenericDAO<Prestamo> prestamoDAO = new GenericDAO<>();
        GenericDAO<Usuario> usuarioDAO = new GenericDAO<>();

        if (accion != null) {
            try {
                switch (accion.toLowerCase()) {
                    case "guardarusuario":
                        Usuario usuario = new Usuario();
                        usuario.setNombre(request.getParameter("nombre"));
                        usuario.setTelefono(request.getParameter("telefono"));
                        usuario.setDireccion(request.getParameter("direccion"));
                        usuario.setEmail(request.getParameter("email"));
                        if (request.getParameter("fechaRegistro") != null && !request.getParameter("fechaRegistro").isEmpty()) {
                            usuario.setFechaRegistro(dateFormat.parse(request.getParameter("fechaRegistro")));
                        }
                        usuarioDAO.create(usuario);
                        break;
                    case "actualizarusuario":
                        Usuario usuarioActualizar = usuarioDAO.findById(Usuario.class, Integer.parseInt(request.getParameter("id")));
                        usuarioActualizar.setNombre(request.getParameter("nombre"));
                        usuarioActualizar.setTelefono(request.getParameter("telefono"));
                        usuarioActualizar.setDireccion(request.getParameter("direccion"));
                        usuarioActualizar.setEmail(request.getParameter("email"));
                        if (request.getParameter("fechaRegistro") != null && !request.getParameter("fechaRegistro").isEmpty()) {
                            usuarioActualizar.setFechaRegistro(dateFormat.parse(request.getParameter("fechaRegistro")));
                        }
                        usuarioDAO.update(usuarioActualizar);
                        break;
                    case "guardarempleado":
                        Empleado empleado = new Empleado();
                        empleado.setNombre(request.getParameter("nombre"));
                        if (request.getParameter("fecha") != null && !request.getParameter("fecha").isEmpty()) {
                            empleado.setFechaContratacion(dateFormat.parse(request.getParameter("fecha")));
                        }
                        empleadoDAO.create(empleado);
                        break;
                    case "actualizarempleado":
                        Empleado empleadoActualizar = empleadoDAO.findById(Empleado.class, Integer.parseInt(request.getParameter("id")));
                        empleadoActualizar.setNombre(request.getParameter("nombre"));
                        if (request.getParameter("fecha") != null && !request.getParameter("fecha").isEmpty()) {
                            empleadoActualizar.setFechaContratacion(dateFormat.parse(request.getParameter("fecha")));
                        }
                        empleadoDAO.update(empleadoActualizar);
                        break;
                    case "guardarautor":
                        Autor autor = new Autor();
                        autor.setNombre(request.getParameter("nombre"));
                        if (request.getParameter("fechaNacimiento") != null && !request.getParameter("fechaNacimiento").isEmpty()) {
                            autor.setFechaNacimiento(dateFormat.parse(request.getParameter("fechaNacimiento")));
                        }
                        autor.setNacionalidad(request.getParameter("nacionalidad"));
                        autor.setBiografia(request.getParameter("biografia"));
                        autorDAO.create(autor);
                        break;
                    case "actualizarautor":
                        Autor autorActualizar = autorDAO.findById(Autor.class, Integer.parseInt(request.getParameter("id")));
                        autorActualizar.setNombre(request.getParameter("nombre"));
                        if (request.getParameter("fechaNacimiento") != null && !request.getParameter("fechaNacimiento").isEmpty()) {
                            autorActualizar.setFechaNacimiento(dateFormat.parse(request.getParameter("fechaNacimiento")));
                        }
                        autorActualizar.setNacionalidad(request.getParameter("nacionalidad"));
                        autorActualizar.setBiografia(request.getParameter("biografia"));
                        autorDAO.update(autorActualizar);
                        break;
                    case "guardarlibro":
                        Libro libro = new Libro();
                        libro.setIsbn(request.getParameter("isbn"));
                        libro.setTitulo(request.getParameter("titulo"));
                        libro.setEditorial(request.getParameter("editorial"));
                        libro.setCopias(Integer.parseInt(request.getParameter("copias")));
                        libro.setEstado(request.getParameter("estado"));
                        Autor autorLibro = autorDAO.findById(Autor.class, Integer.parseInt(request.getParameter("idAutor")));
                        libro.setAutor(autorLibro);
                        libroDAO.create(libro);
                        break;
                    case "actualizarlibro":
                        Libro libroActualizar = libroDAO.findById(Libro.class, request.getParameter("isbn"));
                        libroActualizar.setTitulo(request.getParameter("titulo"));
                        libroActualizar.setEditorial(request.getParameter("editorial"));
                        libroActualizar.setCopias(Integer.parseInt(request.getParameter("copias")));
                        libroActualizar.setEstado(request.getParameter("estado"));
                        Autor autorActualizarLibro = autorDAO.findById(Autor.class, Integer.parseInt(request.getParameter("idAutor")));
                        libroActualizar.setAutor(autorActualizarLibro);
                        libroDAO.update(libroActualizar);
                        break;
                    case "guardarprestamo":
                        Prestamo prestamo = new Prestamo();
                        prestamo.setEstado(request.getParameter("estado"));
                        if (request.getParameter("fechaPrestamo") != null && !request.getParameter("fechaPrestamo").isEmpty()) {
                            prestamo.setFechaPrestamo(dateFormat.parse(request.getParameter("fechaPrestamo")));
                        }
                        if (request.getParameter("fechaDevolucion") != null && !request.getParameter("fechaDevolucion").isEmpty()) {
                            prestamo.setFechaDevolucion(dateFormat.parse(request.getParameter("fechaDevolucion")));
                        }
                        Usuario usuarioPrestamo = usuarioDAO.findById(Usuario.class, Integer.parseInt(request.getParameter("idUsuario")));
                        Empleado empleadoPrestamo = empleadoDAO.findById(Empleado.class, Integer.parseInt(request.getParameter("idEmpleado")));
                        prestamo.setUsuario(usuarioPrestamo);
                        prestamo.setEmpleado(empleadoPrestamo);
                        prestamoDAO.create(prestamo);
                        break;
                    case "actualizarprestamo":
                        Prestamo prestamoActualizar = prestamoDAO.findById(Prestamo.class, Integer.parseInt(request.getParameter("idPrestamo")));
                        prestamoActualizar.setEstado(request.getParameter("estado"));
                        if (request.getParameter("fechaPrestamo") != null && !request.getParameter("fechaPrestamo").isEmpty()) {
                            prestamoActualizar.setFechaPrestamo(dateFormat.parse(request.getParameter("fechaPrestamo")));
                        }
                        if (request.getParameter("fechaDevolucion") != null && !request.getParameter("fechaDevolucion").isEmpty()) {
                            prestamoActualizar.setFechaDevolucion(dateFormat.parse(request.getParameter("fechaDevolucion")));
                        }
                        Usuario usuarioActualizarPrestamo = usuarioDAO.findById(Usuario.class, Integer.parseInt(request.getParameter("idUsuario")));
                        Empleado empleadoActualizarPrestamo = empleadoDAO.findById(Empleado.class, Integer.parseInt(request.getParameter("idEmpleado")));
                        prestamoActualizar.setUsuario(usuarioActualizarPrestamo);
                        prestamoActualizar.setEmpleado(empleadoActualizarPrestamo);
                        prestamoDAO.update(prestamoActualizar);
                        break;
                    default:
                        break;
                }
            } catch (NumberFormatException | ParseException e) {
                e.printStackTrace();
            }
        }
        doGet(request, response);
    }
}