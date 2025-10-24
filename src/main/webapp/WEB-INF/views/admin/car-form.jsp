<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Administração - ${empty carDTO.id ? 'Novo Carro' : 'Editar Carro'}</title>
    <link rel="stylesheet" href="/webjars/bootstrap/5.3.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="/webjars/font-awesome/6.4.2/css/all.min.css">
    <style>
        .error { color: red; font-size: 0.8em; }
        .form-section {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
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
                <a class="nav-link" href="/admin/cars">
                    <i class="fas fa-list"></i> Lista de Carros
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h3 class="mb-0">
                            <i class="fas fa-car"></i> 
                            ${empty carDTO.id ? 'Cadastrar Novo Carro' : 'Editar Carro'}
                        </h3>
                    </div>
                    <div class="card-body">
                        <form action="/admin/cars" method="post">
                            <input type="hidden" name="id" value="${carDTO.id}">
                            
                            <div class="form-section">
                                <h5><i class="fas fa-info-circle"></i> Informações Básicas</h5>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="name" class="form-label">Nome do Carro *</label>
                                            <input type="text" id="name" name="name" value="${carDTO.name}" 
                                                   class="form-control" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="color" class="form-label">Cor *</label>
                                            <input type="text" id="color" name="color" value="${carDTO.color}" 
                                                   class="form-control" required>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="form-section">
                                <h5><i class="fas fa-dollar-sign"></i> Preço</h5>
                                <div class="mb-3">
                                    <label for="price" class="form-label">Preço (R$) *</label>
                                    <input type="number" id="price" name="price" value="${carDTO.price}" 
                                           class="form-control" step="0.01" min="0" required>
                                </div>
                            </div>

                            <div class="form-section">
                                <h5><i class="fas fa-image"></i> Imagem</h5>
                                <div class="mb-3">
                                    <label for="imageUrl" class="form-label">URL da Imagem</label>
                                    <input type="url" id="imageUrl" name="imageUrl" value="${carDTO.imageUrl}" 
                                           class="form-control" placeholder="https://exemplo.com/imagem.jpg">
                                    <div class="form-text">Cole aqui a URL de uma imagem do carro</div>
                                </div>
                            </div>

                            <div class="form-section">
                                <h5><i class="fas fa-align-left"></i> Descrição</h5>
                                <div class="mb-3">
                                    <label for="description" class="form-label">Descrição</label>
                                    <textarea id="description" name="description" class="form-control" rows="4" 
                                              placeholder="Descreva o carro...">${carDTO.description}</textarea>
                                </div>
                            </div>

                            <div class="d-flex justify-content-between">
                                <a href="/admin/cars" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left"></i> Voltar
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> 
                                    ${empty carDTO.id ? 'Cadastrar' : 'Atualizar'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="/webjars/jquery/3.7.1/jquery.min.js"></script>
    <script src="/webjars/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
</body>
</html>
