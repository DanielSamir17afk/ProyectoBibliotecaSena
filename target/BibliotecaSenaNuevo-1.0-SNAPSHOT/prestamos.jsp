<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Gestión de Préstamos</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
  <link rel="stylesheet" href="css/styles.css">
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body>

  <div class="container">
    <div class="row">
      <div class="col s12 m4">
        <form action="MainController" method="post">
          <c:choose>
              <c:when test="${prestamoEditar != null}">
                  <input type="hidden" name="accion" value="actualizarPrestamo" />
                  <input type="hidden" name="idPrestamo" value="${prestamoEditar.idPrestamo}" />
              </c:when>
              <c:otherwise>
                  <input type="hidden" name="accion" value="guardarPrestamo" />
              </c:otherwise>
          </c:choose>
          <div class="input-field">
            <input id="idUsuario" name="idUsuario" type="text" value="${prestamoEditar.usuario.id}">
            <label for="idUsuario">ID del usuario</label>
          </div>
          <div class="input-field">
            <input id="idEmpleado" name="idEmpleado" type="text" value="${prestamoEditar.empleado.id}">
            <label for="idEmpleado">ID del empleado</label>
          </div>
          <div class="input-field">
            <input type="text" name="fechaPrestamo" class="datepicker" id="fechaPrestamo" value="${prestamoEditar.fechaPrestamo}" placeholder="Fecha de préstamo">
          </div>
          <div class="input-field">
            <input type="text" name="fechaDevolucion" class="datepicker" id="fechaDevolucion" value="${prestamoEditar.fechaDevolucion}" placeholder="Fecha de devolución">
          </div>
          <div class="input-field">
            <input id="estado" name="estado" type="text" value="${prestamoEditar.estado}">
            <label for="estado">Estado</label>
          </div>
          <button type="submit" class="btn waves-effect waves-light teal lighten-1">
            <c:if test="${prestamoEditar != null}">Actualizar</c:if>
            <c:if test="${prestamoEditar == null}">Agregar</c:if>
          </button>
        </form>
      </div>
      <div class="col s12 m8">
        <div class="input-field right-align">
          <input id="buscar" type="text" placeholder="Búsqueda">
        </div>
        <div class="table-container">
          <table class="highlight centered">
            <thead>
              <tr>
                <th>ID Préstamo</th>
                <th>ID Usuario</th>
                <th>ID Empleado</th>
                <th>Fecha préstamo</th>
                <th>Estado</th>
                <th>Fecha devolución</th>
                <th>Acciones</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="prestamo" items="${listaPrestamos}">
                <tr>
                  <td><c:out value="${prestamo.idPrestamo}" /></td>
                  <td><c:out value="${prestamo.usuario.id}" /></td>
                  <td><c:out value="${prestamo.empleado.id}" /></td>
                  <td><c:out value="${prestamo.fechaPrestamo}" /></td>
                  <td><c:out value="${prestamo.estado}" /></td>
                  <td><c:out value="${prestamo.fechaDevolucion}" /></td>
                  <td>
                    <a href="MainController?accion=editarprestamo&idPrestamo=${prestamo.idPrestamo}" class="btn-floating waves-effect waves-light blue">
                      <i class="material-icons">edit</i>
                    </a>
                    <a href="MainController?accion=eliminarprestamo&idPrestamo=${prestamo.idPrestamo}" class="btn-floating waves-effect waves-light red">
                      <i class="material-icons">delete</i>
                    </a>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

  <a href="seleccion.jsp" class="btn-large teal custom-btn exit-btn">
    <i class="material-icons left">logout</i>Salir
  </a>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
  <script src="js/scripts.js"></script>
</body>
</html>