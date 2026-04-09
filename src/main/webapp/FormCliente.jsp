<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    body { background-color: #f4f7f6; margin: 0; }
    .cadastro-container { display: flex; justify-content: center; align-items: center; min-height: 80vh; padding: 20px; }
    .cadastro-card { background: #fff; width: 100%; max-width: 400px; padding: 30px; border-radius: 12px; box-shadow: 0 8px 16px rgba(0,0,0,0.1); box-sizing: border-box; text-align: center; }
    .form-group { text-align: left; margin-bottom: 15px; }
    .form-group label { display: block; margin-bottom: 5px; color: #666; font-weight: bold; }
    .form-group input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; }
    .btn-cadastrar { width: 100%; padding: 12px; background-color: #28a745; color: white; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; }
</style>

<main class="cadastro-container">
    <div class="cadastro-card">
        <h2>Criar Nova Conta</h2>
        <form action="InsereClienteServlet" method="post">
            <div class="form-group">
                <label>Nome Completo</label>
                <input type="text" name="nome" placeholder="Digite seu nome" required>
            </div>
            <div class="form-group">
                <label>E-mail</label>
                <input type="email" name="email" placeholder="seu@email.com" required>
            </div>
            <div class="form-group">
                <label>Senha</label>
                <input type="password" name="senha" placeholder="Crie uma senha" required>
            </div>
            <button type="submit" class="btn-cadastrar">Finalizar Cadastro</button>
        </form>
        <a href="index.jsp" style="display:block; margin-top:15px; color:#666; text-decoration:none;">← Voltar</a>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>