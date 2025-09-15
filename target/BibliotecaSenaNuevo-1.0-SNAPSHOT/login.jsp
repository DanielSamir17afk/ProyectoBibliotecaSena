<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link type="text/css" rel="stylesheet" href="css/materialize.css"  media="screen,projection"/>
    <link rel="stylesheet" href="css/styles.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Login Sistema de Gestion de Bibliotecas</title>
</head>
<body>
  <div class="container login-container">
    <div class="row">
      <div class="col s12 m6 hide-on-small-only">
        <img src="img/img-login.png" alt="Login Ilustración" class="responsive-img">
      </div>
      <div class="col s12 m6">
        <div class="login-card">
          <h5 class="center-align">Inicio de sesión</h5>
          <form>
            <div class="input-field">
              <i class="material-icons prefix">person</i>
              <input id="usuario" type="text">
              <label for="usuario">Usuario</label>
            </div>
            <div class="input-field">
              <i class="material-icons prefix">lock</i>
              <input id="password" type="password">
              <label for="password">Contraseña</label>
            </div>
            <div class="center-align">
              <a href="seleccion.jsp" class="btn teal login-btn">Ingresar</a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
    <script type="text/javascript" src="js/materialize.js"></script>
    <script src="js/scripts.js"></script>
</body>
</html>