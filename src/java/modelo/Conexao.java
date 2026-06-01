package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {

    public static Connection conectar()
            throws ClassNotFoundException, SQLException {

        Class.forName("com.mysql.cj.jdbc.Driver");

        String url = "jdbc:mysql://localhost:????/logistix"
                   + "?useUnicode=true"
                   + "&characterEncoding=UTF-8"
                   + "&useSSL=false"
                   + "&serverTimezone=America/Sao_Paulo";
        
        String usuario = "?????";
        String senha = "???????";

        return DriverManager.getConnection(url, usuario, senha);
    }
}