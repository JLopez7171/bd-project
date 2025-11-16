create database prontuario CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
use prontuario;

CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(15) NOT NULL,
    apellido VARCHAR(15) NOT NULL,
    ci VARCHAR(9) UNIQUE NOT NULL,
    sexo ENUM('H', 'M'),
    rango VARCHAR(20) NOT NULL, 
    jefatura VARCHAR(20),
    email VARCHAR(50) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    usuario_login VARCHAR(30) UNIQUE NOT NULL, 
    contrasena_hash VARCHAR(255) NOT NULL,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    ultimo_acceso DATETIME,
    estado ENUM('activo', 'suspendido', 'retirado') DEFAULT 'activo',
    nivel_acceso ENUM('basico', 'analista', 'administrador') DEFAULT 'basico',
    observaciones TEXT
);

CREATE TABLE imputado(
    id_imputado INT AUTO_INCREMENT PRIMARY KEY,
    ci VARCHAR(9) UNIQUE NOT NULL,        
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    alias VARCHAR(20),                          
    fecha_nacimiento DATE,
    sexo ENUM('M', 'F'),
    descripcion_fisica TEXT,
    antecedentes TEXT,
    peligrosidad ENUM('baja', 'media', 'alta') DEFAULT 'media',
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    usuario_registro INT,
    FOREIGN KEY (usuario_registro) REFERENCES usuario(id_usuario)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE prision (
    id_prision INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL, 
    tipo ENUM('penal', 'carcel', 'comisaria', 'centro de rehabilitacion') DEFAULT 'penal',
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    capacidad INT, 
    telefono VARCHAR(20),
    director VARCHAR(100),
    observaciones TEXT
);


CREATE TABLE antecedente (
    id_antecedente INT AUTO_INCREMENT PRIMARY KEY,
    id_imputado INT NOT NULL,
    tipo_delito VARCHAR(100) NOT NULL, 
    descripcion TEXT,  
    fecha_delito DATE,
    lugar VARCHAR(100),
    sentencia VARCHAR(200),
    estado_causa ENUM('abierta', 'en juicio', 'cerrada', 'absuelto') DEFAULT 'abierta',
    agente_registro INT, 
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (id_imputado) REFERENCES imputado(id_imputado)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (agente_registro) REFERENCES usuario(id_usuario)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE reclusion (
    id_reclusion INT AUTO_INCREMENT PRIMARY KEY,
    id_imputado INT NOT NULL,
    id_prision INT NOT NULL,
    fecha_ingreso DATE NOT NULL,
    fecha_salida DATE,     
    motivo ENUM('condena', 'prision preventiva', 'traslado', 'otros') DEFAULT 'condena',
    sentencia VARCHAR(255),   
    estado ENUM('activo', 'liberado', 'trasladado') DEFAULT 'activo',
    agente_registro INT, 
    observaciones TEXT,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_imputado) REFERENCES imputado(id_imputado)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_prision) REFERENCES prision(id_prision)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (agente_registro) REFERENCES usuario(id_usuario)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE movimiento_usuario (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo_accion ENUM(
        'inicio_sesion',
        'cierre_sesion',
        'busqueda',
        'alta_imputado',
        'modificacion_imputado',
        'eliminacion_imputado',
        'consulta_antecedentes',
        'registro_reclusion',
        'otros'
    ) NOT NULL,
    descripcion TEXT, 
    fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_origen VARCHAR(45),
    dispositivo VARCHAR(100),
    resultado ENUM('exitoso', 'fallido') DEFAULT 'exitoso',
    referencia_id INT, 
    tabla_referencia VARCHAR(50),
    
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


