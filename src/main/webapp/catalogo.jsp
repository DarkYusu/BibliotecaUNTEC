<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo de Libros - Biblioteca UNTEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            <i class="bi bi-journal-bookmark-fill text-primary me-2"></i>Biblioteca UNTEC
        </a>
        <div class="d-flex align-items-center gap-3">
            <span class="text-light small">
                <i class="bi bi-person-circle me-1"></i>Hola, <strong><c:out value="${sessionScope.usuarioLogueado}" /></strong>
            </span>
            <a href="LoginServlet" class="btn btn-outline-danger btn-sm">
                <i class="bi bi-box-arrow-right me-1"></i>Cerrar Sesión
            </a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container my-5">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3">
        <div>
            <h2 class="fw-bold text-dark mb-0">Catálogo de Libros</h2>
            <p class="text-muted small mb-0">Gestión de inventario y precios en Pesos Chilenos (CLP)</p>
        </div>
        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalLibro" onclick="limpiarFormulario()">
            <i class="bi bi-plus-circle me-1"></i> Agregar Nuevo Libro
        </button>
    </div>

    <!-- Barra de Búsqueda -->
    <div class="card border-0 shadow-sm rounded-3 mb-4">
        <div class="card-body p-3">
            <div class="input-group">
                <span class="input-group-text bg-white border-end-0 text-muted">
                    <i class="bi bi-search"></i>
                </span>
                <input type="text" id="txtBuscar" class="form-control border-start-0 ps-0" 
                       placeholder="Buscar libro por título o autor..." onkeyup="filtrarTabla()">
            </div>
        </div>
    </div>

    <!-- Tabla de Libros -->
    <div class="card border-0 shadow-sm rounded-3">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0" id="tablaLibros">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">ID</th>
                            <th>Título</th>
                            <th>Autor</th>
                            <th>Precio (CLP)</th>
                            <th>Stock</th>
                            <th class="text-end pe-4">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="libro" items="${libros}">
                            <tr>
                                <td class="ps-4 fw-semibold text-muted">#<c:out value="${libro.id}" /></td>
                                <td class="fw-bold col-titulo"><c:out value="${libro.titulo}" /></td>
                                <td class="col-autor"><c:out value="${libro.autor}" /></td>
                                
                                <!-- Formato de precio en CLP -->
                                <td class="fw-bold text-success">
                                    <fmt:formatNumber value="${libro.precio}" type="currency" currencySymbol="$" maxFractionDigits="0" /> CLP
                                </td>
                                
                                <td>
                                    <span class="badge ${libro.stock > 5 ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'} border">
                                        <c:out value="${libro.stock}" /> unidades
                                    </span>
                                </td>
                                <td class="text-end pe-4">
                                    <button class="btn btn-sm btn-outline-primary me-1" 
                                            onclick="editarLibro('${libro.id}', '${libro.titulo}', '${libro.autor}', '${libro.precio}', '${libro.stock}')">
                                        <i class="bi bi-pencil-fill"></i>
                                    </button>
                                    <a href="LibroServlet?accion=eliminar&id=${libro.id}" 
                                       class="btn btn-sm btn-outline-danger" 
                                       onclick="return confirm('¿Seguro que deseas eliminar este libro?')">
                                        <i class="bi bi-trash-fill"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <!-- Mensaje si no se encuentran coincidencias -->
            <div id="noResults" class="text-center py-4 d-none">
                <i class="bi bi-exclamation-circle text-muted display-6 d-block mb-2"></i>
                <p class="text-muted mb-0">No se encontraron libros que coincidan con la búsqueda.</p>
            </div>
        </div>
    </div>
</div>

<!-- Modal Agregar/Editar Libro -->
<div class="modal fade" id="modalLibro" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="modalTitle">Agregar Libro</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="LibroServlet" method="post">
                <div class="modal-body">
                    <input type="hidden" id="txtId" name="id">
                    
                    <div class="mb-3">
                        <label for="txtTitulo" class="form-label fw-semibold">Título</label>
                        <input type="text" class="form-control" id="txtTitulo" name="titulo" required>
                    </div>

                    <div class="mb-3">
                        <label for="txtAutor" class="form-label fw-semibold">Autor</label>
                        <input type="text" class="form-control" id="txtAutor" name="autor" required>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="txtPrecio" class="form-label fw-semibold">Precio (CLP)</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" class="form-control" id="txtPrecio" name="precio" placeholder="15990" step="1" min="0" required>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="txtStock" class="form-label fw-semibold">Stock</label>
                            <input type="number" class="form-control" id="txtStock" name="stock" min="0" required>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary">Guardar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function limpiarFormulario() {
        document.getElementById('modalTitle').innerText = 'Agregar Libro';
        document.getElementById('txtId').value = '';
        document.getElementById('txtTitulo').value = '';
        document.getElementById('txtAutor').value = '';
        document.getElementById('txtPrecio').value = '';
        document.getElementById('txtStock').value = '';
    }

    function editarLibro(id, titulo, autor, precio, stock) {
        document.getElementById('modalTitle').innerText = 'Editar Libro';
        document.getElementById('txtId').value = id;
        document.getElementById('txtTitulo').value = titulo;
        document.getElementById('txtAutor').value = autor;
        document.getElementById('txtPrecio').value = Math.round(precio);
        document.getElementById('txtStock').value = stock;
        
        var modal = new bootstrap.Modal(document.getElementById('modalLibro'));
        modal.show();
    }

    // Función para buscar en tiempo real
    function filtrarTabla() {
        var input = document.getElementById("txtBuscar");
        var filter = input.value.toLowerCase();
        var tabla = document.getElementById("tablaLibros");
        var filas = tabla.getElementsByTagName("tbody")[0].getElementsByTagName("tr");
        var visibles = 0;

        for (var i = 0; i < filas.length; i++) {
            var colTitulo = filas[i].querySelector(".col-titulo");
            var colAutor = filas[i].querySelector(".col-autor");

            if (colTitulo && colAutor) {
                var textoTitulo = colTitulo.textContent || colTitulo.innerText;
                var textoAutor = colAutor.textContent || colAutor.innerText;

                if (textoTitulo.toLowerCase().indexOf(filter) > -1 || textoAutor.toLowerCase().indexOf(filter) > -1) {
                    filas[i].style.display = "";
                    visibles++;
                } else {
                    filas[i].style.display = "none";
                }
            }
        }

        // Mostrar u ocultar mensaje de "sin resultados"
        var noResults = document.getElementById("noResults");
        if (visibles === 0 && filas.length > 0) {
            noResults.classList.remove("d-none");
        } else {
            noResults.classList.add("d-none");
        }
    }
</script>
</body>
</html>