<%@ page import="java.util.*, model.Producto" %>
<%
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
<h3>Bienvenido, <%= usuario %></h3>
<a href="login.jsp" class="btn btn-danger float-end">Cerrar sesión</a>
<h4 class="mt-4">Lista de Productos</h4>
<a href="agregar" class="btn btn-success mb-3">Agregar Producto</a>

<table class="table table-striped">
  <thead>
    <tr>
      <th>ID</th>
      <th>Nombre</th>
      <th>Descripción</th>
      <th>Precio</th>
    </tr>
  </thead>
  <tbody>
    <%
      if (productos != null) {
          for (Producto p : productos) {
    %>
      <tr>
        <td><%= p.getId() %></td>
        <td><%= p.getNombre() %></td>
        <td><%= p.getDescripcion() %></td>
        <td>$<%= p.getPrecio() %></td>
      </tr>
    <%
          }
      }
    %>
  </tbody>
</table>
</body>
</html>
