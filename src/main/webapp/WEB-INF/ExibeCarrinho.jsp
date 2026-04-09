<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    .cart-container { max-width: 900px; margin: 30px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
    .cart-table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
    .cart-table th { border-bottom: 2px solid #eee; padding: 15px; text-align: left; color: #666; }
    .cart-table td { padding: 15px; border-bottom: 1px solid #f9f9f9; vertical-align: middle; }
    .input-qtd { width: 50px; padding: 5px; text-align: center; border: 1px solid #ddd; border-radius: 4px; }
    .btn-remove { color: #dc3545; text-decoration: none; font-size: 0.85rem; font-weight: bold; }
    .btn-remove:hover { text-decoration: underline; }
    .footer-cart { display: flex; justify-content: space-between; align-items: center; margin-top: 20px; padding-top: 20px; border-top: 2px solid #eee; }
    .btn-checkout { background: #28a745; color: white; padding: 12px 25px; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; text-decoration: none; }
    .btn-checkout:hover { background: #218838; }
</style>

<main>
    <div class="cart-container">
        <h2>Seu Carrinho</h2>
        
        <c:choose>
            <c:when test="${empty carrinho}">
                <p style="text-align: center; color: #999;">O seu carrinho está vazio.</p>
                <div style="text-align: center; margin-top: 20px;">
                    <a href="CatalogoServlet" class="btn-checkout" style="background: #007bff;">Ir para o Catálogo</a>
                </div>
            </c:when>
            <c:otherwise>
                <form action="FechaPedidoServlet" method="post">
                    <table class="cart-table">
                        <thead>
                            <tr>
                                <th>Produto</th>
                                <th>Preço</th>
                                <th>Qtd</th>
                                <th>Ação</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${carrinho}" var="entrada">
                                <c:set var="produto" value="${entrada.key}" />
                                <tr>
                                    <td>
                                        <div style="display: flex; align-items: center;">
                                            <img src="data:image/png;base64,${produto.fotoAsString}" width="50" style="margin-right: 15px; border-radius: 4px;">
                                            <b>${produto.descricao}</b>
                                        </div>
                                        <input type="hidden" name="id" value="${produto.id}">
                                    </td>
                                    <td><fmt:formatNumber value="${produto.preco}" type="currency" /></td>
                                    <td><input type="number" name="qtd" class="input-qtd" value="${entrada.value}" min="1"></td>
                                    <td><a href="RemoveItemServlet?id=${produto.id}" class="btn-remove">Remover</a></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    
                    <div class="footer-cart">
                        <a href="CatalogoServlet" style="color: #666; text-decoration: none;">← Continuar Comprando</a>
                        <button type="submit" class="btn-checkout">Fechar Pedido</button>
                    </div>
                </form>
            </c:otherwise>
        </c:choose>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>