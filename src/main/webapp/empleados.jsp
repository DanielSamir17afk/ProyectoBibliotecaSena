<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Gestión de Empleados</title>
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
              <c:when test="${empleadoEditar != null}">
                  <input type="hidden" name="accion" value="actualizarEmpleado" />
                  <input type="hidden" name="id" value="${empleadoEditar.id}" />
              </c:when>
              <c:otherwise>
                  <input type="hidden" name="accion" value="guardarEmpleado" />
              </c:otherwise>
          </c:choose>
          <div class="input-field">
            <input id="nombre" name="nombre" type="text" value="${empleadoEditar.nombre}">
            <label for="nombre">Nombre</label>
          </div>
          <div class="input-field">
            <input type="text" name="fecha" class="datepicker" id="fecha" value="${empleadoEditar.fechaContratacion}" placeholder="Fecha de contratación">
          </div>
          <button type="submit" class="btn waves-effect waves-light teal lighten-1">
            <c:if test="${empleadoEditar != null}">Actualizar</c:if>
            <c:if test="${empleadoEditar == null}">Agregar</c:if>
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
                <th>ID</th>
                <th>Nombre</th>
                <th>Fecha de contratación</th>
                <th>Acciones</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="empleado" items="${listaEmpleados}">
                <tr>
                  <td><c:out value="${empleado.id}" /></td>
                  <td><c:out value="${empleado.nombre}" /></td>
                  <td><c:out value="${empleado.fechaContratacion}" /></td>
                  <td>
                    <a href="MainController?accion=editarempleado&id=${empleado.id}" class="btn-floating waves-effect waves-light blue">
                      <i class="material-icons">edit</i>
                    </a>
                    <a href="MainController?accion=eliminarempleado&id=${empleado.id}" class="btn-floating waves-effect waves-light red">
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