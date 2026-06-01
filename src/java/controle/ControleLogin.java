package controle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import modelo.DAOLogin;

@WebServlet("/ControleLogin")
public class ControleLogin extends HttpServlet {

@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{

String email = request.getParameter("email");
String senha = request.getParameter("senha");

DAOLogin dao = new DAOLogin();

int usuarioId = dao.buscarUsuario(email, senha);

if(usuarioId > 0){
    HttpSession sessao = request.getSession();
    sessao.setAttribute("usuario_id", usuarioId);

    response.sendRedirect("dashboard.jsp");

}else{

request.setAttribute("msg", "Login inválido");

request.getRequestDispatcher("mensagens.jsp")
.forward(request, response);

}

}catch(Exception e){

throw new ServletException(e);

}
}
}