<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="tienda.tiendamvc.models.Producto" %>
<%
    Producto producto = (Producto) request.getAttribute("producto");
    if (producto == null) {
        response.sendRedirect("dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Producto</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
<div class="container">
    <h4>Editar Producto</h4>
    <form action="actualizar" method="post" class="mt-3">
        <input type="hidden" name="id" value="<%= producto.getId() %>">

        <div class="mb-3">
            <label class="form-label">Nombre</label>
            <input type="text" name="nombre" class="form-control" value="<%= producto.getNombre() %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Descripción</label>
            <textarea name="descripcion" class="form-control" rows="3"><%= producto.getDescripcion() != null ? producto.getDescripcion() : "" %></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Precio</label>
            <input type="number" step="0.01" name="precio" class="form-control" value="<%= producto.getPrecio() %>" required>
        </div>

        <button type="submit" class="btn btn-primary">Actualizar</button>
        <a href="dashboard" class="btn btn-secondary">Cancelar</a>
    </form>
</div>
</body>
</html>