<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>CarStore - Catálogo de Carros</title>
    <link rel="stylesheet" href="/webjars/bootstrap/5.3.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="/webjars/font-awesome/6.4.2/css/all.min.css">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            margin-bottom: 40px;
        }
        .card-img-top {
            height: 250px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        .card:hover .card-img-top {
            transform: scale(1.05);
        }
        .card {
            transition: box-shadow 0.3s ease;
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .card:hover {
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .price {
            font-size: 1.3em;
            font-weight: bold;
            color: #28a745;
        }
        .car-card {
            cursor: pointer;
        }
        .admin-link {
            position: fixed;
            bottom: 20px;
            right: 20px;
            z-index: 1000;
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
                <a class="nav-link" href="/admin/cars">
                    <i class="fas fa-cogs"></i> Administração
                </a>
            </div>
        </div>
    </nav>

    <div class="hero-section">
        <div class="container text-center">
            <h1 class="display-4 mb-3">
                <i class="fas fa-car"></i> CarStore
            </h1>
            <p class="lead">Descubra os melhores carros com os melhores preços</p>
        </div>
    </div>

    <div class="container">
        <div class="row mb-4">
            <div class="col-12">
                <h2 class="text-center mb-4">Nossos Carros</h2>
            </div>
        </div>

        <c:if test="${empty cars}">
            <div class="alert alert-info text-center">
                <i class="fas fa-info-circle"></i> Nenhum carro disponível no momento.
            </div>
        </c:if>

        <c:if test="${not empty cars}">
            <div class="row">
                <c:forEach var="car" items="${cars}">
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="card h-100 car-card" onclick="window.location.href='/user/cars/${car.id}'">
                            <c:if test="${not empty car.imageUrl}">
                                <img src="${car.imageUrl}" class="card-img-top" alt="${car.name}">
                            </c:if>
                            <c:if test="${empty car.imageUrl}">
                                <div class="card-img-top bg-light d-flex align-items-center justify-content-center">
                                    <i class="fas fa-car fa-4x text-muted"></i>
                                </div>
                            </c:if>
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">${car.name}</h5>
                                <p class="card-text text-muted">
                                    <i class="fas fa-palette"></i> ${car.color}
                                </p>
                                <c:if test="${not empty car.description}">
                                    <p class="card-text">${car.description}</p>
                                </c:if>
                                <c:if test="${not empty car.price}">
                                    <p class="price mt-auto">
                                        <i class="fas fa-dollar-sign"></i> R$ ${car.price}
                                    </p>
                                </c:if>
                            </div>
                            <div class="card-footer bg-transparent">
                                <button class="btn btn-primary w-100">
                                    <i class="fas fa-eye"></i> Ver Detalhes
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>

    <a href="/admin/cars" class="btn btn-dark admin-link" title="Acesso Administrativo">
        <i class="fas fa-cogs"></i>
    </a>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <div class="container">
            <p class="mb-0">&copy; 2025 Pedro Henrique Carneichuk Rosa. Todos os direitos reservados.</p>
        </div>
    </footer>

    <script src="/webjars/jquery/3.7.1/jquery.min.js"></script>
    <script src="/webjars/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
</body>
</html>
