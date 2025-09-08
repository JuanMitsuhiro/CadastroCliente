<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Stored Procedures Java Web 05</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<br/>
	<div align="center">
		<h1>Cadastro</h1>
		<br/>
		<a href="${pageContext.request.contextPath}/cliente" class="botao">Cliente</a>
		<style>
			.botao {
			  display: inline-block;
			  padding: 10px 20px;
			  background-color: #007bff;
			  color: white;
			  text-decoration: none;
			  border-radius: 5px;
			  font-weight: bold;
			  cursor: pointer;
			  font-family: sans-serif;
			}
			
			.botao:hover {
			  background-color: #0056b3;
			}
		</style>
		
	</div>
</body>
</html>