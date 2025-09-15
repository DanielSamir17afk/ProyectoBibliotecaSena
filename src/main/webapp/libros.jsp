<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Gestión de Libros</title>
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
                        <c:when test="${libroEditar != null}">
                            <input type="hidden" name="accion" value="actualizarLibro" />
                            <input type="hidden" name="isbn" value="${libroEditar.isbn}" />
                        </c:when>
                        <c:otherwise>
                            <input type="hidden" name="accion" value="guardarLibro" />
                        </c:otherwise>
                    </c:choose>
                    <div class="input-field">
                        <input id="isbn" name="isbn" type="text" value="${libroEditar.isbn}">
                        <label for="isbn">ISBN</label>
                    </div>
                    <div class="input-field">
                        <input id="titulo" name="titulo" type="text" value="${libroEditar.titulo}">
                        <label for="titulo">Título</label>
                    </div>
                    <div class="input-field">
                        <input id="idAutor" name="idAutor" type="text" value="${libroEditar.autor.id}">
                        <label for="idAutor">ID del autor</label>
                    </div>
                    <div class="input-field">
                        <input id="editorial" name="editorial" type="text" value="${libroEditar.editorial}">
                        <label for="editorial">Editorial</label>
                    </div>
                    <div class="input-field">
                        <input id="copias" name="copias" type="text" value="${libroEditar.copias}">
                        <label for="copias">Copias</label>
                    </div>
                    <div class="input-field">
                        <input id="estado" name="estado" type="text" value="${libroEditar.estado}">
                        <label for="estado">Estado</label>
                    </div>
                    <button type="submit" class="btn waves-effect waves-light teal lighten-1">
                        <c:if test="${libroEditar != null}">Actualizar</c:if>
                        <c:if test="${libroEditar == null}">Agregar</c:if>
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
                                <th>ISBN</th>
                                <th>Título</th>
                                <th>ID Autor</th>
                                <th>Editorial</th>
                                <th>Copias</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="libro" items="${listaLibros}">
                                <tr>
                                    <td><c:out value="${libro.isbn}" /></td>
                                    <td><c:out value="${libro.titulo}" /></td>
                                    <td><c:out value="${libro.autor.id}" /></td>
                                    <td><c:out value="${libro.editorial}" /></td>
                                    <td><c:out value="${libro.copias}" /></td>
                                    <td><c:out value="${libro.estado}" /></td>
                                    <td>
                                        <a href="MainController?accion=editarlibro&isbn=${libro.isbn}" class="btn-floating waves-effect waves-light blue">
                                            <i class="material-icons">edit</i>
                                        </a>
                                        <a href="MainController?accion=eliminarlibro&isbn=${libro.isbn}" class="btn-floating waves-effect waves-light red">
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