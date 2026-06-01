package controle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import modelo.DAOUsuarios;

@WebServlet("/ControleUsuarios")
public class ControleUsuarios extends HttpServlet {

@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{

String nome = request.getParameter("nome");
String email = request.getParameter("email");
String senha = request.getParameter("senha");
String categoria = request.getParameter("categoria");

DAOUsuarios dao = new DAOUsuarios();

dao.salvar(nome,email,senha,categoria);

request.setAttribute("msg", "Usuário cadastrado");

request.getRequestDispatcher("mensagens.jsp")
.forward(request,response);

}catch(Exception e){

throw new ServletException(e);

}
}
}