<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Agregar Producto</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
<h4>Agregar nuevo producto</h4>
<form action="guardar" method="post" class="mt-3">
  <input type="text" name="nombre" class="form-control mb-3" placeholder="Nombre" required>
  <textarea name="descripcion" class="form-control mb-3" placeholder="Descripción"></textarea>
  <input type="number" step="0.01" name="precio" class="form-control mb-3" placeholder="Precio" required>
  <button type="submit" class="btn btn-success">Guardar</button>
  <a href="dashboard" class="btn btn-secondary">Volver</a>
</form>
</body>
</html>
S