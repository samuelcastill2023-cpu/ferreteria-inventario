<%@page import="java.util.ArrayList"%>
<%@page import="com.ferreteria.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Productos</title>
</head>
<body>

<h1>Lista de Productos</h1>

<table border="1">

<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Precio</th>
    <th>Stock</th>
    <th>Acciones</th>
</tr>

<%
ArrayList<Producto> lista =
(ArrayList<Producto>) request.getAttribute("lista");

for(Producto p : lista){
%>

<tr>

<td><%= p.getId() %></td>
<td><%= p.getNombre() %></td>
<td><%= p.getPrecio() %></td>
<td><%= p.getStock() %></td>

<td>

<a href="ProductoServlet?accion=eliminar&id=<%= p.getId() %>">
Eliminar
</a>

</td>

</tr>

<%
}
%>

</table>

<br>

<a href="index.jsp">
Volver
</a>

</body>
</html>