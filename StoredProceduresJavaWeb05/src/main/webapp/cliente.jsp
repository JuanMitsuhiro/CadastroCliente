<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cliente</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

</head>
<body>
	<br/>
	<div class="conteiner" align="center">
		<h1>Cadastro de Cliente</h1>
		<br/>
		<form action="cliente" method="post">
			<table>
				<tr>
					<td colspan="2">
						<input type="tel" maxlength="11"
						id="cpf" name="cpf" placeholder="CPF"
						value='<c:out value="${cliente.cpf}"/>'
						class="input-group input-group-lg">
					<td/>
					<td colspan="2">
						<input type="submit"
						id="botao" name="botao" value="Buscar"
						class="btn btn-info">
					</td>	
				<tr/>
				<tr>
					<td colspan="4">
						<input type="text" 
						id="nome" name="nome" placeholder="Nome completo"
						value='<c:out value="${cliente.nome}"/>'
						class="input-group input-group-lg" >
					</td>				
				<tr/>
				<tr>
					<td colspan="4">
						<input type="text" 
						id="email" name="email" placeholder="exemplo@exemplo.com"
						value='<c:out value="${cliente.email}"/>'
						class="input-group input-group-lg" >
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="number" min="0" step="0.01"
						id="limiteCredito" name="limiteCredito" placeholder="0000,00"
						value='<c:out value="${cliente.limiteCredito}"/>'
						class="input-group input-group-lg" >
					</td>
					<td colspan="2">
						<input type="date" 
						id="nascimento" name="nascimento"
						value='<c:out value="${cliente.nascimento}"/>'
						class="input-group input-group-lg" >
					</td>
				</tr>
				<tr>
					<td>
						<input type="submit"
						id="botao" name="botao" value="Inserir"
						class="btn btn-success">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Atualizar"
						class="btn btn-primary">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Excluir"
						class="btn btn-danger">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Listar"
						class="btn btn-secondary">
					</td>								
				</tr>
			</table>
		</form>
	</div>
	<br />
	<div class="conteiner" align="center">
		<c:if test="${not empty saida}">
			<h2 style="color: blue;"><c:out value="${saida}" /></h2>
		</c:if>
	</div>
	<div class="conteiner" align="center">
		<c:if test="${not empty erro }">
			<h2 style="color: red;"><c:out value="${erro}" /></h2>
		</c:if>
	</div>
	<div class="conteiner" align="center">
		<c:if test="${not empty clientes}">
			<table class="table table-info table-striped">
				<thead>
					<tr>
						<th>RG</th>
						<th>Nome</th>
						<th>email</th>
						<th>Limite Credito</th>
						<th>Data Nascimento</th>
						<th></th>
						<th></th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="p" items="${clientes}">
						<tr>
							<td>${p.cpf}</td>
							<td>${p.nome}</td>
							<td>${p.email}</td>
							<td>${p.limiteCredito}</td>
							<td>${p.dtNasc}</td>
							<td><a href="${pageContext.request.contextPath}/cliente?acao=editar&cpf=${p.cpf}">EDITAR</a></td>
							<td><a href="${pageContext.request.contextPath}/cliente?acao=excluir&cpf=${p.cpf}">EXCLUIR</a></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</c:if>
	</div>
</body>
</html>