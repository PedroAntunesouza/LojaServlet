<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>Comic Shop</title>
<style>
body {
	font-family: 'Segoe UI', Arial, sans-serif;
	margin: 0;
	padding: 0;
	background-color: #f4f7f6;
}

header {
	background: #222;
	color: white;
	padding: 0.8rem 2rem;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
}

.logo h2 {
	margin: 0;
	color: #ffcc00;
	text-transform: uppercase;
	letter-spacing: 1px;
}

nav {
	display: flex;
	align-items: center;
}

nav a {
	color: white;
	margin-left: 20px;
	text-decoration: none;
	font-weight: bold;
	transition: 0.3s;
}

nav a:hover {
	color: #ffcc00;
}

.user-info {
	margin-left: 20px;
	padding-left: 20px;
	border-left: 1px solid #555;
	display: flex;
	align-items: center;
	font-size: 0.9rem;
}

.cart-count {
	background: #ffcc00;
	color: #222;
	border-radius: 50%;
	padding: 2px 7px;
	font-size: 0.75rem;
	margin-left: 5px;
	vertical-align: middle;
}

main {
	padding: 2rem;
	min-height: 80vh;
}
</style>
</head>
<body>
	<header>
		<div class="logo">
			<h2>Comic Shop</h2>
		</div>
		<nav>
			<a href="index.jsp">Home</a> <a href="CatalogoServlet">Catálogo</a> <a
				href="CarrinhoServlet">🛒 Carrinho <%
 java.util.HashMap cart = (java.util.HashMap) session.getAttribute("carrinho");
 if (cart != null && !cart.isEmpty()) {
 %> <span class="cart-count"><%=cart.size()%></span> <%
 }
 %>
			</a>

			<%
			modelo.entities.Cliente cliente = (modelo.entities.Cliente) session.getAttribute("cliente");
			if (cliente != null) {
				if ("admin@admin.com".equals(cliente.getEmail())) {
			%>
			<a href="FormProduto.jsp" style="color: #4CAF50;">+ Novo Produto</a>
			<%
			}
			%>

			<div class="user-info">
				<span>Olá, <b><%=cliente.getNome()%></b></span> <a
					href="LogoutServlet" style="color: #ff6666; margin-left: 15px;">Logout</a>
			</div>
			<%
			} else {
			%>
			<a href="FormLogin.jsp">Entrar</a> <a href="FormCliente.jsp"
				style="color: #ffcc00;">Cadastrar-se</a>
			<%
			}
			%>
		</nav>
	</header>