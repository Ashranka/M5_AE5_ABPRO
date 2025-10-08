#  Sistema de Gestión de Productos - Patrón MVC
## Andrea Correa y Andres Shranka
Aplicación web desarrollada con **Java Servlets**, **JSP** y **MySQL** siguiendo el patrón de diseño **Modelo-Vista-Controlador (MVC)**.

---

## 📋 Características

- ✅ Sistema de login con sesiones
- ✅ CRUD completo de productos (Crear, Leer, Actualizar, Eliminar)
- ✅ Dashboard con listado de productos
- ✅ Interfaz responsive con Bootstrap 5

---

## 🗄️ Configuración de Base de Datos

### 1. Crear la base de datos

Ejecuta este script SQL en MySQL:

```sql
CREATE DATABASE IF NOT EXISTS tienda_db;
USE tienda_db;

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nombre_completo VARCHAR(100),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Usuario de prueba (password: admin123)
INSERT INTO usuarios (username, password, nombre_completo) 
VALUES ('adminusuarios', 'admin123', 'Administrador');

-- Productos de ejemplo
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Laptop Dell', 'Laptop Dell Inspiron 15', 899.99, 10),
('Mouse Logitech', 'Mouse inalámbrico Logitech MX', 49.99, 25),
('Teclado Mecánico', 'Teclado mecánico RGB', 79.99, 15);
```

### 2. Configurar credenciales

Edita `DatabaseConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/tienda_db";
private static final String USER = "root";        // Tu usuario MySQL
private static final String PASSWORD = "root";    // Tu contraseña MySQL
```

---

## 🚀 Instalación y Ejecución

### Requisitos previos
- ✅ JDK 11 o superior
- ✅ Apache Tomcat 9
- ✅ MySQL Server
- ✅ IDE (IntelliJ IDEA, Eclipse, NetBeans)

### Pasos:

1. **Clonar o descargar el proyecto**

2. **Ejecutar el script SQL** (crear base de datos y tablas)

3. **Agregar el driver MySQL** en `WEB-INF/lib/`:
    - Descargar: [mysql-connector-j-8.0.33.jar](https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar)

4. **Configurar Tomcat** en tu IDE

5. **Desplegar la aplicación** en Tomcat

6. **Acceder a la aplicación:**
   ```
   http://localhost:8080/tienda_mvc_war_exploded/login
   ```

---

## 🔐 Credenciales de Acceso

```
Usuario: adminusuarios
Contraseña: admin123
```

---

## 📱 Funcionalidades

### 1. Login
- Autenticación de usuarios
- Validación de credenciales
- Creación de sesión

### 2. Dashboard
- Listado de todos los productos
- Visualización de: ID, Nombre, Descripción, Precio
- Botones de acción: Editar y Eliminar

### 3. Agregar Producto
- Formulario para crear nuevos productos
- Campos: Nombre, Descripción, Precio
- Validación de datos

### 4. Editar Producto
- Modificar información de productos existentes
- Formulario precargado con datos actuales

### 5. Eliminar Producto
- Confirmación antes de eliminar
- Eliminación permanente de la base de datos

---

## 🎯 Patrón MVC Implementado

### **Modelo** (Model)
- `Producto.java` - Entidad producto con getters/setters
- `Usuario.java` - Entidad usuario con método de login

### **Vista** (View)
- `login.jsp` - Interfaz de login
- `dashboard.jsp` - Listado de productos
- `agregarProducto.jsp` - Formulario de creación
- `editarProducto.jsp` - Formulario de edición

### **Controlador** (Controller)
- `LoginController.java` - Gestiona autenticación
- `ProductoController.java` - Gestiona operaciones CRUD

