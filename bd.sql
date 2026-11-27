-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: trabajo_especial_titulacion
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `trabajo_especial_titulacion`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `trabajo_especial_titulacion` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `trabajo_especial_titulacion`;

--
-- Table structure for table `carreras`
--

DROP TABLE IF EXISTS `carreras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `carreras` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `carrera` varchar(100) NOT NULL,
  `facultad_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `careers_power_id_foreign` (`facultad_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carreras`
--

LOCK TABLES `carreras` WRITE;
/*!40000 ALTER TABLE `carreras` DISABLE KEYS */;
INSERT INTO `carreras` VALUES (1,'Licenciatura en Administración',1);
INSERT INTO `carreras` VALUES (2,'Licenciatura en Contaduría Pública',1);
INSERT INTO `carreras` VALUES (3,'Licenciatura en Gerencia de Recursos Humanos',1);
INSERT INTO `carreras` VALUES (4,'Licenciatura en Educación Integral',2);
INSERT INTO `carreras` VALUES (5,'Licenciatura en Educación Preescolar',2);
INSERT INTO `carreras` VALUES (6,'Ingeniería en Computación',3);
INSERT INTO `carreras` VALUES (7,'Ingeniería en Sistemas',3);
/*!40000 ALTER TABLE `carreras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facultades`
--

DROP TABLE IF EXISTS `facultades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `facultades` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `facultad` varchar(100) NOT NULL,
  `siglas` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facultades`
--

LOCK TABLES `facultades` WRITE;
/*!40000 ALTER TABLE `facultades` DISABLE KEYS */;
INSERT INTO `facultades` VALUES (1,'Facultad de Ciencias Económicas y Sociales','FACES');
INSERT INTO `facultades` VALUES (2,'Facultad de Humanidades, Arte y Educación','FHAE');
INSERT INTO `facultades` VALUES (3,'Facultad de Ingeniería','FING');
/*!40000 ALTER TABLE `facultades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lineas_ambitos`
--

DROP TABLE IF EXISTS `lineas_ambitos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lineas_ambitos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_ambito_matriz` (`matriz_id`),
  CONSTRAINT `fk_ambito_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lineas_ambitos`
--

LOCK TABLES `lineas_ambitos` WRITE;
/*!40000 ALTER TABLE `lineas_ambitos` DISABLE KEYS */;
INSERT INTO `lineas_ambitos` VALUES (1,1,'Social');
INSERT INTO `lineas_ambitos` VALUES (2,1,'Organizacional');
INSERT INTO `lineas_ambitos` VALUES (3,1,'Educativo');
INSERT INTO `lineas_ambitos` VALUES (4,1,'Tecnológico');
INSERT INTO `lineas_ambitos` VALUES (5,3,'Organizacional');
INSERT INTO `lineas_ambitos` VALUES (6,3,'Educativo');
INSERT INTO `lineas_ambitos` VALUES (7,3,'Tecnológico');
INSERT INTO `lineas_ambitos` VALUES (8,4,'Social');
INSERT INTO `lineas_ambitos` VALUES (9,4,'Organizacional');
INSERT INTO `lineas_ambitos` VALUES (10,4,'Educativo');
INSERT INTO `lineas_ambitos` VALUES (11,4,'Tecnológico');
/*!40000 ALTER TABLE `lineas_ambitos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lineas_matrices`
--

DROP TABLE IF EXISTS `lineas_matrices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lineas_matrices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lineas_matrices`
--

LOCK TABLES `lineas_matrices` WRITE;
/*!40000 ALTER TABLE `lineas_matrices` DISABLE KEYS */;
INSERT INTO `lineas_matrices` VALUES (1,'Gerencia y Gestión');
INSERT INTO `lineas_matrices` VALUES (2,'Valores');
INSERT INTO `lineas_matrices` VALUES (3,'Creatividad, Innovación y Emprendimiento');
INSERT INTO `lineas_matrices` VALUES (4,'Integración Social');
INSERT INTO `lineas_matrices` VALUES (5,'Desarrollo Ambiocéntrico');
INSERT INTO `lineas_matrices` VALUES (6,'Tecnologías');
INSERT INTO `lineas_matrices` VALUES (7,'Complejidad');
INSERT INTO `lineas_matrices` VALUES (8,'Desarrollo Biopsicosocial del individuo');
/*!40000 ALTER TABLE `lineas_matrices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lineas_operativas`
--

DROP TABLE IF EXISTS `lineas_operativas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lineas_operativas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `potencial_id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_operativa_potencial` (`potencial_id`),
  CONSTRAINT `fk_operativa_potencial` FOREIGN KEY (`potencial_id`) REFERENCES `lineas_potenciales` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lineas_operativas`
--

LOCK TABLES `lineas_operativas` WRITE;
/*!40000 ALTER TABLE `lineas_operativas` DISABLE KEYS */;
INSERT INTO `lineas_operativas` VALUES (1,1,'Planificación Social');
INSERT INTO `lineas_operativas` VALUES (2,1,'Gestión local, ciudadanía y regímenes políticos');
INSERT INTO `lineas_operativas` VALUES (3,1,'Gasto social, pobreza y marginalidad');
INSERT INTO `lineas_operativas` VALUES (4,1,'Políticas Públicas');
INSERT INTO `lineas_operativas` VALUES (5,1,'Desarrollo Comunitario');
INSERT INTO `lineas_operativas` VALUES (6,1,'Contraloría Social');
INSERT INTO `lineas_operativas` VALUES (7,1,'Participación Ciudadana y Organizaciones Sociales');
INSERT INTO `lineas_operativas` VALUES (8,2,'Entorno empresarial');
INSERT INTO `lineas_operativas` VALUES (9,2,'Dirección y Planificación estratégica');
INSERT INTO `lineas_operativas` VALUES (10,2,'Estrategias empresariales');
INSERT INTO `lineas_operativas` VALUES (11,2,'Sostenibilidad Empresarial');
INSERT INTO `lineas_operativas` VALUES (12,2,'Sistemas de Información Gerencial');
INSERT INTO `lineas_operativas` VALUES (13,2,'Sistema de Gestión de la Calidad');
INSERT INTO `lineas_operativas` VALUES (14,2,'Cultura Organizacional');
INSERT INTO `lineas_operativas` VALUES (15,2,'Estilo Gerencial');
INSERT INTO `lineas_operativas` VALUES (16,2,'Clima Organizacional');
INSERT INTO `lineas_operativas` VALUES (17,2,'Motivación Laboral');
INSERT INTO `lineas_operativas` VALUES (18,2,'Inteligencia Emocional');
INSERT INTO `lineas_operativas` VALUES (19,2,'Riesgos Psicosociales laborales');
INSERT INTO `lineas_operativas` VALUES (20,3,'Aprendizaje organizacional');
INSERT INTO `lineas_operativas` VALUES (21,3,'Pensamiento Estratégico');
INSERT INTO `lineas_operativas` VALUES (22,3,'Reingeniería de los procesos');
INSERT INTO `lineas_operativas` VALUES (23,3,'Comunicación Organizacional');
INSERT INTO `lineas_operativas` VALUES (24,3,'Gestión por Competencias');
INSERT INTO `lineas_operativas` VALUES (25,3,'Gestión del Conocimiento');
INSERT INTO `lineas_operativas` VALUES (26,3,'Sistemas de Información Administrativo y Contable');
INSERT INTO `lineas_operativas` VALUES (27,4,'Satisfacción laboral');
INSERT INTO `lineas_operativas` VALUES (28,4,'Equipos de alto desempeño en la organización (Coaching (entrenamiento), Programación Neurolingüística (PNL) Liderazgo, Comunicación)');
INSERT INTO `lineas_operativas` VALUES (29,4,'Gestión de Empleo');
INSERT INTO `lineas_operativas` VALUES (30,4,'Formación y Desarrollo del Recurso Humano');
INSERT INTO `lineas_operativas` VALUES (31,4,'Evaluación del Desempeño');
INSERT INTO `lineas_operativas` VALUES (32,4,'Compensación Salarial');
INSERT INTO `lineas_operativas` VALUES (33,4,'Seguridad Social');
INSERT INTO `lineas_operativas` VALUES (34,4,'Salud Ocupacional');
INSERT INTO `lineas_operativas` VALUES (35,4,'Riesgos Ocupacionales');
INSERT INTO `lineas_operativas` VALUES (36,4,'Bienestar Social');
INSERT INTO `lineas_operativas` VALUES (37,5,'Gestión de riesgo');
INSERT INTO `lineas_operativas` VALUES (38,5,'Ambiente de control');
INSERT INTO `lineas_operativas` VALUES (39,5,'Evaluación de riesgo');
INSERT INTO `lineas_operativas` VALUES (40,5,'Actividades de Control');
INSERT INTO `lineas_operativas` VALUES (41,5,'Información y Comunicación');
INSERT INTO `lineas_operativas` VALUES (42,5,'Supervisión y seguimiento del sistema de control interno');
INSERT INTO `lineas_operativas` VALUES (43,5,'Sistema de información bajo ambiente COSO');
INSERT INTO `lineas_operativas` VALUES (44,5,'Nuevas tendencias Gerenciales para evaluar el Control interno');
INSERT INTO `lineas_operativas` VALUES (45,6,'Cultura Tributaria');
INSERT INTO `lineas_operativas` VALUES (46,6,'Planificación Tributaria');
INSERT INTO `lineas_operativas` VALUES (47,6,'Nuevas tendencia Gerenciales Tributaria');
INSERT INTO `lineas_operativas` VALUES (48,6,'Contribuciones parafiscales');
INSERT INTO `lineas_operativas` VALUES (49,6,'Normativas tributarias');
INSERT INTO `lineas_operativas` VALUES (50,7,'Normas Internacionales de Información Financiera (NIIF)');
INSERT INTO `lineas_operativas` VALUES (51,7,'Contabilidad de Costos');
INSERT INTO `lineas_operativas` VALUES (52,7,'Gestión de Presupuesto');
INSERT INTO `lineas_operativas` VALUES (53,7,'Contabilidad e Inflación');
INSERT INTO `lineas_operativas` VALUES (54,7,'Procedimiento Contables');
INSERT INTO `lineas_operativas` VALUES (55,7,'Análisis de los Estados Financiero');
INSERT INTO `lineas_operativas` VALUES (56,8,'Normas Internacionales de Auditoria (NIA)');
INSERT INTO `lineas_operativas` VALUES (57,8,'Control de calidad para el trabajo de auditoria');
INSERT INTO `lineas_operativas` VALUES (58,8,'Auditoría Externa');
INSERT INTO `lineas_operativas` VALUES (59,8,'Auditoría Interna');
INSERT INTO `lineas_operativas` VALUES (60,8,'Auditoria Forense');
INSERT INTO `lineas_operativas` VALUES (61,8,'Auditoria de sistema');
INSERT INTO `lineas_operativas` VALUES (62,8,'Auditoria de Control');
INSERT INTO `lineas_operativas` VALUES (63,9,'Planificación Estratégica de Mercadeo');
INSERT INTO `lineas_operativas` VALUES (64,9,'Investigación de Mercados');
INSERT INTO `lineas_operativas` VALUES (65,9,'Comportamiento del Consumidor');
INSERT INTO `lineas_operativas` VALUES (66,9,'Productos, Bienes y Servicios');
INSERT INTO `lineas_operativas` VALUES (67,9,'Mercadotecnia Ecológica');
INSERT INTO `lineas_operativas` VALUES (68,9,'Mercadotecnia Social');
INSERT INTO `lineas_operativas` VALUES (69,9,'Mercadotecnia Política');
INSERT INTO `lineas_operativas` VALUES (70,9,'Mercadotecnia Deportiva');
INSERT INTO `lineas_operativas` VALUES (71,9,'Mercadotecnia Educativa');
INSERT INTO `lineas_operativas` VALUES (72,9,'Nuevas tendencias del mercadeo (Endomarketing, Neuromarketing, Etnomarketing, Mercadeo Sensorial, Mercadeo Experiencial, Mercadeo Viral)');
INSERT INTO `lineas_operativas` VALUES (73,10,'Gerencia, innovación y procesos educativos');
INSERT INTO `lineas_operativas` VALUES (74,10,'Competitividad y gestión educativa');
INSERT INTO `lineas_operativas` VALUES (75,10,'Gestión del talento humano en educación');
INSERT INTO `lineas_operativas` VALUES (76,10,'Innovaciones y modelos curriculares');
INSERT INTO `lineas_operativas` VALUES (77,10,'Emprendimiento y formación del gerente educativo');
INSERT INTO `lineas_operativas` VALUES (78,10,'Creatividad y desarrollo cognitivo en la gestión educativa');
INSERT INTO `lineas_operativas` VALUES (79,10,'Gerencia educativa y Planificación Familiar');
INSERT INTO `lineas_operativas` VALUES (80,10,'Modelos organizacionales e innovación');
INSERT INTO `lineas_operativas` VALUES (81,11,'Paradigmas y modelos de evaluación en las instituciones educativas');
INSERT INTO `lineas_operativas` VALUES (82,11,'Metodologías e indicadores de gestión para la evaluación organizacional');
INSERT INTO `lineas_operativas` VALUES (83,11,'Factores de Deserción Educativa');
INSERT INTO `lineas_operativas` VALUES (84,11,'Calidad y productividad de las instituciones educativas');
INSERT INTO `lineas_operativas` VALUES (85,11,'Desarrollo de competencias emprendedoras y evaluación institucional');
INSERT INTO `lineas_operativas` VALUES (86,11,'Evaluación institucional y procesos de gestión');
INSERT INTO `lineas_operativas` VALUES (87,11,'Liderazgo, docencia y evaluación institucional');
INSERT INTO `lineas_operativas` VALUES (88,12,'Gerencia de aula y aprendizaje');
INSERT INTO `lineas_operativas` VALUES (89,12,'Calidad y praxis educativa');
INSERT INTO `lineas_operativas` VALUES (90,12,'Innovación, métodos y estilos de aprendizajes');
INSERT INTO `lineas_operativas` VALUES (91,12,'Evaluación docente y aprendizaje');
INSERT INTO `lineas_operativas` VALUES (92,12,'Gestión de la diversidad e interculturalidad');
INSERT INTO `lineas_operativas` VALUES (93,12,'Modelos didácticos, innovación y aprendizajes significativos');
INSERT INTO `lineas_operativas` VALUES (94,12,'Gestión y orientación educativa');
INSERT INTO `lineas_operativas` VALUES (95,12,'Gerencia, estrategias y recursos instruccionales');
INSERT INTO `lineas_operativas` VALUES (96,12,'Gestión docente, estrategias e instrumentos para la evaluación de los aprendizajes');
INSERT INTO `lineas_operativas` VALUES (97,13,'Aprendizaje tecnológico');
INSERT INTO `lineas_operativas` VALUES (98,13,'Adaptación, asimilación y transferencia de tecnología');
INSERT INTO `lineas_operativas` VALUES (99,13,'Vigilancia Tecnológica');
INSERT INTO `lineas_operativas` VALUES (100,14,'Tecnología open source y filosofía de software libre');
INSERT INTO `lineas_operativas` VALUES (101,14,'Metodologías de desarrollo de software');
INSERT INTO `lineas_operativas` VALUES (102,14,'Repositorios digitales');
INSERT INTO `lineas_operativas` VALUES (103,14,'Estructuras de datos');
INSERT INTO `lineas_operativas` VALUES (104,14,'Realidad aumentada y virtual');
INSERT INTO `lineas_operativas` VALUES (105,14,'Representación de imágenes');
INSERT INTO `lineas_operativas` VALUES (106,14,'Representación de modelos matemáticos');
INSERT INTO `lineas_operativas` VALUES (107,14,'Algoritmos y combinatorias');
INSERT INTO `lineas_operativas` VALUES (108,15,'Práctica de Valores');
INSERT INTO `lineas_operativas` VALUES (109,15,'Ética y Moral');
INSERT INTO `lineas_operativas` VALUES (110,15,'Formación en Valores');
INSERT INTO `lineas_operativas` VALUES (111,15,'Conciencia Ciudadana');
INSERT INTO `lineas_operativas` VALUES (112,15,'Familia y sociedad');
INSERT INTO `lineas_operativas` VALUES (113,15,'Ética en la Praxis Profesional');
INSERT INTO `lineas_operativas` VALUES (114,15,'Propiedad Intelectual');
INSERT INTO `lineas_operativas` VALUES (115,15,'Propiedad Industrial');
INSERT INTO `lineas_operativas` VALUES (116,16,'Ruta de Buen trato');
INSERT INTO `lineas_operativas` VALUES (117,16,'Acuerdos de Convivencia');
INSERT INTO `lineas_operativas` VALUES (118,16,'Resolución de Conflictos');
INSERT INTO `lineas_operativas` VALUES (119,16,'Participación Ciudadana');
INSERT INTO `lineas_operativas` VALUES (120,17,'Nuevas ideas de negocios');
INSERT INTO `lineas_operativas` VALUES (121,17,'Metodologías de emprendimiento');
INSERT INTO `lineas_operativas` VALUES (122,17,'Iniciativas empresariales sustentables');
INSERT INTO `lineas_operativas` VALUES (123,17,'Reingeniería de negocios');
INSERT INTO `lineas_operativas` VALUES (124,17,'Nuevos métodos organizacionales');
INSERT INTO `lineas_operativas` VALUES (125,17,'Reingeniería de procesos: Logísticos, de producción, de distribución, Informáticos');
INSERT INTO `lineas_operativas` VALUES (126,18,'Patrimonio artístico');
INSERT INTO `lineas_operativas` VALUES (127,18,'Manifestaciones artísticas');
INSERT INTO `lineas_operativas` VALUES (128,19,'TIC y educación');
INSERT INTO `lineas_operativas` VALUES (129,19,'Tecnología y proyectos escolares');
INSERT INTO `lineas_operativas` VALUES (130,19,'Recursos tecnológicos y espacios digitales para el aprendizaje');
INSERT INTO `lineas_operativas` VALUES (131,19,'Innovación y modelos de enseñanza - aprendizaje');
INSERT INTO `lineas_operativas` VALUES (132,19,'Modelos, enfoques y programas de evaluación a través de las TIC');
INSERT INTO `lineas_operativas` VALUES (133,19,'Procesos en la tutoría académica virtual');
INSERT INTO `lineas_operativas` VALUES (134,19,'Didáctica y gestión tecnológica');
INSERT INTO `lineas_operativas` VALUES (135,19,'Tecnología educativa y sociedad');
INSERT INTO `lineas_operativas` VALUES (136,20,'Desarrollo de nuevos productos o servicios tecnológicos');
INSERT INTO `lineas_operativas` VALUES (137,21,'Resiliencia en las personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (138,21,'Emprendimientos en personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (139,21,'Normativa legal para la inserción de personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (140,22,'Genocidio');
INSERT INTO `lineas_operativas` VALUES (141,22,'Políticas públicas culturales');
INSERT INTO `lineas_operativas` VALUES (142,22,'Interculturalidad');
INSERT INTO `lineas_operativas` VALUES (143,22,'Multiculturalidad');
INSERT INTO `lineas_operativas` VALUES (144,22,'Manifestaciones culturales');
INSERT INTO `lineas_operativas` VALUES (145,23,'Inserción laboral de las personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (146,23,'Accesibilidad para las personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (147,24,'Gestión de aula y discapacidad');
INSERT INTO `lineas_operativas` VALUES (148,24,'Integración y Gestión Directiva');
INSERT INTO `lineas_operativas` VALUES (149,25,'Accesibilidad tecnológica para personas con discapacidad');
INSERT INTO `lineas_operativas` VALUES (150,26,'Formación para la Preservación del ambiente');
INSERT INTO `lineas_operativas` VALUES (151,26,'Compromiso socioambiental');
INSERT INTO `lineas_operativas` VALUES (152,26,'Procedimientos medioambientales');
INSERT INTO `lineas_operativas` VALUES (153,26,'Sensibilización medioambiental');
INSERT INTO `lineas_operativas` VALUES (154,26,'Reciclaje de desechos');
INSERT INTO `lineas_operativas` VALUES (155,27,'Planificación de la Responsabilidad Social');
INSERT INTO `lineas_operativas` VALUES (156,27,'Modalidades de Responsabilidad Social (Universitaria, Ambiental, Corporativa o Empresarial, Tecnológica, Interna y Externa)');
INSERT INTO `lineas_operativas` VALUES (157,27,'Iniciativas para la Responsabilidad Social');
INSERT INTO `lineas_operativas` VALUES (158,27,'Activos intangibles en la Responsabilidad Social Empresarial');
INSERT INTO `lineas_operativas` VALUES (159,27,'Comunicación del Compromiso Social');
INSERT INTO `lineas_operativas` VALUES (160,27,'Rendición de Cuentas de las Responsabilidad Social');
INSERT INTO `lineas_operativas` VALUES (161,28,'Emprendimiento social en Educación');
INSERT INTO `lineas_operativas` VALUES (162,28,'Prevención y reinserción social');
INSERT INTO `lineas_operativas` VALUES (163,28,'Programa y proyecto social');
INSERT INTO `lineas_operativas` VALUES (164,28,'Prácticas innovadoras para el desarrollo comunitario');
INSERT INTO `lineas_operativas` VALUES (165,28,'Impacto social e innovación educativa');
INSERT INTO `lineas_operativas` VALUES (166,28,'Inclusión social y desarrollo educativo de poblaciones indígenas');
INSERT INTO `lineas_operativas` VALUES (167,28,'Innovación y formación de valores');
INSERT INTO `lineas_operativas` VALUES (168,28,'Políticas educativas y desarrollo sociocultural');
INSERT INTO `lineas_operativas` VALUES (169,28,'Familia y Participación Ciudadana');
INSERT INTO `lineas_operativas` VALUES (170,29,'Sistemas de información Gerencial');
INSERT INTO `lineas_operativas` VALUES (171,29,'Sistemas de Apoyo a la organización');
INSERT INTO `lineas_operativas` VALUES (172,29,'Seguridad de la Información');
INSERT INTO `lineas_operativas` VALUES (173,30,'Protocolos de comunicación');
INSERT INTO `lineas_operativas` VALUES (174,30,'Redes (LAN, WAN, neuronales, VLAN, SAN)');
INSERT INTO `lineas_operativas` VALUES (175,30,'Teleprocesos');
INSERT INTO `lineas_operativas` VALUES (176,30,'Servicios electrónicos, telefonía móvil, sistema de posicionamiento global (GPS), sistemas geográficos');
INSERT INTO `lineas_operativas` VALUES (177,30,'Procesamientos paralelos');
INSERT INTO `lineas_operativas` VALUES (178,30,'Electrónica aplicada a las Telecomunicaciones');
INSERT INTO `lineas_operativas` VALUES (179,30,'Procesamiento de Señales');
INSERT INTO `lineas_operativas` VALUES (180,30,'Proyectos telecomunicacionales');
INSERT INTO `lineas_operativas` VALUES (181,31,'Auditoría Forense');
INSERT INTO `lineas_operativas` VALUES (182,31,'Auditoría de Software');
INSERT INTO `lineas_operativas` VALUES (183,31,'Auditoria de control');
INSERT INTO `lineas_operativas` VALUES (184,31,'Auditoria computacional');
INSERT INTO `lineas_operativas` VALUES (185,32,'Biometría');
INSERT INTO `lineas_operativas` VALUES (186,32,'Robótica, domótica e inmótica');
INSERT INTO `lineas_operativas` VALUES (187,32,'Sistema de seguridad y alarmas');
INSERT INTO `lineas_operativas` VALUES (188,32,'Sistemas Expertos');
INSERT INTO `lineas_operativas` VALUES (189,33,'Servidores');
INSERT INTO `lineas_operativas` VALUES (190,33,'Periféricos');
INSERT INTO `lineas_operativas` VALUES (191,33,'Computadores Personales');
INSERT INTO `lineas_operativas` VALUES (192,34,'Fenómenos complejos');
INSERT INTO `lineas_operativas` VALUES (193,34,'Interdisciplinariedad');
INSERT INTO `lineas_operativas` VALUES (194,34,'Transdisciplinariedad');
INSERT INTO `lineas_operativas` VALUES (195,34,'Multidisciplinariedad');
INSERT INTO `lineas_operativas` VALUES (196,34,'Métodos de análisis y comprensión de la complejidad social');
INSERT INTO `lineas_operativas` VALUES (197,34,'Teoría del caos');
INSERT INTO `lineas_operativas` VALUES (198,34,'Teoría de la complejidad');
INSERT INTO `lineas_operativas` VALUES (199,35,'Psicología del aprendizaje');
INSERT INTO `lineas_operativas` VALUES (200,35,'Procesos cognitivos, metacognitivos y afectivo');
INSERT INTO `lineas_operativas` VALUES (201,36,'Educación sexual');
INSERT INTO `lineas_operativas` VALUES (202,36,'Educación en salud integral');
INSERT INTO `lineas_operativas` VALUES (203,36,'Planificación familiar');
INSERT INTO `lineas_operativas` VALUES (204,36,'Desarrollo personal (Motivación, autoestima, resiliencia, inteligencia emocional, espiritualidad)');
INSERT INTO `lineas_operativas` VALUES (205,36,'Higiene física y mental');
INSERT INTO `lineas_operativas` VALUES (206,37,'Competencias personales');
INSERT INTO `lineas_operativas` VALUES (207,37,'Competencias académicas');
INSERT INTO `lineas_operativas` VALUES (208,37,'Competencias profesionales');
INSERT INTO `lineas_operativas` VALUES (209,38,'Psicomotricidad y expresión corporal');
INSERT INTO `lineas_operativas` VALUES (210,38,'Actividades lúdicas');
/*!40000 ALTER TABLE `lineas_operativas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lineas_potenciales`
--

DROP TABLE IF EXISTS `lineas_potenciales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lineas_potenciales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `ambito_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_potencial_matriz` (`matriz_id`),
  KEY `fk_potencial_ambito` (`ambito_id`),
  CONSTRAINT `fk_potencial_ambito` FOREIGN KEY (`ambito_id`) REFERENCES `lineas_ambitos` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_potencial_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lineas_potenciales`
--

LOCK TABLES `lineas_potenciales` WRITE;
/*!40000 ALTER TABLE `lineas_potenciales` DISABLE KEYS */;
INSERT INTO `lineas_potenciales` VALUES (1,1,1,'Gestión de la Política Pública');
INSERT INTO `lineas_potenciales` VALUES (2,1,2,'Desarrollo organizacional');
INSERT INTO `lineas_potenciales` VALUES (3,1,2,'Gestión Estratégica Organizacional');
INSERT INTO `lineas_potenciales` VALUES (4,1,2,'Gestión del Talento Humano');
INSERT INTO `lineas_potenciales` VALUES (5,1,2,'Control Interno');
INSERT INTO `lineas_potenciales` VALUES (6,1,2,'Gestión Tributaria');
INSERT INTO `lineas_potenciales` VALUES (7,1,2,'Gestión Contable y Financiera');
INSERT INTO `lineas_potenciales` VALUES (8,1,2,'Auditoría Contable y Financiera');
INSERT INTO `lineas_potenciales` VALUES (9,1,2,'Mercadeo');
INSERT INTO `lineas_potenciales` VALUES (10,1,3,'Gerencia y Gestión e Innovación Educativa');
INSERT INTO `lineas_potenciales` VALUES (11,1,3,'Evaluación Institucional y Gestión Educativa');
INSERT INTO `lineas_potenciales` VALUES (12,1,3,'Gerencia y Gestión de Aula');
INSERT INTO `lineas_potenciales` VALUES (13,1,4,'Gestión Tecnológica');
INSERT INTO `lineas_potenciales` VALUES (14,1,4,'Gestión de Software');
INSERT INTO `lineas_potenciales` VALUES (15,2,NULL,'Fundamentos Axiológicos');
INSERT INTO `lineas_potenciales` VALUES (16,2,NULL,'Cultura de Paz');
INSERT INTO `lineas_potenciales` VALUES (17,3,5,'Innovación y emprendimiento organizacional');
INSERT INTO `lineas_potenciales` VALUES (18,3,6,'Desarrollo y expresión artística');
INSERT INTO `lineas_potenciales` VALUES (19,3,6,'Innovación Escolar y Desarrollo de las Tecnologías de Información y Comunicación (TIC)');
INSERT INTO `lineas_potenciales` VALUES (20,3,7,'Innovación tecnológica');
INSERT INTO `lineas_potenciales` VALUES (21,4,8,'Discapacidad y sociedad');
INSERT INTO `lineas_potenciales` VALUES (22,4,8,'Diversidad cultural');
INSERT INTO `lineas_potenciales` VALUES (23,4,9,'Integración e inserción de personas con discapacidad en el ámbito laboral');
INSERT INTO `lineas_potenciales` VALUES (24,4,10,'Integración de personas con discapacidad al ámbito educativo');
INSERT INTO `lineas_potenciales` VALUES (25,4,11,'Desarrollo tecnológico para personas con discapacidad');
INSERT INTO `lineas_potenciales` VALUES (26,5,NULL,'Sustentabilidad ambiental');
INSERT INTO `lineas_potenciales` VALUES (27,5,NULL,'Responsabilidad Social');
INSERT INTO `lineas_potenciales` VALUES (28,5,NULL,'Responsabilidad Social, Educación e Innovación');
INSERT INTO `lineas_potenciales` VALUES (29,6,NULL,'TIC aplicadas a la sociedad, industrias y organizaciones');
INSERT INTO `lineas_potenciales` VALUES (30,6,NULL,'Sistemas, redes y telemática');
INSERT INTO `lineas_potenciales` VALUES (31,6,NULL,'Auditoria Tecnológica');
INSERT INTO `lineas_potenciales` VALUES (32,6,NULL,'Inteligencia artificial');
INSERT INTO `lineas_potenciales` VALUES (33,6,NULL,'Hardware Computacional');
INSERT INTO `lineas_potenciales` VALUES (34,7,NULL,'Participación para la transformación social');
INSERT INTO `lineas_potenciales` VALUES (35,8,NULL,'Metodología del desarrollo intelectual y socio afectivo');
INSERT INTO `lineas_potenciales` VALUES (36,8,NULL,'Salud integral y sociedad');
INSERT INTO `lineas_potenciales` VALUES (37,8,NULL,'Aprendizaje por competencia');
INSERT INTO `lineas_potenciales` VALUES (38,8,NULL,'Educación Física, Deporte y Recreación');
/*!40000 ALTER TABLE `lineas_potenciales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `rol` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Decano FACES');
INSERT INTO `roles` VALUES (2,'Decano FHAES');
INSERT INTO `roles` VALUES (3,'Decano FING');
INSERT INTO `roles` VALUES (4,'Administrador');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tet`
--

DROP TABLE IF EXISTS `tet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tet` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `annio` year(4) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `autores` varchar(255) NOT NULL,
  `tutores` varchar(255) NOT NULL,
  `palabras_claves` varchar(140) NOT NULL,
  `resumen` text DEFAULT NULL,
  `tesis` text DEFAULT NULL,
  `id_carrera` int(11) NOT NULL,
  `publicado` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `fk_tet_carrera` (`id_carrera`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tet`
--

LOCK TABLES `tet` WRITE;
/*!40000 ALTER TABLE `tet` DISABLE KEYS */;
INSERT INTO `tet` VALUES (8,2015,'dadadas','fdsfdsfsd','gyryry','hrnfbz','../../assest/uploads/soporte magistv septi.pdf','../../assest/uploads/soporte magistv septi.pdf',2,0);
INSERT INTO `tet` VALUES (14,2005,'dsbrs','gfgnfg','gbfgasd','ewefwc','../../assest/uploads/soporte magistv septi.pdf','../../assest/uploads/soporte magistv septi.pdf',4,0);
INSERT INTO `tet` VALUES (19,2004,'xczxczxc','zxczxczxc','zxczxczxc','zxczxczx','../../assest/uploads/soporte magistv septi.pdf','../../assest/uploads/soporte magistv septi.pdf',4,0);
INSERT INTO `tet` VALUES (36,2005,'you','me','are','vscvxxxv','../../assest/uploads/soporte magistv septi.pdf','../../assest/uploads/soporte magistv septi.pdf',2,0);
INSERT INTO `tet` VALUES (39,2023,'Las Redes Domesticas','jesus','Marcos','dfsfsfsf, aaaaa','../../assest/uploads/soporte magistv septi.pdf','../../assest/uploads/soporte magistv septi.pdf',6,0);
INSERT INTO `tet` VALUES (46,2018,'APLICACIÓN MOVIL PARA LA COMERCIALIZACION DE MUSICA STREAMING EN\r\nVENEZUELA','Angelo Acosta, Gregorio Nava','Owen Henriquez','aplicaion movil, aplicacion, movil','a1ac4c1f2625b1bd68d6d3ae32b8e3e6.pdf','cff0fd5575ce3bedc5c7216529b76b49.pdf',7,1);
/*!40000 ALTER TABLE `tet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tet_autores`
--

DROP TABLE IF EXISTS `tet_autores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tet_autores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tet_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `cedula` varchar(13) NOT NULL,
  `orden` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tet_autor_cedula` (`tet_id`,`cedula`),
  CONSTRAINT `fk_tetautores_tet` FOREIGN KEY (`tet_id`) REFERENCES `tet` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tet_autores`
--

LOCK TABLES `tet_autores` WRITE;
/*!40000 ALTER TABLE `tet_autores` DISABLE KEYS */;
INSERT INTO `tet_autores` VALUES (14,46,'Angelo','Acosta','20165042',0);
INSERT INTO `tet_autores` VALUES (15,46,'Gregorio','Nava','22469382',1);
/*!40000 ALTER TABLE `tet_autores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tet_lineas`
--

DROP TABLE IF EXISTS `tet_lineas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tet_lineas` (
  `tet_id` int(11) NOT NULL,
  `linea_id` int(11) NOT NULL,
  PRIMARY KEY (`tet_id`,`linea_id`),
  KEY `fk_tetlineas_linea` (`linea_id`),
  CONSTRAINT `fk_tetlineas_linea` FOREIGN KEY (`linea_id`) REFERENCES `lineas_operativas` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_tetlineas_tet` FOREIGN KEY (`tet_id`) REFERENCES `tet` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tet_lineas`
--

LOCK TABLES `tet_lineas` WRITE;
/*!40000 ALTER TABLE `tet_lineas` DISABLE KEYS */;
INSERT INTO `tet_lineas` VALUES (46,101);
/*!40000 ALTER TABLE `tet_lineas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tet_tutores`
--

DROP TABLE IF EXISTS `tet_tutores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tet_tutores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tet_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `cedula` varchar(13) NOT NULL,
  `orden` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tet_tutor_cedula` (`tet_id`,`cedula`),
  CONSTRAINT `fk_tettutores_tet` FOREIGN KEY (`tet_id`) REFERENCES `tet` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tet_tutores`
--

LOCK TABLES `tet_tutores` WRITE;
/*!40000 ALTER TABLE `tet_tutores` DISABLE KEYS */;
INSERT INTO `tet_tutores` VALUES (6,46,'Owen','Henriquez','7970133',0);
/*!40000 ALTER TABLE `tet_tutores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `cedula` varchar(13) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `usuario` varchar(20) NOT NULL,
  `contrasena` text NOT NULL,
  `rol_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Mayluz','Balesta','12345678','mayluz@gmai.com','mayluzb','7c222fb2927d828af22f592134e8932480637c0d',4);
INSERT INTO `usuarios` VALUES (9,'Admin','Prueba','00000000','admin.prueba@ujgh.test','admin','$2y$10$kdL3BLGFCdLzqQPZiJHFIeJp6pa46C2FGb1OxmhbFXZ7iize1ITce',4);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 14:34:16
