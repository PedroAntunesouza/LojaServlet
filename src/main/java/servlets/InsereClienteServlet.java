package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; // Import necessário para a sessão
import modelo.dao.ClienteDAO;
import modelo.entities.Cliente;

@WebServlet("/InsereClienteServlet")
public class InsereClienteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        ClienteDAO dao = new ClienteDAO();
        if (dao.getByEmail(email) == null) {
            Cliente novoCliente = new Cliente();
            novoCliente.setNome(nome);
            novoCliente.setEmail(email);
            novoCliente.setSenha(senha);
            
            dao.salvar(novoCliente); 
            HttpSession session = request.getSession();
            session.setAttribute("cliente", novoCliente);
            response.sendRedirect("index.jsp");
        } else {
            response.sendRedirect("FormCliente.html?erro=email_cadastrado");
        }
    }
}