<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/Cabecalho.jsp"%>

<main style="padding: 40px; text-align: center;">
	<section>
		<h1>Bem-vindo a loja de Gibis</h1>
		<p>Encontre os melhores exemplares para sua coleção</p>

		<div
			style="margin-top: 30px; display: inline-block; text-align: left; background: #eee; padding: 20px; border-radius: 10px;">
			<h3 style="margin-top: 0;">Ações rápidas:</h3>
			<ul style="line-height: 2.5; list-style: none; padding: 0;">
				<li><a href="CatalogoServlet">Ver Catálogo de Gibis</a></li>
				<li><a href="FormCliente.jsp">Criar minha conta</a></li>
				<li><a href="FormLogin.jsp">Acessar minha conta (Login)</a></li>
			</ul>
		</div>
	</section>
</main>
<%@ include file="/WEB-INF/Rodape.jsp"%>
</body>
</html>