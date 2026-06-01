package controle;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.HashMap;
import modelo.DAOAnalytics;
import jakarta.servlet.http.*;

@WebServlet(name = "ControleRelatorios", urlPatterns = {"/ControleRelatorios"})
public class ControleRelatorios extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try {
            HttpSession sessao = request.getSession();
            Integer usuarioId = (Integer) sessao.getAttribute("usuario_id");

            if (usuarioId == null) {
                response.sendRedirect(request.getContextPath() + "/index.html");
                return;
            }

            DAOAnalytics dao = new DAOAnalytics();

            double receitas     = dao.receitasMes(usuarioId);
            double despesas     = dao.despesasMes(usuarioId);
            double km           = dao.kmMes(usuarioId);
            double custoPorKm   = dao.custoPorKm(usuarioId);
            double receitaPorKm = dao.receitaPorKm(usuarioId);
            double lucro        = receitas - despesas;

            HashMap<String, Double> porCategoria = dao.despesasPorCategoria(usuarioId);
            double gasolina    = porCategoria.getOrDefault("Gasolina",    0.0);
            double manutencao  = porCategoria.getOrDefault("Manutenção",  0.0);
            double seguro      = porCategoria.getOrDefault("Seguro",      0.0);

            request.setAttribute("receitas",     receitas);
            request.setAttribute("despesas",     despesas);
            request.setAttribute("lucro",        lucro);
            request.setAttribute("km",           km);
            request.setAttribute("custoPorKm",   custoPorKm);
            request.setAttribute("receitaPorKm", receitaPorKm);
            request.setAttribute("gasolina",     gasolina);
            request.setAttribute("manutencao",   manutencao);
            request.setAttribute("seguro",       seguro);

            request.getRequestDispatcher("relatorios.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
