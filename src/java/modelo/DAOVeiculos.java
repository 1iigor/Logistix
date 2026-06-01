package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DAOVeiculos {

    public void salvar(
            String categoria,
            String modelo,
            String consumo)
            
            throws Exception {

        Connection con = Conexao.conectar();

        PreparedStatement st = con.prepareStatement(
        "INSERT INTO veiculos(categoria, modelo,consumo)VALUES(?,?,?)"
        );

       st.setString(1, categoria);
       st.setString(2, modelo);
       st.setDouble(3, Double.parseDouble(consumo));

        st.executeUpdate();

        st.close();
        con.close();
    }
}
