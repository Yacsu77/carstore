<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Administração - Lista de Carros</title>
    <link rel="stylesheet" href="/webjars/bootstrap/5.3.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="/webjars/font-awesome/6.4.2/css/all.min.css">
    <style>
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
        .price {
            font-size: 1.2em;
            font-weight: bold;
            color: #28a745;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/user/cars">
                <i class="fas fa-car"></i> CarStore
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/user/cars">
                    <i class="fas fa-eye"></i> Ver Site
                </a>
                <a class="nav-link" href="/admin/cars/new">
                    <i class="fas fa-plus"></i> Novo Carro
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1><i class="fas fa-cogs"></i> Administração - Carros</h1>
            <a href="/admin/cars/new" class="btn btn-primary">
                <i class="fas fa-plus"></i> Adicionar Novo Carro
            </a>
        </div>

        <c:if test="${empty cars}">
            <div class="alert alert-info text-center">
                <i class="fas fa-info-circle"></i> Nenhum carro cadastrado ainda.
                <a href="/admin/cars/new" class="alert-link">Clique aqui para adicionar o primeiro carro</a>
            </div>
        </c:if>

        <c:if test="${not empty cars}">
            <div class="row">
                <c:forEach var="car" items="${cars}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100">
                            <c:if test="${not empty car.imageUrl}">
                                <img src="${car.imageUrl}" class="card-img-top" alt="${car.name}">
                            </c:if>
                            <c:if test="${empty car.imageUrl}">
                                <div class="card-img-top bg-light d-flex align-items-center justify-content-center">
                                    <i class="fas fa-car fa-3x text-muted"></i>
                                </div>
                            </c:if>
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">${car.name}</h5>
                                <p class="card-text text-muted">${car.color}</p>
                                <c:if test="${not empty car.description}">
                                    <p class="card-text">${car.description}</p>
                                </c:if>
                                <c:if test="${not empty car.price}">
                                    <p class="price mt-auto">R$ ${car.price}</p>
                                </c:if>
                            </div>
                            <div class="card-footer">
                                <div class="btn-group w-100" role="group">
                                    <a href="/admin/cars/edit/${car.id}" class="btn btn-outline-primary btn-sm">
                                        <i class="fas fa-edit"></i> Editar
                                    </a>
                                    <form action="/admin/cars/delete/${car.id}" method="post" class="d-inline">
                                        <button type="submit" class="btn btn-outline-danger btn-sm" 
                                                onclick="return confirm('Tem certeza que deseja excluir este carro?')">
                                            <i class="fas fa-trash"></i> Excluir
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>

    <script src="/webjars/jquery/3.7.1/jquery.min.js"></script>
    <script src="/webjars/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
</body>
</html>
