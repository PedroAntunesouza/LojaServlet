<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    .catalogo-container {
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        padding: 20px;
        justify-content: center;
    }

    .card {
        width: 250px;
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 15px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        background: #fff;
        text-align: left;
        box-sizing: border-box;
    }

    .card img {
        width: 100%;
        height: 300px;
        object-fit: cover;
        border-radius: 5px;
        margin-bottom: 10px;
    }

    .card h3 {
        margin: 10px 0;
        font-size: 1.2rem;
        color: #333;
    }

    .card p {
        margin: 5px 0;
        color: #666;
    }

    .btn {
        display: block;
        width: 100%;
        padding: 10px;
        text-align: center;
        text-decoration: none;
        border-radius: 5px;
        font-weight: bold;
        margin-top: 10px;
        box-sizing: border-box;
        border: none;
        cursor: pointer;
    }

    .btn-comprar {
        background-color: #28a745;
        color: white;
    }

    .btn-excluir {
        background-color: #dc3545;
        color: white;
    }
    
    .btn:hover {
        opacity: 0.9;
    }
</style>

<main>
    <h2 style="text-align: center; margin-top: 20px;">Catálogo de Gibis</h2>
    
    <div class="catalogo-container">
        <c:forEach var="produto" items="${produtos}">
            <div class="card">
                <img src="data:image/png;base64,${produto.fotoAsString}" alt="${produto.descricao}">
                
                <h3>${produto.descricao}</h3>
                <p><strong>Preço:</strong> <fmt:formatNumber value="${produto.preco}" type="currency" /></p> 
                <c:choose>
                    <c:when test="${sessionScope.cliente.email == 'admin@admin.com'}">
                        <a href="ExcluiProdutoServlet?id=${produto.id}" class="btn btn-excluir" 
                           onclick="return confirm('Deseja mesmo excluir este gibi?')">
                           🗑️ Excluir
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="CarrinhoServlet?id=${produto.id}" class="btn btn-comprar">
                           Comprar
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:forEach>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>