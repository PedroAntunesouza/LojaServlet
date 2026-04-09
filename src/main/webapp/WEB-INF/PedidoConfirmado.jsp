<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Pedido Confirmado</title>
    <style>
        body { font-family: sans-serif; margin: 20px; line-height: 1.6; }
        table { border-collapse: collapse; width: 100%; max-width: 800px; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        .btn { 
            display: inline-block; 
            padding: 10px 20px; 
            margin-top: 20px; 
            text-decoration: none; 
            border-radius: 5px; 
            font-weight: bold; 
            color: white;
        }
        .btn-home { background-color: #333; }
        .btn-catalogo { background-color: #28a745; margin-right: 10px; }
    </style>
</head>
<body>
    <%@ include file="Cabecalho.jsp" %>

    <div style="padding: 20px;">
        <h1>Nota fiscal:</h1>

        <p><strong>Data:</strong> <fmt:formatDate value="${pedido.emissao}" pattern="dd/MM/yyyy" /></p>
        <p><strong>Cliente:</strong> ${pedido.cliente.nome}</p>

        <h3>Produtos:</h3>
        <table>
            <thead>
                <tr>
                    <th>Descrição</th>
                    <th>Preço Unit.</th>
                    <th>Quantidade</th>
                    <th>Total Item</th>
                </tr>
            </thead>
            <tbody>
                <c:set var="totalGeral" value="0" />
                <c:forEach var="item" items="${pedido.itens}">
                    <tr>
                        <td>${item.produto.descricao}</td>
                        <td align="right">
                            <fmt:formatNumber value="${item.precoVenda}" type="currency" />
                        </td>
                        <td align="right">
                            ${item.quantidade}
                        </td>
                        <td align="right">
                            <fmt:formatNumber value="${item.precoVenda * item.quantidade}" type="currency" />
                        </td>
                    </tr>
                    <c:set var="totalGeral" value="${totalGeral + (item.precoVenda * item.quantidade)}" />
                </c:forEach>
            </tbody>
            <tfoot>
                <tr>
                    <td colspan="3" align="right"><strong>Total:</strong></td>
                    <td align="right"><strong><fmt:formatNumber value="${totalGeral}" type="currency" /></strong></td>
                </tr>
            </tfoot>
        </table>

        <div style="margin-top: 30px;">
            <a href="CatalogoServlet" class="btn btn-catalogo">Continuar comprando</a>
            <a href="index.jsp" class="btn btn-home">Voltar</a>
        </div>
    </div>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>