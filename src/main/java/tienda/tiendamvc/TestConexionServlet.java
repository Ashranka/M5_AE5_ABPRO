package tienda.tiendamvc;

import tienda.tiendamvc.config.DatabaseConnection;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/test-conexion")
public class TestConexionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<head><title>Test Conexion</title></head>");
        out.println("<body>");
        out.println("<h1>Test de Conexion a MySQL</h1>");

        try {
            Connection conn = DatabaseConnection.getConnection();

            if (conn != null) {
                out.println("<p style='color: green;'>CONEXION EXITOSA!</p>");
                out.println("<p>La conexion a la base de datos funciona correctamente.</p>");
                conn.close();
            } else {
                out.println("<p style='color: red;'>ERROR: Conexion nula</p>");
            }

        } catch (Exception e) {
            out.println("<p style='color: red;'>ERROR: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }

        out.println("</body>");
        out.println("</html>");
        out.close();
    }
}