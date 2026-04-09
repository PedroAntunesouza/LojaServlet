<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    body {
        background-color: #f4f7f6;
        margin: 0;
    }

    .admin-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 80vh;
        padding: 20px;
    }

    .admin-card {
        background: #fff;
        width: 100%;
        max-width: 450px;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        box-sizing: border-box;
    }

    .admin-card h2 {
        margin-top: 0;
        margin-bottom: 25px;
        color: #333;
        text-align: center;
        border-bottom: 2px solid #4CAF50;
        padding-bottom: 10px;
    }

    .form-group {
        text-align: left;
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        margin-bottom: 8px;
        color: #555;
        font-weight: bold;
    }

    .form-group input {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 6px;
        box-sizing: border-box;
        font-size: 1rem;
    }
    .form-group input[type="file"] {
        padding: 10px;
        background: #f9f9f9;
        cursor: pointer;
    }

    .btn-cadastrar {
        width: 100%;
        padding: 14px;
        background-color: #4CAF50;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        margin-top: 10px;
        transition: background 0.3s;
    }

    .btn-cadastrar:hover {
        background-color: #45a049;
    }

    .aviso-adm {
        background-color: #fff3cd;
        color: #856404;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-size: 0.85rem;
        text-align: center;
        border: 1px solid #ffeeba;
    }
</style>

<main class="admin-container">
    <div class="admin-card">
        <h2>Novo Gibi</h2>
        <form action="InsereProdutoServlet" enctype="multipart/form-data" method="post">
            <div class="form-group">
                <label for="desc">Título/Descrição do Gibi</label>
                <input type="text" id="desc" name="descProd" 
                       placeholder="Ex: Spider-Man #01" autofocus required>
            </div>

            <div class="form-group">
                <label for="preco">Preço (R$)</label>
                <input type="number" id="preco" name="precoProd" step="0.01"
                       placeholder="0.00" required>
            </div>

            <div class="form-group">
                <label for="foto">Capa do Gibi (Imagem)</label>
                <input type="file" id="foto" name="fotoProd" accept="image/*" required>
            </div>

            <button type="submit" class="btn-cadastrar">Cadastrar Gibi</button>
        </form>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>