-- Esquema de la base de datos (solo estructura, sin datos)

CREATE TABLE `registro` (
  `PacienteID` bigint NOT NULL,
  `Nombre` varchar(255) DEFAULT NULL,
  `Apellidos` varchar(255) DEFAULT NULL,
  `NumeroSeguroSocial` bigint DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Contrasena` varchar(255) DEFAULT NULL,
  `avatar` longblob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `registroconsulta` (
  `ConsultaID` int NOT NULL,
  `PacienteID` bigint DEFAULT NULL,
  `TipoConsulta` varchar(255) DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Hora` time DEFAULT NULL,
  `Nota` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `registroglucosa` (
  `GlucosaID` int NOT NULL,
  `PacienteID` bigint DEFAULT NULL,
  `Hora` time DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `TipoToma` varchar(255) DEFAULT NULL,
  `NivelGlucosa` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `RegistroMedicamentos` (
  `MedicamentoID` int NOT NULL,
  `PacienteID` bigint DEFAULT NULL,
  `NombreMedicamento` varchar(255) DEFAULT NULL,
  `DiasToma` varchar(255) DEFAULT NULL,
  `Hora` time DEFAULT NULL,
  `Dosis` varchar(255) DEFAULT NULL,
  `TipoMedicamento` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE `registropeso` (
  `PesoID` int NOT NULL,
  `PacienteID` bigint DEFAULT NULL,
  `Peso` decimal(6,3) DEFAULT NULL,
  `Fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
