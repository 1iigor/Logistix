package modelo;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;

public class DAOAnalytics {

    // ── Receitas do mês atual ─────────────────────────────────────────────
    public double receitasMes(int usuarioId) throws Exception {
        Connection con = Conexao.conectar();
        PreparedStatement st = con.prepareStatement(
            "SELECT COALESCE(SUM(valor), 0) AS total FROM lancamentos " +
            "WHERE tipo='Receita' " +
            "AND MONTH(data_lancamento) = MONTH(CURRENT_DATE()) " +
            "AND YEAR(data_lancamento)  = YEAR(CURRENT_DATE())  " +
            "AND usuario_id = ?"
        );
        st.setInt(1, usuarioId);
        ResultSet rs = st.executeQuery();
        double total = rs.next() ? rs.getDouble("total") : 0;
        rs.close(); st.close(); con.close();
        return total;
    }

    // ── Despesas do mês atual ─────────────────────────────────────────────
    public double despesasMes(int usuarioId) throws Exception {
        Connection con = Conexao.conectar();
        PreparedStatement st = con.prepareStatement(
            "SELECT COALESCE(SUM(valor), 0) AS total FROM lancamentos " +
            "WHERE tipo='Despesa' " +
            "AND MONTH(data_lancamento) = MONTH(CURRENT_DATE()) " +
            "AND YEAR(data_lancamento)  = YEAR(CURRENT_DATE())  " +
            "AND usuario_id = ?"
        );
        st.setInt(1, usuarioId);
        ResultSet rs = st.executeQuery();
        double total = rs.next() ? rs.getDouble("total") : 0;
        rs.close(); st.close(); con.close();
        return total;
    }

    // ── KM total rodado no mês ────────────────────────────────────────────
    public double kmMes(int usuarioId) throws Exception {
        Connection con = Conexao.conectar();
        PreparedStatement st = con.prepareStatement(
            "SELECT COALESCE(SUM(km_rodado), 0) AS total FROM lancamentos " +
            "WHERE tipo='Receita' " +
            "AND MONTH(data_lancamento) = MONTH(CURRENT_DATE()) " +
            "AND YEAR(data_lancamento)  = YEAR(CURRENT_DATE())  " +
            "AND usuario_id = ?"
        );
        st.setInt(1, usuarioId);
        ResultSet rs = st.executeQuery();
        double total = rs.next() ? rs.getDouble("total") : 0;
        rs.close(); st.close(); con.close();
        return total;
    }

    // ── Custo por KM rodado (despesas / km) ──────────────────────────────
    public double custoPorKm(int usuarioId) throws Exception {
        double despesas = despesasMes(usuarioId);
        double km       = kmMes(usuarioId);
        return (km > 0) ? despesas / km : 0;
    }

    // ── Receita por KM rodado ─────────────────────────────────────────────
    public double receitaPorKm(int usuarioId) throws Exception {
        double receitas = receitasMes(usuarioId);
        double km       = kmMes(usuarioId);
        return (km > 0) ? receitas / km : 0;
    }

    // ── Despesas por categoria (Gasolina / Manutenção / Seguro) ──────────
    public HashMap<String, Double> despesasPorCategoria(int usuarioId) throws Exception {
        HashMap<String, Double> mapa = new HashMap<>();
        Connection con = Conexao.conectar();
        PreparedStatement st = con.prepareStatement(
            "SELECT categoria_despesa, COALESCE(SUM(valor), 0) AS total " +
            "FROM lancamentos " +
            "WHERE tipo='Despesa' " +
            "AND MONTH(data_lancamento) = MONTH(CURRENT_DATE()) " +
            "AND YEAR(data_lancamento)  = YEAR(CURRENT_DATE())  " +
            "AND usuario_id = ? " +
            "GROUP BY categoria_despesa"
        );
        st.setInt(1, usuarioId);
        ResultSet rs = st.executeQuery();
        while (rs.next()) {
            mapa.put(rs.getString("categoria_despesa"), rs.getDouble("total"));
        }
        rs.close(); st.close(); con.close();
        return mapa;
    }

    // ── Evolução mensal: últimos 6 meses (receitas e despesas) ───────────
    public ArrayList<double[]> evolucaoMensal(int usuarioId) throws Exception {
        ArrayList<double[]> lista = new ArrayList<>();
        Connection con = Conexao.conectar();
        PreparedStatement st = con.prepareStatement(
            "SELECT " +
            "  DATE_FORMAT(data_lancamento, '%Y-%m') AS mes, " +
            "  COALESCE(SUM(CASE WHEN tipo='Receita' THEN valor ELSE 0 END), 0) AS receitas, " +
            "  COALESCE(SUM(CASE WHEN tipo='Despesa' THEN valor ELSE 0 END), 0) AS despesas " +
            "FROM lancamentos " +
            "WHERE usuario_id = ? " +
            "AND data_lancamento >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH) " +
            "GROUP BY mes " +
            "ORDER BY mes ASC"
        );
        st.setInt(1, usuarioId);
        ResultSet rs = st.executeQuery();
        while (rs.next()) {
            lista.add(new double[]{ rs.getDouble("receitas"), rs.getDouble("despesas") });
        }
        rs.close(); st.close(); con.close();
        return lista;
    }
}

