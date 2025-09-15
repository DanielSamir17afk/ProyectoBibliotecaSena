<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Gestión de Autores</title>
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
              <c:when test="${autorEditar != null}">
                  <input type="hidden" name="accion" value="actualizarAutor" />
                  <input type="hidden" name="id" value="${autorEditar.id}" />
              </c:when>
              <c:otherwise>
                  <input type="hidden" name="accion" value="guardarAutor" />
              </c:otherwise>
          </c:choose>
          <div class="input-field">
            <input id="nombre" name="nombre" type="text" value="${autorEditar.nombre}">
            <label for="nombre">Nombre</label>
          </div>
          <div class="input-field">
            <input type="text" name="fechaNacimiento" class="datepicker" id="fechaNacimiento" value="${autorEditar.fechaNacimiento}" placeholder="Fecha de nacimiento">
          </div>
          <div class="input-field">
            <input id="nacionalidad" name="nacionalidad" type="text" value="${autorEditar.nacionalidad}">
            <label for="nacionalidad">Nacionalidad</label>
          </div>
          <div class="input-field">
            <textarea id="biografia" name="biografia" class="materialize-textarea">${autorEditar.biografia}</textarea>
            <label for="biografia">Biografía</label>
          </div>
          <button type="submit" class="btn waves-effect waves-light teal lighten-1">
            <c:if test="${autorEditar != null}">Actualizar</c:if>
            <c:if test="${autorEditar == null}">Agregar</c:if>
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
                <th>Fecha de nacimiento</th>
                <th>Nacionalidad</th>
                <th>Biografía</th>
                <th>Acciones</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="autor" items="${listaAutores}">
                <tr>
                  <td><c:out value="${autor.id}" /></td>
                  <td><c:out value="${autor.nombre}" /></td>
                  <td><c:out value="${autor.fechaNacimiento}" /></td>
                  <td><c:out value="${autor.nacionalidad}" /></td>
                  <td><c:out value="${autor.biografia}" /></td>
                  <td>
                    <a href="MainController?accion=editarautor&id=${autor.id}" class="btn-floating waves-effect waves-light blue">
                      <i class="material-icons">edit</i>
                    </a>
                    <a href="MainController?accion=eliminarautor&id=${autor.id}" class="btn-floating waves-effect waves-light red">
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