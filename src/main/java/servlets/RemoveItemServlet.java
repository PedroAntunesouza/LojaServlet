package servlets;

import java.io.IOException;
import java.util.HashMap;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import modelo.entities.Produto;
import modelo.dao.ProdutoDAO;

@WebServlet("/RemoveItemServlet")
public class RemoveItemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession sessao = request.getSession();
        HashMap<Produto, Integer> carrinho = (HashMap<Produto, Integer>) sessao.getAttribute("carrinho");

        String idTexto = request.getParameter("id");

        if (carrinho != null && idTexto != null) {
            int id = Integer.parseInt(idTexto);
            ProdutoDAO dao = new ProdutoDAO();
            Produto p = dao.getById(id);
            carrinho.remove(p);
            
            sessao.setAttribute("carrinho", carrinho);
        }
        response.sendRedirect("CarrinhoServlet");
    }
}