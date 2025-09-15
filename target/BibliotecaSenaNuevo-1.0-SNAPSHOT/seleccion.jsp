<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Menú Principal</title>
</head>
<body>
    <div class="container center-align">
        <div class="row">
            <div class="col s12 m6">
                <a href="MainController?accion=usuarios" class="btn-large teal option-btn">
                    <i class="material-icons">groups</i>Clientes
                </a>
                <a href="MainController?accion=empleados" class="btn-large teal option-btn">
                    <i class="material-icons">badge</i>Empleados
                </a>
                <a href="MainController?accion=libros" class="btn-large teal option-btn">
                    <i class="material-icons">library_books</i>Libros
                </a>
                <a href="MainController?accion=autores" class="btn-large teal option-btn">
                    <i class="material-icons">create</i>Autores
                </a>
                <a href="MainController?accion=prestamos" class="btn-large teal option-btn">
                    <i class="material-icons">assignment_return</i>Préstamos
                </a>
            </div>
            <div class="col s12 m6">
                <img src="img/logo-sena.png" alt="Logo SENA" class="responsive-img logo">
            </div>
        </div>
        <a href="login.jsp" class="btn-large teal footer-btn">
            <i class="material-icons left">logout</i>Salir
        </a>
    </div>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <script src="js/scripts.js"></script>
</body>
</html>