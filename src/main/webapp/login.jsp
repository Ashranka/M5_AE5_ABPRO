<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex justify-content-center align-items-center vh-100 bg-light">

<form action="login" method="post" class="p-4 bg-white shadow rounded" style="width: 300px;">
  <h4 class="text-center mb-3">Iniciar sesión</h4>
  <input type="text" name="username" class="form-control mb-3" placeholder="Usuario" required>
  <input type="password" name="password" class="form-control mb-3" placeholder="Contraseña" required>
  <button type="submit" class="btn btn-primary w-100">Entrar</button>

  <div class="text-danger mt-2 text-center">
    ${error != null ? error : ""}
  </div>
</form>

</body>
</html>