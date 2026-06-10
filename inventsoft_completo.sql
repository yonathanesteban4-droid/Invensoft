-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-02-2026 a las 15:52:38
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `inventsoft`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alertas`
--

CREATE TABLE `alertas` (
  `id_alerta` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `mensaje` varchar(200) DEFAULT NULL,
  `nivel` enum('BAJO','CRITICO') DEFAULT NULL,
  `estado` enum('PENDIENTE','ATENDIDA') DEFAULT 'PENDIENTE',
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`) VALUES
(1, 'Acero', NULL),
(2, 'Pintura', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entradas`
--

CREATE TABLE `entradas` (
  `id_entrada` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `id_proveedor` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Disparadores `entradas`
--
DELIMITER $$
CREATE TRIGGER `trg_entrada_stock` AFTER INSERT ON `entradas` FOR EACH ROW BEGIN
    UPDATE materiales
    SET stock_actual = stock_actual + NEW.cantidad
    WHERE id_material = NEW.id_material;

    INSERT INTO historial_movimientos(id_material, tipo, cantidad)
    VALUES (NEW.id_material, 'ENTRADA', NEW.cantidad);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_movimientos`
--

CREATE TABLE `historial_movimientos` (
  `id_historial` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `tipo` enum('ENTRADA','SALIDA') NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materiales`
--

CREATE TABLE `materiales` (
  `id_material` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `unidad_medida` varchar(20) DEFAULT NULL,
  `stock_actual` int(11) DEFAULT 0,
  `stock_minimo` int(11) DEFAULT 0,
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materiales`
--

INSERT INTO `materiales` (`id_material`, `codigo`, `nombre`, `id_categoria`, `unidad_medida`, `stock_actual`, `stock_minimo`, `estado`) VALUES
(1, 'MAT-001', 'Lámina de acero', 1, 'UND', 50, 10, 'ACTIVO'),
(2, 'MAT-002', 'Pintura roja', 2, 'LITRO', 20, 5, 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `estado` enum('PENDIENTE','APROBADO','RECHAZADO') DEFAULT 'PENDIENTE',
  `origen` enum('MANUAL','AUTOMATICO') DEFAULT NULL,
  `observaciones` varchar(200) DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id_permiso` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id_proveedor` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id_proveedor`, `nombre`, `telefono`, `correo`) VALUES
(1, 'Proveedor General', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id_reporte` int(11) NOT NULL,
  `tipo_reporte` varchar(100) DEFAULT NULL,
  `formato` enum('PDF','EXCEL') DEFAULT NULL,
  `fecha_generacion` datetime DEFAULT current_timestamp(),
  `generado_por` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `responsables`
--

CREATE TABLE `responsables` (
  `id_responsable` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `cargo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `responsables`
--

INSERT INTO `responsables` (`id_responsable`, `nombre`, `cargo`) VALUES
(1, 'Juan Pérez', 'Operario');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`, `descripcion`) VALUES
(1, 'ADMIN', NULL),
(2, 'OPERARIO', NULL),
(3, 'COMPRAS', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol_permiso`
--

CREATE TABLE `rol_permiso` (
  `id_rol` int(11) NOT NULL,
  `id_permiso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salidas`
--

CREATE TABLE `salidas` (
  `id_salida` int(11) NOT NULL,
  `id_material` int(11) NOT NULL,
  `id_responsable` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Disparadores `salidas`
--
DELIMITER $$
CREATE TRIGGER `trg_salida_stock` AFTER INSERT ON `salidas` FOR EACH ROW BEGIN
    UPDATE materiales
    SET stock_actual = stock_actual - NEW.cantidad
    WHERE id_material = NEW.id_material;

    INSERT INTO historial_movimientos(id_material, tipo, cantidad)
    VALUES (NEW.id_material, 'SALIDA', NEW.cantidad);

    INSERT INTO alertas(id_material, mensaje, nivel)
    SELECT id_material, 'Stock por debajo del mínimo', 'BAJO'
    FROM materiales
    WHERE id_material = NEW.id_material
      AND stock_actual <= stock_minimo;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `correo`, `password`, `estado`, `fecha_creacion`) VALUES
(1, 'Administrador', 'admin@inventsoft.com', 'admin123', 'ACTIVO', '2026-02-14 09:25:43'),
(2, 'Operario', 'operario@inventsoft.com', 'operario123', 'ACTIVO', '2026-02-14 09:25:43'),
(3, 'Compras', 'compras@inventsoft.com', 'compras123', 'ACTIVO', '2026-02-14 09:25:43');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_rol`
--

CREATE TABLE `usuario_rol` (
  `id_usuario` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario_rol`
--

INSERT INTO `usuario_rol` (`id_usuario`, `id_rol`) VALUES
(1, 1),
(2, 2),
(3, 3);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_alertas_pendientes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_alertas_pendientes` (
`id_alerta` int(11)
,`material` varchar(100)
,`mensaje` varchar(200)
,`nivel` enum('BAJO','CRITICO')
,`fecha` datetime
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_historial_movimientos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_historial_movimientos` (
`id_historial` int(11)
,`material` varchar(100)
,`tipo` enum('ENTRADA','SALIDA')
,`cantidad` int(11)
,`fecha` datetime
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_stock_actual`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_stock_actual` (
`codigo` varchar(50)
,`nombre` varchar(100)
,`categoria` varchar(100)
,`stock_actual` int(11)
,`stock_minimo` int(11)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_alertas_pendientes`
--
DROP TABLE IF EXISTS `vw_alertas_pendientes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_alertas_pendientes`  AS SELECT `a`.`id_alerta` AS `id_alerta`, `m`.`nombre` AS `material`, `a`.`mensaje` AS `mensaje`, `a`.`nivel` AS `nivel`, `a`.`fecha` AS `fecha` FROM (`alertas` `a` join `materiales` `m` on(`a`.`id_material` = `m`.`id_material`)) WHERE `a`.`estado` = 'PENDIENTE' ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_historial_movimientos`
--
DROP TABLE IF EXISTS `vw_historial_movimientos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_historial_movimientos`  AS SELECT `h`.`id_historial` AS `id_historial`, `m`.`nombre` AS `material`, `h`.`tipo` AS `tipo`, `h`.`cantidad` AS `cantidad`, `h`.`fecha` AS `fecha` FROM (`historial_movimientos` `h` join `materiales` `m` on(`h`.`id_material` = `m`.`id_material`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_stock_actual`
--
DROP TABLE IF EXISTS `vw_stock_actual`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_stock_actual`  AS SELECT `m`.`codigo` AS `codigo`, `m`.`nombre` AS `nombre`, `c`.`nombre` AS `categoria`, `m`.`stock_actual` AS `stock_actual`, `m`.`stock_minimo` AS `stock_minimo` FROM (`materiales` `m` left join `categorias` `c` on(`m`.`id_categoria` = `c`.`id_categoria`)) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alertas`
--
ALTER TABLE `alertas`
  ADD PRIMARY KEY (`id_alerta`),
  ADD KEY `id_material` (`id_material`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_material` (`id_material`);

--
-- Indices de la tabla `entradas`
--
ALTER TABLE `entradas`
  ADD PRIMARY KEY (`id_entrada`),
  ADD KEY `id_material` (`id_material`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `historial_movimientos`
--
ALTER TABLE `historial_movimientos`
  ADD PRIMARY KEY (`id_historial`),
  ADD KEY `id_material` (`id_material`);

--
-- Indices de la tabla `materiales`
--
ALTER TABLE `materiales`
  ADD PRIMARY KEY (`id_material`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id_permiso`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id_proveedor`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id_reporte`),
  ADD KEY `generado_por` (`generado_por`);

--
-- Indices de la tabla `responsables`
--
ALTER TABLE `responsables`
  ADD PRIMARY KEY (`id_responsable`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `rol_permiso`
--
ALTER TABLE `rol_permiso`
  ADD PRIMARY KEY (`id_rol`,`id_permiso`),
  ADD KEY `id_permiso` (`id_permiso`);

--
-- Indices de la tabla `salidas`
--
ALTER TABLE `salidas`
  ADD PRIMARY KEY (`id_salida`),
  ADD KEY `id_material` (`id_material`),
  ADD KEY `id_responsable` (`id_responsable`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD PRIMARY KEY (`id_usuario`,`id_rol`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alertas`
--
ALTER TABLE `alertas`
  MODIFY `id_alerta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `entradas`
--
ALTER TABLE `entradas`
  MODIFY `id_entrada` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `historial_movimientos`
--
ALTER TABLE `historial_movimientos`
  MODIFY `id_historial` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `materiales`
--
ALTER TABLE `materiales`
  MODIFY `id_material` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id_permiso` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id_proveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id_reporte` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `responsables`
--
ALTER TABLE `responsables`
  MODIFY `id_responsable` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `salidas`
--
ALTER TABLE `salidas`
  MODIFY `id_salida` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alertas`
--
ALTER TABLE `alertas`
  ADD CONSTRAINT `alertas_ibfk_1` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`);

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`);

--
-- Filtros para la tabla `entradas`
--
ALTER TABLE `entradas`
  ADD CONSTRAINT `entradas_ibfk_1` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`),
  ADD CONSTRAINT `entradas_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `historial_movimientos`
--
ALTER TABLE `historial_movimientos`
  ADD CONSTRAINT `historial_movimientos_ibfk_1` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`);

--
-- Filtros para la tabla `materiales`
--
ALTER TABLE `materiales`
  ADD CONSTRAINT `materiales_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`);

--
-- Filtros para la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `reportes_ibfk_1` FOREIGN KEY (`generado_por`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `rol_permiso`
--
ALTER TABLE `rol_permiso`
  ADD CONSTRAINT `rol_permiso_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  ADD CONSTRAINT `rol_permiso_ibfk_2` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id_permiso`);

--
-- Filtros para la tabla `salidas`
--
ALTER TABLE `salidas`
  ADD CONSTRAINT `salidas_ibfk_1` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`),
  ADD CONSTRAINT `salidas_ibfk_2` FOREIGN KEY (`id_responsable`) REFERENCES `responsables` (`id_responsable`);

--
-- Filtros para la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD CONSTRAINT `usuario_rol_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `usuario_rol_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
-- ============================================================
--  INSERTAR DATOS — 5 registros por tabla
--  Base de datos: inventsoft
--  Estudiante: Yonathan Esteban Mendoza Cepeda
-- ============================================================

USE inventsoft;

-- ============================================================
-- 1. categorias
-- ============================================================
INSERT INTO categorias (nombre, descripcion) VALUES
('Tornillería',  'Pernos, tuercas y tornillos'),
('Eléctrico',    'Cables y conectores'),
('Herramientas', 'Herramientas manuales'),
('Químicos',     'Solventes y lubricantes'),
('Madera',       'Tableros y perfiles de madera');

-- ============================================================
-- 2. proveedores
-- ============================================================
INSERT INTO proveedores (nombre, telefono, correo) VALUES
('Aceros del Norte',  '3101112233', 'ventas@acerosnorte.com'),
('ElectroSupply',     '3204445566', 'info@electrosupply.com'),
('FerroTotal',        '3157778899', 'pedidos@ferrototal.com'),
('QuimiCo S.A.',      '3009990011', 'quimico@quimico.com'),
('MaderaSur',         '3122223344', 'maderasur@correo.com');

-- ============================================================
-- 3. responsables
-- ============================================================
INSERT INTO responsables (nombre, cargo) VALUES
('María López',   'Supervisora'),
('Carlos Ríos',   'Almacenista'),
('Ana Gómez',     'Jefe de Compras'),
('Luis Vargas',   'Operario'),
('Sofía Herrera', 'Coordinadora');

-- ============================================================
-- 4. roles
-- ============================================================
INSERT INTO roles (nombre, descripcion) VALUES
('SUPERVISOR',  'Supervisa las operaciones del almacén'),
('AUDITOR',     'Revisa y valida los movimientos'),
('LOGISTICA',   'Gestiona entradas y salidas'),
('SOPORTE',     'Soporte técnico del sistema'),
('CONSULTOR',   'Solo consulta información');

-- ============================================================
-- 5. permisos
-- ============================================================
INSERT INTO permisos (nombre, descripcion) VALUES
('VER_MATERIALES',   'Permite ver el listado de materiales'),
('EDITAR_MATERIALES','Permite editar materiales'),
('VER_REPORTES',     'Permite ver reportes'),
('GESTIONAR_USERS',  'Permite gestionar usuarios'),
('VER_ALERTAS',      'Permite ver alertas del sistema');

-- ============================================================
-- 6. materiales
-- ============================================================
INSERT INTO materiales (codigo, nombre, id_categoria, unidad_medida, stock_actual, stock_minimo, estado) VALUES
('MAT-010', 'Tornillo 1/2 x 2"',    1, 'UND',   200, 50,  'ACTIVO'),
('MAT-011', 'Cable eléctrico 12AWG', 2, 'METRO', 150, 30,  'ACTIVO'),
('MAT-012', 'Llave de tubo 12"',     3, 'UND',   20,  5,   'ACTIVO'),
('MAT-013', 'Thinner acrílico',      4, 'LITRO', 40,  10,  'ACTIVO'),
('MAT-014', 'Tablero MDF 15mm',      5, 'UND',   30,  8,   'ACTIVO');

-- ============================================================
-- 7. usuarios
-- ============================================================
INSERT INTO usuarios (nombre, correo, password, estado, fecha_creacion) VALUES
('Carlos Ramírez', 'carlos.ramirez@inventsoft.com', 'pass1234', 'ACTIVO',   '2025-01-10 08:00:00'),
('Ana Gómez',      'ana.gomez@inventsoft.com',      'pass1234', 'ACTIVO',   '2025-02-15 09:30:00'),
('Luis Martínez',  'luis.martinez@inventsoft.com',  'pass1234', 'INACTIVO', '2025-03-20 10:00:00'),
('Sofía Herrera',  'sofia.herrera@inventsoft.com',  'pass1234', 'ACTIVO',   '2025-04-05 11:15:00'),
('Diego Morales',  'diego.morales@inventsoft.com',  'pass1234', 'INACTIVO', '2025-05-12 07:45:00');

-- ============================================================
-- 8. pedidos
-- ============================================================
INSERT INTO pedidos (estado, origen, observaciones) VALUES
('PENDIENTE',  'MANUAL',     'Pedido urgente de tornillería'),
('APROBADO',   'AUTOMATICO', 'Reposición automática de cable'),
('RECHAZADO',  'MANUAL',     'Proveedor no disponible'),
('PENDIENTE',  'MANUAL',     'Solicitud de herramientas'),
('APROBADO',   'AUTOMATICO', 'Reposición de químicos');

-- ============================================================
-- 9. entradas
-- ============================================================
INSERT INTO entradas (id_material, id_proveedor, cantidad) VALUES
(1, 1, 100),
(2, 2, 50),
(3, 3, 30),
(4, 4, 20),
(5, 5, 15);

-- ============================================================
-- 10. salidas
-- ============================================================
INSERT INTO salidas (id_material, id_responsable, cantidad) VALUES
(1, 1, 10),
(2, 1, 5),
(3, 1, 3),
(4, 1, 2),
(5, 1, 1);

-- ============================================================
-- 11. alertas
-- ============================================================
INSERT INTO alertas (id_material, mensaje, nivel, estado) VALUES
(1, 'Stock de Lámina de acero por debajo del mínimo',   'BAJO',    'PENDIENTE'),
(2, 'Stock de Pintura roja en nivel crítico',            'CRITICO', 'PENDIENTE'),
(3, 'Stock de Tornillo 1/2 x 2" bajo',                  'BAJO',    'ATENDIDA'),
(4, 'Stock de Cable eléctrico bajo',                    'BAJO',    'PENDIENTE'),
(5, 'Stock de Llave de tubo en nivel crítico',          'CRITICO', 'ATENDIDA');

-- ============================================================
-- 12. historial_movimientos
-- ============================================================
INSERT INTO historial_movimientos (id_material, tipo, cantidad) VALUES
(1, 'ENTRADA', 100),
(2, 'ENTRADA', 50),
(1, 'SALIDA',  10),
(3, 'ENTRADA', 30),
(2, 'SALIDA',  5);

-- ============================================================
-- 13. detalle_pedido
-- ============================================================
INSERT INTO detalle_pedido (id_pedido, id_material, cantidad) VALUES
(1, 1, 50),
(1, 2, 20),
(2, 3, 10),
(3, 4, 15),
(4, 5, 8);

-- ============================================================
-- 14. rol_permiso
-- ============================================================
INSERT INTO rol_permiso (id_rol, id_permiso) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3),
(4, 5);

-- ============================================================
-- 15. usuario_rol
-- ============================================================
INSERT INTO usuario_rol (id_usuario, id_rol) VALUES
(4, 2),
(5, 3),
(6, 2),
(7, 3),
(8, 1);

-- ============================================================
-- 16. reportes
-- ============================================================
INSERT INTO reportes (tipo_reporte, formato, generado_por) VALUES
('Reporte de stock actual',        'PDF',   1),
('Reporte de entradas del mes',    'EXCEL', 1),
('Reporte de salidas del mes',     'PDF',   2),
('Reporte de alertas pendientes',  'EXCEL', 3),
('Reporte de movimientos anuales', 'PDF',   1);

-- ============================================================
-- FIN
-- ============================================================
