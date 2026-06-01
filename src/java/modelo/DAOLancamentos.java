package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;

public class DAOLancamentos {

    public void salvar(String tipo,
String categoriaDespesa,
String tipoVeiculo,
String valor,
String km,
int usuarioId)
throws Exception {

    Connection con =
    Conexao.conectar();

    PreparedStatement st =
    con.prepareStatement(

    "INSERT INTO lancamentos(" +
    "tipo," +
    "categoria_despesa," +
    "tipo_veiculo," +
    "valor," +
    "km_rodado," +
    "data_lancamento," +
    "usuario_id" +
    ") VALUES(?,?,?,?,?,CURRENT_DATE(),?)"

    );

    st.setString(1, tipo);

    st.setString(2, categoriaDespesa);

    st.setString(3, tipoVeiculo);

    st.setDouble(4,
    Double.parseDouble(valor));

    st.setDouble(5,
    Double.parseDouble(km));

    st.setInt(6, usuarioId);

    st.executeUpdate();

    st.close();

    con.close();
}
}