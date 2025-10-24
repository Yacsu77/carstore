<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>CarStore - ${car.name}</title>
    <link rel="stylesheet" href="/webjars/bootstrap/5.3.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="/webjars/font-awesome/6.4.2/css/all.min.css">
    <style>
        .car-image {
            height: 400px;
            object-fit: cover;
            border-radius: 10px;
        }
        .car-details {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 30px;
        }
        .price-large {
            font-size: 2.5em;
            font-weight: bold;
            color: #28a745;
        }
        .feature-icon {
            font-size: 1.5em;
            color: #007bff;
            margin-right: 10px;
        }
        .back-button {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 1000;
        }
    </style>
</head>
<body>
    <a href="/user/cars" class="btn btn-secondary back-button">
        <i class="fas fa-arrow-left"></i> Voltar
    </a>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/user/cars">
                <i class="fas fa-car"></i> CarStore
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/admin/cars">
                    <i class="fas fa-cogs"></i> Administração
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row">
            <div class="col-lg-6">
                <c:if test="${not empty car.imageUrl}">
                    <img src="${car.imageUrl}" class="img-fluid car-image w-100" alt="${car.name}">
                </c:if>
                <c:if test="${empty car.imageUrl}">
                    <div class="car-image bg-light d-flex align-items-center justify-content-center">
                        <i class="fas fa-car fa-5x text-muted"></i>
                    </div>
                </c:if>
            </div>
            <div class="col-lg-6">
                <div class="car-details">
                    <h1 class="display-4 mb-3">${car.name}</h1>
                    
                    <div class="mb-4">
                        <h3><i class="fas fa-palette feature-icon"></i>Cor: ${car.color}</h3>
                    </div>

                    <c:if test="${not empty car.price}">
                        <div class="mb-4">
                            <h2 class="price-large">
                                <i class="fas fa-dollar-sign"></i> R$ ${car.price}
                            </h2>
                        </div>
                    </c:if>

                    <c:if test="${not empty car.description}">
                        <div class="mb-4">
                            <h4><i class="fas fa-align-left feature-icon"></i>Descrição</h4>
                            <p class="lead">${car.description}</p>
                        </div>
                    </c:if>

                    <div class="row mt-4">
                        <div class="col-md-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <i class="fas fa-car fa-2x text-primary mb-2"></i>
                                    <h5>Modelo</h5>
                                    <p class="text-muted">${car.name}</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card text-center">
                                <div class="card-body">
                                    <i class="fas fa-palette fa-2x text-success mb-2"></i>
                                    <h5>Cor</h5>
                                    <p class="text-muted">${car.color}</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4">
                        <button class="btn btn-primary btn-lg w-100">
                            <i class="fas fa-phone"></i> Entrar em Contato
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <div class="container">
            <p class="mb-0">&copy; 2025 Pedro Henrique Carneichuk Rosa. Todos os direitos reservados.</p>
        </div>
    </footer>

    <script src="/webjars/jquery/3.7.1/jquery.min.js"></script>
    <script src="/webjars/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
</body>
</html>
