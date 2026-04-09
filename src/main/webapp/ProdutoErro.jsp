<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/Cabecalho.jsp"%>

<style>
.error-container {
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 80vh;
}

.error-card {
	background: #fff;
	padding: 40px;
	border-radius: 12px;
	box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
	text-align: center;
	max-width: 450px;
}

.error-icon {
	font-size: 4rem;
	color: #dc3545;
	margin-bottom: 20px;
}

.btn-voltar {
	display: inline-block;
	margin-top: 25px;
	padding: 12px 25px;
	background: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 6px;
	font-weight: bold;
}
</style>

<main class="error-container">
	<div class="error-card">
		<div class="error-icon">⚠️</div>
		<h2>Não foi possível excluir!</h2>
		<p style="color: #666; line-height: 1.6;">Este gibi não pode ser
			removido porque ele está associado a um pedido ou venda realizada no
			sistema.</p>
		<p style="color: #666; font-size: 0.9rem;">Para manter a
			integridade dos dados, produtos com histórico de vendas não podem ser
			apagados.</p>
		<a href="CatalogoServlet" class="btn-voltar">Voltar ao Catálogo</a>
	</div>
</main>
<%@ include file="/WEB-INF/Rodape.jsp"%>
</body>
</html>