package com.ferreteria;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    static ArrayList<Producto> lista = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar";
        }

        if (accion.equals("listar")) {

            request.setAttribute("lista", lista);

            request.getRequestDispatcher("listar.jsp")
                    .forward(request, response);
        }

        if (accion.equals("eliminar")) {

            int id = Integer.parseInt(
                    request.getParameter("id")
            );

            lista.removeIf(p -> p.getId() == id);

            response.sendRedirect(
                    "ProductoServlet?accion=listar"
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("agregar")) {

            int id = lista.size() + 1;

            String nombre = request.getParameter("nombre");

            double precio = Double.parseDouble(
                    request.getParameter("precio")
            );

            int stock = Integer.parseInt(
                    request.getParameter("stock")
            );

            Producto p = new Producto(
                    id,
                    nombre,
                    precio,
                    stock
            );

            lista.add(p);

            response.sendRedirect(
                    "ProductoServlet?accion=listar"
            );
        }
    }
}