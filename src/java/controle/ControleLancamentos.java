package controle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import modelo.DAOLancamentos;

@WebServlet("/ControleLancamentos")

public class ControleLancamentos extends HttpServlet {

   
   protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");

        try {

    String tipo =
    request.getParameter("tipo");

    String categoriaDespesa =
    request.getParameter("categoriaDespesa");

    String tipoVeiculo =
    request.getParameter("tipoVeiculo");

    String valor = "";

    String km = "0";

    if(tipo.equals("Despesa")){

        valor =
        request.getParameter("valorDespesa");

    }

    else if(tipo.equals("Receita")){

        valor =
        request.getParameter("valorReceita");

        km =
        request.getParameter("km");
    }

    HttpSession sessao =
    request.getSession();

    int usuarioId =
    (Integer) sessao.getAttribute("usuario_id");

    DAOLancamentos dao =
    new DAOLancamentos();

    dao.salvar(
    tipo,
    categoriaDespesa,
    tipoVeiculo,
    valor,
    km,
    usuarioId
    );

    response.sendRedirect(
    request.getContextPath()
    + "/dashboard.jsp"
    );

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
