<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario de Libro</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { background-color: #f8f9fa; }
    </style>
</head>
<body>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            
            <div class="card shadow border-0">
                <div class="card-header bg-dark text-white p-3">
                    <h5 class="mb-0 fw-bold">
                        <i class="bi ${libro != null ? 'bi-pencil-square' : 'bi-plus-circle'} me-2"></i>
                        <c:out value="${libro != null ? 'Editar Registro' : 'Nuevo Libro'}" />
                    </h5>
                </div>
                
                <div class="card-body p-4">
                    <form action="LibroServlet" method="post">
                        <input type="hidden" name="id" value="${libro.id}" />

                        <div class="mb-3">
                            <label for="titulo" class="form-label fw-semibold">Título del Libro</label>
                            <input type="text" class="form-control" id="titulo" name="titulo" value="${libro.titulo}" placeholder="Ej: Clean Code" required>
                        </div>

                        <div class="mb-3">
                            <label for="autor" class="form-label fw-semibold">Autor</label>
                            <input type="text" class="form-control" id="autor" name="autor" value="${libro.autor}" placeholder="Ej: Robert C. Martin" required>
                        </div>

                        <div class="mb-4">
                            <label for="precio" class="form-label fw-semibold">Precio ($)</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" step="0.01" class="form-control" id="precio" name="precio" value="${libro.precio}" placeholder="0.00" required>
                            </div>
                        </div>

                        <div class="d-flex justify-content-between align-items-center">
                            <a href="LibroServlet?accion=listar" class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-left me-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-success fw-semibold">
                                <i class="bi bi-floppy me-1"></i> Guardar Libro
                            </button>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>