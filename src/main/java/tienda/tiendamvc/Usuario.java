package tienda.tiendamvc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Usuario {
	  public boolean login(String username, String password) {
	        boolean valido = false;
	        try {
	            Connection con = Conexion.getConnection();
	            PreparedStatement ps = con.prepareStatement("SELECT * FROM usuarios WHERE username=? AND password=?");
	            ps.setString(1, username);
	            ps.setString(2, password);
	            ResultSet rs = ps.executeQuery();
	            if (rs.next()) {
	                valido = true;
	            }
	            con.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return valido;
	    }

}
