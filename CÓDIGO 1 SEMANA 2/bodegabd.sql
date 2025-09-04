-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-09-2025 a las 18:30:42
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
-- Base de datos: `bodegabd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente1`
--

CREATE TABLE `cliente1` (
  `id_Cliente` int(11) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Direccion` varchar(45) NOT NULL,
  `Telefono` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente1`
--

INSERT INTO `cliente1` (`id_Cliente`, `Nombre`, `Direccion`, `Telefono`) VALUES
(1, 'Juan Pérez', 'Av. Perú 123', '987654321'),
(2, 'María López', 'Calle Lima 456', '945123678'),
(3, 'Carlos Torres', 'Jr. Amazonas 789', '912345678'),
(4, 'Ana Castillo', 'Av. Arequipa 1000', '999888777'),
(5, 'Luis Ramírez', 'Calle Piura 222', '933222444');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle`
--

CREATE TABLE `detalle` (
  `id_Detalle` int(11) NOT NULL,
  `id_Factura` int(11) NOT NULL,
  `id_Producto` int(11) NOT NULL,
  `Cantidad` int(11) NOT NULL,
  `Total` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle`
--

INSERT INTO `detalle` (`id_Detalle`, `id_Factura`, `id_Producto`, `Cantidad`, `Total`) VALUES
(7, 1, 1, 2, 31),
(8, 1, 2, 1, 36),
(9, 1, 3, 1, 84),
(10, 2, 2, 2, 72),
(11, 2, 3, 1, 249),
(12, 3, 1, 1, 16),
(13, 3, 2, 1, 36),
(14, 3, 3, 1, 34);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `id_Factura` int(11) NOT NULL,
  `id_Cliente` int(11) DEFAULT NULL,
  `Fecha` date NOT NULL,
  `Total` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`id_Factura`, `id_Cliente`, `Fecha`, `Total`) VALUES
(1, NULL, '2025-09-01', 151),
(2, NULL, '2025-09-02', 321),
(3, NULL, '2025-09-03', 85);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_Producto` int(11) NOT NULL,
  `Precio_Venta` decimal(10,0) NOT NULL,
  `Nombre` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_Producto`, `Precio_Venta`, `Nombre`) VALUES
