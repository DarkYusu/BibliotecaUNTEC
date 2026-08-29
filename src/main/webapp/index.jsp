<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca UNTEC - Iniciar Sesión</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            width: 100%;
            max-width: 420px;
        }
        .credential-box {
            cursor: pointer;
            transition: all 0.2s ease-in-out;
        }
        .credential-box:hover {
            background-color: #d1ecf1 !important;
        }
    </style>
</head>
<body>

<div class="card login-card p-4">
    <div class="card-body">
        <div class="text-center mb-4">
            <i class="bi bi-journal-bookmark-fill text-primary display-4"></i>
            <h3 class="fw-bold mt-2 text-dark">Biblioteca UNTEC</h3>
            <p class="text-muted small">Acceso al Sistema de Gestión</p>
        </div>

        <!-- Alerta de Error -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Formulario de Login -->
        <form action="LoginServlet" method="post">
            <div class="mb-3">
                <label for="txtUsuario" class="form-label fw-semibold">Usuario</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="bi bi-person"></i></span>
                    <input type="text" class="form-control" id="txtUsuario" name="txtUsuario" placeholder="Ingrese su usuario" required autofocus>
                </div>
            </div>

            <div class="mb-4">
                <label for="txtPassword" class="form-label fw-semibold">Contraseña</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="bi bi-lock"></i></span>
                    <input type="password" class="form-control" id="txtPassword" name="txtPassword" placeholder="••••••••" required>
                </div>
            </div>

            <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold">
                <i class="bi bi-box-arrow-in-right me-1"></i> Iniciar Sesión
            </button>
        </form>

        <!-- Caja de credenciales de prueba -->
        <div class="mt-4 pt-3 border-top">
            <div class="alert alert-info mb-0 text-center p-2 credential-box" id="autoFillBtn" title="Haga clic para autocompletar">
                <small class="d-block text-muted mb-1"><i class="bi bi-key-fill me-1"></i> <strong>Credenciales de Prueba:</strong></small>
                <div class="d-flex justify-content-center gap-3">
                    <span class="badge bg-light text-dark border">Usuario: <strong>admin</strong></span>
                    <span class="badge bg-light text-dark border">Clave: <strong>admin</strong></span>
                </div>
                <small class="d-block text-primary mt-1" style="font-size: 0.75rem;">(Haz clic aquí para autocompletar)</small>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.getElementById('autoFillBtn').addEventListener('click', function() {
        document.getElementById('txtUsuario').value = 'admin';
        document.getElementById('txtPassword').value = 'admin';
    });
</script>
</body>
</html>