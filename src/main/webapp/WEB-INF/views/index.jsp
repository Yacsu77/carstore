<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Carro</title>
    <link rel="stylesheet" href="/webjars/bootstrap/5.3.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="/webjars/font-awesome/6.4.2/css/all.min.css">
    <style>
        .error { color: red; font-size: 0.8em; }
    </style>
</head>
<body>
    <!-- Inserindo a navbar -->
    <jsp:include page="fragments.jsp"/>

    <div class="container mt-5">
        <h1 class="mb-4">Cadastrar Novo Carro</h1>

        <form action="/cars" method="post">
            <input type="hidden" name="id" value="${carDTO.id}">
            <div class="mb-3">
                <label for="name" class="form-label">Nome:</label>
                <input type="text" id="name" name="name" value="${carDTO.name}" class="form-control" required>
                <span class="error">${nameError}</span>
            </div>
            <div class="mb-3">
                <label for="color" class="form-label">Cor:</label>
                <input type="text" id="color" name="color" value="${carDTO.color}" class="form-control" required>
                <span class="error">${colorError}</span>
            </div>
            <div>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i> Salvar
                </button>
            </div>
        </form>
    </div>

    <script src="/webjars/jquery/3.7.1/jquery.min.js"></script>
    <script src="/webjars/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
</body>
</html>
