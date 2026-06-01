<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mensagem</title>
<link rel="stylesheet"
type="text/css"
href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="container">

<h1>Mensagem</h1>

<p><%= request.getAttribute("msg") %></p>

</div>

</body>
</html>