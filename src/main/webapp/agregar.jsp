<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Producto</title>
</head>
<body>

    <h1>Agregar Producto</h1>

    <form action="ProductoServlet" method="post">

        <input type="hidden" name="accion" value="agregar">

        Nombre:
        <input type="text" name="nombre">
        <br><br>

        Precio:
        <input type="text" name="precio">
        <br><br>

        Stock:
        <input type="text" name="stock">
        <br><br>

        <button type="submit">
            Guardar
        </button>

    </form>

    <br>

    <a href="index.jsp">
        Volver
    </a>

</body>
</html>