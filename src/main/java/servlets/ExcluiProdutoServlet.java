package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.dao.ProdutoDAO;

@WebServlet("/ExcluiProdutoServlet")
public class ExcluiProdutoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                ProdutoDAO dao = new ProdutoDAO();
                dao.excluir(id);
                
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("CatalogoServlet");
    }
}