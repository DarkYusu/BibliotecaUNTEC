# 📚 Sistema de Gestión - Biblioteca Digital UNTEC

Aplicación web dinámica desarrollada en **Java EE** bajo la arquitectura **MVC (Modelo-Vista-Controlador)**, incorporando una capa de acceso a datos **DAO mediante JDBC**, patrón **Singleton**, vistas dinámicas con **JSP y JSTL**, e interfaz responsiva utilizando **Bootstrap 5**.

---

## 📋 Tabla de Contenidos

1. [Descripción del Proyecto](#-descripción-del-proyecto)
2. [Características Principales](#-características-principales)
3. [Tecnologías Utilizadas](#-tecnologías-utilizadas)
4. [Arquitectura y Estructura del Proyecto](#-arquitectura-y-estructura-del-proyecto)
5. [Configuración de la Base de Datos](#-configuración-de-la-base-de-datos-mysql)
6. [Despliegue en Apache Tomcat](#-despliegue-en-apache-tomcat)
7. [Credenciales de Acceso](#-credenciales-de-acceso)
8. [Entregables del Proyecto](#-entregables-del-proyecto)

---

## 📖 Descripción del Proyecto

El **Sistema de Gestión - Biblioteca Digital UNTEC** es una aplicación web desarrollada para el Departamento de Tecnología Educativa de la Universidad UNTEC.

El sistema busca digitalizar y automatizar la gestión de la biblioteca, reemplazando procesos manuales por una plataforma que permita administrar libros, consultar el catálogo y controlar el inventario de manera sencilla.

La aplicación utiliza una arquitectura **MVC**, separando la lógica de negocio, el acceso a datos y la presentación para facilitar el mantenimiento y escalabilidad del proyecto.

---

## ✨ Características Principales

### 🔐 Autenticación y Sesiones

* Inicio de sesión mediante usuario y contraseña.
* Control de acceso utilizando `HttpSession`.
* Manejo de sesiones de usuario.
* Cierre de sesión.

### 🔎 Buscador de Libros

* Búsqueda dinámica de libros.
* Filtrado por **título** o **autor**.
* Actualización instantánea mediante JavaScript.
* No requiere recargar la página para realizar el filtrado.

### 📚 Gestión de Libros

El sistema incorpora operaciones CRUD:

* **Create:** Registrar nuevos libros.
* **Read:** Consultar y visualizar libros.
* **Update:** Modificar información de libros.
* **Delete:** Eliminar libros.

Todas las operaciones se realizan mediante la capa **DAO** y se almacenan en MySQL.

### 💰 Formato Monetario

Los precios de los libros se muestran utilizando formato de moneda local:

* Moneda: **Peso chileno (CLP)**
* Sin decimales.
* Formateado mediante JSTL:

```jsp
<fmt:formatNumber>
```

---

## 🛠️ Tecnologías Utilizadas

| Tecnología                     | Uso                                |
| ------------------------------ | ---------------------------------- |
| **Java 8+**                    | Lenguaje principal                 |
| **Java EE**                    | Desarrollo de la aplicación web    |
| **Servlets**                   | Controladores                      |
| **JSP**                        | Vistas                             |
| **JSTL**                       | Etiquetas y lógica de presentación |
| **Expression Language (EL)**   | Acceso a datos en JSP              |
| **HTML5**                      | Estructura de las páginas          |
| **CSS3**                       | Estilos                            |
| **JavaScript ES6**             | Interactividad y búsqueda          |
| **Bootstrap 5.3**              | Diseño responsivo                  |
| **Bootstrap Icons**            | Iconografía                        |
| **JDBC**                       | Conexión con MySQL                 |
| **DAO**                        | Acceso a datos                     |
| **Singleton**                  | Gestión de conexión                |
| **MySQL 8.0**                  | Base de datos                      |
| **Apache Tomcat 9.0**          | Servidor de aplicaciones           |
| **Eclipse Enterprise Edition** | IDE recomendado                    |

---

## 🏗️ Arquitectura y Estructura del Proyecto

El proyecto utiliza una combinación de los patrones **MVC**, **DAO** y **Singleton**.

### Arquitectura MVC

* **Model:** Representa las entidades y datos del sistema.
* **View:** Presenta la información al usuario mediante JSP.
* **Controller:** Recibe las solicitudes y coordina las operaciones.

### Patrón DAO

El acceso a la base de datos se concentra en `LibroDAO.java`, evitando que las vistas o controladores realicen directamente consultas SQL.

### Patrón Singleton

La clase `Conexion.java` administra la conexión JDBC utilizando el patrón Singleton.

### Estructura

```text
BibliotecaUNTEC/
│
├── src/main/java/
│   │
│   ├── config/
│   │   └── Conexion.java
│   │       # Conexión JDBC mediante patrón Singleton
│   │
│   ├── controller/
│   │   ├── LoginServlet.java
│   │   │   # Autenticación y manejo de sesiones
│   │   │
│   │   └── LibroServlet.java
│   │       # Controlador principal del CRUD
│   │
│   ├── dao/
│   │   └── LibroDAO.java
│   │       # Operaciones CRUD sobre MySQL
│   │
│   └── model/
│       └── Libro.java
│           # Entidad / modelo de datos
│
└── src/main/webapp/
    │
    ├── WEB-INF/
    │   ├── lib/
    │   │   # Driver MySQL y librerías JSTL
    │   │
    │   └── web.xml
    │       # Descriptor de despliegue
    │
    ├── index.jsp
    │   # Página de inicio de sesión
    │
    └── catalogo.jsp
        # Catálogo, buscador y gestión de libros
```

---

## 🗄️ Configuración de la Base de Datos MySQL

El proyecto utiliza **MySQL Server 8.0**.

Ejecuta el siguiente script en **MySQL Workbench**, PowerShell, phpMyAdmin u otro cliente MySQL:

```sql
CREATE DATABASE IF NOT EXISTS biblioteca_untec;

USE biblioteca_untec;

-- Tabla de Usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    clave VARCHAR(50) NOT NULL
);

-- Tabla de Libros
CREATE TABLE IF NOT EXISTS libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    precio DOUBLE NOT NULL,
    stock INT NOT NULL
);

-- Credenciales de administración
INSERT INTO usuarios (usuario, clave)
VALUES ('admin', 'admin');

-- Libros de prueba
INSERT INTO libros (titulo, autor, precio, stock) VALUES
('Cien Años de Soledad', 'Gabriel García Márquez', 18990, 15),
('La Casa de los Espíritus', 'Isabel Allende', 15490, 8),
('El Principito', 'Antoine de Saint-Exupéry', 8990, 25),
('Fray Andrés Otra Vez', 'Jorge Inostroza', 12990, 5);
```

### ⚠️ Configuración de conexión

Es necesario modificar las credenciales de conexión en:

```text
src/main/java/config/Conexion.java
```

Verifica principalmente:

```java
USER
PASS
URL
```

Los valores deben coincidir con la configuración de tu servidor MySQL local.

> **Nota:** Para un entorno de producción se recomienda no almacenar credenciales directamente en el código fuente y utilizar variables de entorno o archivos de configuración seguros.

---

## 🚀 Despliegue en Apache Tomcat

### 1. Importar el proyecto en Eclipse

1. Abrir **Eclipse Enterprise Edition**.
2. Seleccionar:

```text
File → Import → Existing Projects into Workspace
```

3. Seleccionar la carpeta:

```text
BibliotecaUNTEC
```

4. Finalizar la importación.

---

### 2. Verificar las librerías

Dentro de:

```text
src/main/webapp/WEB-INF/lib/
```

deben encontrarse las librerías necesarias, incluyendo:

```text
jstl-1.2.jar
mysql-connector-j-8.x.x.jar
```

La versión exacta del Connector/J puede variar dependiendo de la configuración utilizada.

---

### 3. Configurar Apache Tomcat

Se recomienda utilizar:

```text
Apache Tomcat 9.0
```

En Eclipse:

```text
Window → Preferences → Server → Runtime Environments
```

Agregar la instalación correspondiente de Tomcat.

---

### 4. Ejecutar la aplicación

Desde Eclipse:

1. Clic derecho sobre `index.jsp`.
2. Seleccionar:

```text
Run As → Run on Server
```

3. Seleccionar **Apache Tomcat 9.0**.
4. Iniciar el servidor.

La aplicación debería abrirse en el navegador mediante una dirección similar a:

```text
http://localhost:8080/BibliotecaUNTEC/
```

---

## 📦 Generación del archivo WAR

Para generar el archivo desplegable:

1. Clic derecho sobre el proyecto.
2. Seleccionar:

```text
Export → WAR file
```

3. Utilizar como nombre:

```text
BibliotecaUNTEC.war
```

4. Seleccionar la ubicación donde guardar el archivo.
5. Copiar el `.war` generado a:

```text
apache-tomcat/webapps/
```

Tomcat realizará automáticamente el despliegue de la aplicación.

---

## 🔐 Credenciales de Acceso

| Rol           | Usuario | Contraseña |
| ------------- | ------- | ---------- |
| Administrador | `admin` | `admin`    |

> **Importante:** Estas credenciales corresponden únicamente a los datos iniciales de prueba proporcionados para el proyecto. En un sistema real se recomienda utilizar contraseñas seguras y almacenarlas mediante mecanismos adecuados de protección.

---

## 📦 Entregables del Proyecto

El proyecto contempla los siguientes elementos:

* Aplicación web **Biblioteca Digital UNTEC**.
* Arquitectura **MVC**.
* Implementación del patrón **DAO**.
* Implementación del patrón **Singleton** para la conexión JDBC.
* Servlets para autenticación y gestión de libros.
* Vistas JSP con JSTL y Expression Language.
* Interfaz responsiva utilizando Bootstrap 5.
* Buscador dinámico mediante JavaScript.
* Base de datos MySQL.
* Script SQL para creación y carga inicial de datos.
* Librerías necesarias para JDBC y JSTL.
* Archivo `.war` para despliegue en Apache Tomcat.

---



