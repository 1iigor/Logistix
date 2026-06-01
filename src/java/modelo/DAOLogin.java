package modelo;

import java.sql.*;

public class DAOLogin {

    public boolean validar(String email, String senha)
            throws Exception {

        Connection con = Conexao.conectar();

        PreparedStatement st = con.prepareStatement(
        "SELECT * FROM usuarios WHERE email=? AND senha=?");

        st.setString(1, email);
        st.setString(2, senha);

        ResultSet rs = st.executeQuery();

        return rs.next();
    }

public int buscarUsuario(String email, String senha)
        throws Exception {

    Connection con = Conexao.conectar();

    PreparedStatement st = con.prepareStatement(
    "SELECT id FROM usuarios WHERE email=? AND senha=?");

    st.setString(1, email);
    st.setString(2, senha);

    ResultSet rs = st.executeQuery();

    int id = 0;

    if(rs.next()){

        id = rs.getInt("id");
    }

    rs.close();
    st.close();
    con.close();

    return id;
}
}