(1, 16, 'Mouse Óptico'),
(2, 36, 'Teclado USB'),
(3, 250, 'Monitor LED 24”'),
(4, 1200, 'Laptop Lenovo'),
(5, 850, 'Impresora HP'),
(6, 20, 'USB 32GB'),
(7, 55, 'Audífonos Inalámbricos'),
(8, 23, 'Mouse Pad Gamer'),
(9, 135, 'Router WiFi TP-Link'),
(10, 75, 'Parlantes Logitech'),
(11, 560, 'Tablet Samsung'),
(12, 990, 'iPhone XR'),
(13, 380, 'Disco Duro 1TB'),
(14, 145, 'Memoria RAM 8GB'),
(15, 220, 'Fuente de Poder 650W'),
(16, 340, 'Placa Madre ASUS'),
(17, 1990, 'PC Gamer'),
(18, 425, 'Smartwatch Huawei'),
(19, 310, 'Cámara Web Full HD'),
(20, 50, 'Cable HDMI'),
(21, 140, 'Case ATX'),
(22, 75, 'Teclado Mecánico RGB'),
(23, 680, 'Silla Gamer'),
(24, 260, 'SSD 500GB'),
(25, 1150, 'Televisor 50” Samsung'),
(26, 120, 'Ventilador CPU RGB'),
(27, 480, 'Tarjeta Gráfica GTX 1650'),
(28, 2490, 'MacBook Air'),
(29, 160, 'Micrófono Profesional'),
(30, 40, 'Hub USB 4 Puertos'),
(31, 210, 'Bocina Bluetooth JBL'),
(32, 75, 'Memoria USB 64GB'),
(33, 300, 'Disco Duro SSD 1TB'),
(34, 180, 'Teclado Inalámbrico'),
(35, 350, 'Impresora Multifuncional'),
(36, 20, 'Cable VGA'),
(37, 95, 'Cargador Portátil 20000mAh'),
(38, 70, 'Receptor Bluetooth'),
(39, 260, 'Tablet Lenovo 10”'),
(40, 1490, 'Laptop HP Pavilion'),
(41, 230, 'Impresora Epson EcoTank'),
(42, 210, 'Disco Externo 2TB'),
(43, 330, 'Placa Madre MSI'),
(44, 120, 'Parlantes Bluetooth Sony'),
(45, 420, 'Smartphone Xiaomi Redmi'),
(46, 99, 'Auriculares Gaming'),
(47, 450, 'Monitor Curvo Samsung 27”'),
(48, 65, 'Teclado Flexible'),
(49, 15, 'Cable USB Tipo C'),
(50, 135, 'Mouse Gamer RGB'),
(51, 85, 'Parlantes 2.1 Edifier'),
(52, 195, 'Cámara IP de Seguridad'),
(53, 25, 'Memoria MicroSD 64GB'),
(54, 45, 'Cargador USB 5 Puertos'),
(55, 78, 'Soporte para Laptop'),
(56, 155, 'Teclado Mecánico Redragon'),
(57, 850, 'Proyector Portátil'),
(58, 75, 'Auriculares Inalámbricos Sony'),
(59, 320, 'Tarjeta Madre Gigabyte'),
(60, 95, 'Ventilador de Escritorio USB'),
(61, 420, 'Tablet Huawei 10”'),
(62, 210, 'Monitor LG 22”'),
(63, 199, 'Disco Externo SSD 500GB'),
(64, 65, 'Mouse Vertical Ergonómico'),
(65, 115, 'Webcam Logitech C920'),
(66, 235, 'Impresora Canon Pixma'),
(67, 370, 'Cámara Digital Nikon'),
(68, 110, 'Smartwatch Xiaomi'),
(69, 155, 'Auriculares Corsair'),
(70, 175, 'Parlante Inteligente Alexa'),
(71, 250, 'Router Mesh WiFi'),
(72, 1290, 'Laptop Acer Aspire'),
(73, 2990, 'iMac Apple 24”'),
(74, 199, 'Monitor Dell 24”'),
(75, 145, 'Teclado Razer Huntsman'),
(76, 410, 'Tablet Amazon Fire HD'),
(77, 220, 'Micrófono Blue Yeti'),
(78, 35, 'Cable DisplayPort'),
(79, 490, 'Impresora Fotográfica Canon'),
(80, 155, 'Parlantes Gamer RGB'),
(81, 325, 'Cámara GoPro Hero'),
(82, 65, 'Hub HDMI 4K');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente1`
--
ALTER TABLE `cliente1`
  ADD PRIMARY KEY (`id_Cliente`);

--
-- Indices de la tabla `detalle`
--
ALTER TABLE `detalle`
  ADD PRIMARY KEY (`id_Detalle`),
  ADD KEY `id_Factura` (`id_Factura`),
  ADD KEY `id_Producto` (`id_Producto`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`id_Factura`),
  ADD KEY `id_Cliente` (`id_Cliente`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_Producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente1`
--
ALTER TABLE `cliente1`
  MODIFY `id_Cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `detalle`
--
ALTER TABLE `detalle`
  MODIFY `id_Detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `id_Factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id_Producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle`
--
ALTER TABLE `detalle`
  ADD CONSTRAINT `detalle_ibfk_1` FOREIGN KEY (`id_Factura`) REFERENCES `factura` (`id_Factura`),
  ADD CONSTRAINT `detalle_ibfk_2` FOREIGN KEY (`id_Producto`) REFERENCES `producto` (`id_Producto`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`id_Cliente`) REFERENCES `cliente1` (`id_Cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
