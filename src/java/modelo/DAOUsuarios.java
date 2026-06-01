package modelo;

import java.sql.*;

public class DAOUsuarios {

    public void salvar(String nome, String email,
    String senha, String categoria) throws Exception {

        Connection con = Conexao.conectar();

        PreparedStatement st = con.prepareStatement(
        "INSERT INTO usuarios(nome,email,senha,categoria) VALUES(?,?,?,?)");

        st.setString(1, nome);
        st.setString(2, email);
        st.setString(3, senha);
        st.setString(4, categoria);

        st.executeUpdate();
    }
}