<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    .success-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 80vh;
        padding: 20px;
    }

    .success-card {
        background: #fff;
        width: 100%;
        max-width: 400px;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        text-align: center;
        box-sizing: border-box;
    }

    .success-icon {
        font-size: 3rem;
        color: #28a745;
        margin-bottom: 10px;
    }

    .success-card h2 {
        color: #28a745;
        margin-bottom: 20px;
        font-size: 1.5rem;
        font-family: sans-serif;
    }

    .preview-img {
        width: 100%;
        max-height: 350px;
        object-fit: cover;
        border-radius: 8px;
        margin-bottom: 15px;
        border: 1px solid #ddd;
    }

    .info-box {
        background: #f8f9fa;
        padding: 15px;
        border-radius: 8px;
        text-align: left;
        margin-bottom: 20px;
    }

    .info-box p {
        margin: 5px 0;
        color: #333;
    }

    .btn-group {
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    .btn-nav {
        display: block;
        padding: 12px;
        text-decoration: none;
        border-radius: 6px;
        font-weight: bold;
        transition: 0.3s;
        text-align: center;
    }
    .btn-outline {
        border: 2px solid #28a745;
        color: #28a745;
    }

    .btn-outline:hover {
        background: #28a745;
        color: white;
    }
    .btn-primary {
        background-color: #007bff;
        color: white;
        border: none;
    }
    .btn-primary:hover {
        background-color: #0056b3;
    }
</style>

<main class="success-container">
    <div class="success-card">
        <h2>Produto Gravado!</h2>

        <img src="data:image/png;base64,${prod.fotoAsString}" class="preview-img" alt="Capa do Gibi">

        <div class="info-box">
            <p><strong>Título:</strong> ${prod.descricao}</p>
            <p><strong>Preço:</strong> <fmt:formatNumber value="${prod.preco}" type="currency" /></p>
        </div>

        <div class="btn-group">
            <a href="FormProduto.jsp" class="btn-nav btn-outline">Cadastrar Outro Gibi</a>
            <a href="CatalogoServlet" class="btn-nav btn-primary">Voltar para o Catálogo</a>
        </div>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>