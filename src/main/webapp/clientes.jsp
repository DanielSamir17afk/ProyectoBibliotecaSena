<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>

<head>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link type="text/css" rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" media="screen,projection" />
    <link rel="stylesheet" href="css/styles.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Gestión de Clientes</title>
</head>

<body>
    <div class="container">
        <div class="row">
            <div class="col s12 m4">
                <form action="MainController" method="post">
                    <c:choose>
                        <c:when test="${usuarioEditar != null}">
                            <input type="hidden" name="accion" value="actualizarUsuario" />
                            <input type="hidden" name="id" value="${usuarioEditar.id}" />
                        </c:when>
                        <c:otherwise>
                            <input type="hidden" name="accion" value="guardarUsuario" />
                        </c:otherwise>
                    </c:choose>
                    <div class="input-field">
                        <input id="nombre" name="nombre" type="text" value="${usuarioEditar.nombre}">
                        <label for="nombre">Nombre</label>
                    </div>
                    <div class="input-field">
                        <input id="telefono" name="telefono" type="text" value="${usuarioEditar.telefono}">
                        <label for="telefono">Teléfono</label>
                    </div>
                    <div class="input-field">
                        <input id="direccion" name="direccion" type="text" value="${usuarioEditar.direccion}">
                        <label for="direccion">Dirección</label>
                    </div>
                    <div class="input-field">
                        <input id="email" name="email" type="email" value="${usuarioEditar.email}">
                        <label for="email">Email</label>
                    </div>
                    <div class="input-field">
                        <input type="text" name="fechaRegistro" class="datepicker" id="fechaRegistro" value="${usuarioEditar.fechaRegistro}" placeholder="Fecha de registro">
                    </div>
                    <button type="submit" class="btn waves-effect waves-light teal lighten-1">
                        <c:if test="${usuarioEditar != null}">Actualizar</c:if>
                        <c:if test="${usuarioEditar == null}">Agregar</c:if>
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
                                <th>Teléfono</th>
                                <th>Dirección</th>
                                <th>Email</th>
                                <th>Fecha de registro</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="usuario" items="${listaUsuarios}">
                                <tr>
                                    <td><c:out value="${usuario.id}" /></td>
                                    <td><c:out value="${usuario.nombre}" /></td>
                                    <td><c:out value="${usuario.telefono}" /></td>
                                    <td><c:out value="${usuario.direccion}" /></td>
                                    <td><c:out value="${usuario.email}" /></td>
                                    <td><c:out value="${usuario.fechaRegistro}" /></td>
                                    <td>
                                        <a href="MainController?accion=editarusuario&id=${usuario.id}" class="btn-floating waves-effect waves-light blue">
                                            <i class="material-icons">edit</i>
                                        </a>
                                        <a href="MainController?accion=eliminarusuario&id=${usuario.id}" class="btn-floating waves-effect waves-light red">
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