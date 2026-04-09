<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/Cabecalho.jsp" %>

<style>
    body { background-color: #f4f7f6; margin: 0; }
    .login-container { display: flex; justify-content: center; align-items: center; min-height: 80vh; padding: 20px; }
    .login-card { background: #fff; width: 100%; max-width: 380px; padding: 35px; border-radius: 12px; box-shadow: 0 8px 16px rgba(0,0,0,0.1); box-sizing: border-box; text-align: center; }
    .login-card h2 { margin-bottom: 25px; color: #333; }
    .form-group { text-align: left; margin-bottom: 20px; }
    .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: bold; }
    .form-group input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; font-size: 1rem; }
    .btn-login { width: 100%; padding: 12px; background-color: #007bff; color: white; border: none; border-radius: 6px; font-size: 1.1rem; font-weight: bold; cursor: pointer; transition: 0.3s; }
    .btn-login:hover { background-color: #0056b3; }
    .link-cadastro { display: inline-block; margin-top: 20px; color: #666; text-decoration: none; font-size: 0.9rem; }
</style>

<main class="login-container">
    <div class="login-card">
        <h2>Login do Sistema</h2>
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="email">E-mail</label>
                <input type="email" id="email" name="email" placeholder="Digite seu e-mail" autofocus required>
            </div>
            <div class="form-group">
                <label for="senha">Senha</label>
                <input type="password" id="senha" name="senha" placeholder="Sua senha" maxlength="10" required>
            </div>
            <button type="submit" class="btn-login">Entrar</button>
        </form>
        <a href="FormCliente.jsp" class="link-cadastro">Ainda não tem conta? <b>Cadastre-se aqui</b></a>
    </div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp" %>
</body>
</html>