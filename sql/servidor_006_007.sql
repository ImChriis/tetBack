-- Actualización para el servidor que ya tiene la base anterior (con tet_tutores): aplica 006 y 007.
-- Importar en phpMyAdmin con la base del hosting seleccionada. Hacer un respaldo (Exportar) antes.

-- Líneas de investigación en cuatro niveles, como en el documento oficial de la UJGH:
--   línea matriz → ámbito → línea potencial → línea operativa.
-- El ámbito es opcional en la potencial: varias matrices no tienen ámbito ("-" en el documento).
-- Los trabajos se clasifican con líneas operativas (tet_lineas.linea_id), la más específica.
-- Reemplaza lineas_investigacion (nombre_linea / eje_tematico), que estaba vacía.
-- Además: tet.publicado. Solo los trabajos publicados se ven en el sitio público.

CREATE TABLE IF NOT EXISTS `lineas_matrices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_ambitos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_ambito_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_potenciales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `ambito_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_potencial_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_potencial_ambito` FOREIGN KEY (`ambito_id`) REFERENCES `lineas_ambitos` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_operativas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `potencial_id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_operativa_potencial` FOREIGN KEY (`potencial_id`) REFERENCES `lineas_potenciales` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- tet_lineas pasa a apuntar a las líneas operativas; una línea en uso no se puede borrar
DELETE FROM `tet_lineas`;
ALTER TABLE `tet_lineas` DROP FOREIGN KEY `fk_tetlineas_linea`;
ALTER TABLE `tet_lineas`
  ADD CONSTRAINT `fk_tetlineas_linea` FOREIGN KEY (`linea_id`) REFERENCES `lineas_operativas` (`id`) ON UPDATE CASCADE;
DROP TABLE IF EXISTS `lineas_investigacion`;

-- Nadie queda publicado: un trabajo se publica desde el panel cuando tiene toda la información y los dos PDF
ALTER TABLE `tet` ADD COLUMN `publicado` tinyint(1) NOT NULL DEFAULT 0 AFTER `id_carrera`;

-- Líneas de investigación oficiales de la UJGH (documento de enero 2017).
-- Requiere 006. Vacía los cuatro niveles y los vuelve a cargar: correr solo en una base sin líneas asignadas a trabajos.

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE `lineas_operativas`; TRUNCATE `lineas_potenciales`; TRUNCATE `lineas_ambitos`; TRUNCATE `lineas_matrices`;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO `lineas_matrices` (id, nombre) VALUES (1, 'Gerencia y Gestión');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (1, 1, 'Social');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (1, 1, 1, 'Gestión de la Política Pública');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (1, 'Planificación Social'), (1, 'Gestión local, ciudadanía y regímenes políticos'), (1, 'Gasto social, pobreza y marginalidad'), (1, 'Políticas Públicas'), (1, 'Desarrollo Comunitario'), (1, 'Contraloría Social'), (1, 'Participación Ciudadana y Organizaciones Sociales');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (2, 1, 'Organizacional');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (2, 1, 2, 'Desarrollo organizacional');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (2, 'Entorno empresarial'), (2, 'Dirección y Planificación estratégica'), (2, 'Estrategias empresariales'), (2, 'Sostenibilidad Empresarial'), (2, 'Sistemas de Información Gerencial'), (2, 'Sistema de Gestión de la Calidad'), (2, 'Cultura Organizacional'), (2, 'Estilo Gerencial'), (2, 'Clima Organizacional'), (2, 'Motivación Laboral'), (2, 'Inteligencia Emocional'), (2, 'Riesgos Psicosociales laborales');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (3, 1, 2, 'Gestión Estratégica Organizacional');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (3, 'Aprendizaje organizacional'), (3, 'Pensamiento Estratégico'), (3, 'Reingeniería de los procesos'), (3, 'Comunicación Organizacional'), (3, 'Gestión por Competencias'), (3, 'Gestión del Conocimiento'), (3, 'Sistemas de Información Administrativo y Contable');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (4, 1, 2, 'Gestión del Talento Humano');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (4, 'Satisfacción laboral'), (4, 'Equipos de alto desempeño en la organización (Coaching (entrenamiento), Programación Neurolingüística (PNL) Liderazgo, Comunicación)'), (4, 'Gestión de Empleo'), (4, 'Formación y Desarrollo del Recurso Humano'), (4, 'Evaluación del Desempeño'), (4, 'Compensación Salarial'), (4, 'Seguridad Social'), (4, 'Salud Ocupacional'), (4, 'Riesgos Ocupacionales'), (4, 'Bienestar Social');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (5, 1, 2, 'Control Interno');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (5, 'Gestión de riesgo'), (5, 'Ambiente de control'), (5, 'Evaluación de riesgo'), (5, 'Actividades de Control'), (5, 'Información y Comunicación'), (5, 'Supervisión y seguimiento del sistema de control interno'), (5, 'Sistema de información bajo ambiente COSO'), (5, 'Nuevas tendencias Gerenciales para evaluar el Control interno');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (6, 1, 2, 'Gestión Tributaria');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (6, 'Cultura Tributaria'), (6, 'Planificación Tributaria'), (6, 'Nuevas tendencia Gerenciales Tributaria'), (6, 'Contribuciones parafiscales'), (6, 'Normativas tributarias');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (7, 1, 2, 'Gestión Contable y Financiera');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (7, 'Normas Internacionales de Información Financiera (NIIF)'), (7, 'Contabilidad de Costos'), (7, 'Gestión de Presupuesto'), (7, 'Contabilidad e Inflación'), (7, 'Procedimiento Contables'), (7, 'Análisis de los Estados Financiero');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (8, 1, 2, 'Auditoría Contable y Financiera');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (8, 'Normas Internacionales de Auditoria (NIA)'), (8, 'Control de calidad para el trabajo de auditoria'), (8, 'Auditoría Externa'), (8, 'Auditoría Interna'), (8, 'Auditoria Forense'), (8, 'Auditoria de sistema'), (8, 'Auditoria de Control');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (9, 1, 2, 'Mercadeo');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (9, 'Planificación Estratégica de Mercadeo'), (9, 'Investigación de Mercados'), (9, 'Comportamiento del Consumidor'), (9, 'Productos, Bienes y Servicios'), (9, 'Mercadotecnia Ecológica'), (9, 'Mercadotecnia Social'), (9, 'Mercadotecnia Política'), (9, 'Mercadotecnia Deportiva'), (9, 'Mercadotecnia Educativa'), (9, 'Nuevas tendencias del mercadeo (Endomarketing, Neuromarketing, Etnomarketing, Mercadeo Sensorial, Mercadeo Experiencial, Mercadeo Viral)');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (3, 1, 'Educativo');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (10, 1, 3, 'Gerencia y Gestión e Innovación Educativa');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (10, 'Gerencia, innovación y procesos educativos'), (10, 'Competitividad y gestión educativa'), (10, 'Gestión del talento humano en educación'), (10, 'Innovaciones y modelos curriculares'), (10, 'Emprendimiento y formación del gerente educativo'), (10, 'Creatividad y desarrollo cognitivo en la gestión educativa'), (10, 'Gerencia educativa y Planificación Familiar'), (10, 'Modelos organizacionales e innovación');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (11, 1, 3, 'Evaluación Institucional y Gestión Educativa');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (11, 'Paradigmas y modelos de evaluación en las instituciones educativas'), (11, 'Metodologías e indicadores de gestión para la evaluación organizacional'), (11, 'Factores de Deserción Educativa'), (11, 'Calidad y productividad de las instituciones educativas'), (11, 'Desarrollo de competencias emprendedoras y evaluación institucional'), (11, 'Evaluación institucional y procesos de gestión'), (11, 'Liderazgo, docencia y evaluación institucional');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (12, 1, 3, 'Gerencia y Gestión de Aula');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (12, 'Gerencia de aula y aprendizaje'), (12, 'Calidad y praxis educativa'), (12, 'Innovación, métodos y estilos de aprendizajes'), (12, 'Evaluación docente y aprendizaje'), (12, 'Gestión de la diversidad e interculturalidad'), (12, 'Modelos didácticos, innovación y aprendizajes significativos'), (12, 'Gestión y orientación educativa'), (12, 'Gerencia, estrategias y recursos instruccionales'), (12, 'Gestión docente, estrategias e instrumentos para la evaluación de los aprendizajes');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (4, 1, 'Tecnológico');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (13, 1, 4, 'Gestión Tecnológica');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (13, 'Aprendizaje tecnológico'), (13, 'Adaptación, asimilación y transferencia de tecnología'), (13, 'Vigilancia Tecnológica');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (14, 1, 4, 'Gestión de Software');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (14, 'Tecnología open source y filosofía de software libre'), (14, 'Metodologías de desarrollo de software'), (14, 'Repositorios digitales'), (14, 'Estructuras de datos'), (14, 'Realidad aumentada y virtual'), (14, 'Representación de imágenes'), (14, 'Representación de modelos matemáticos'), (14, 'Algoritmos y combinatorias');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (2, 'Valores');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (15, 2, NULL, 'Fundamentos Axiológicos');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (15, 'Práctica de Valores'), (15, 'Ética y Moral'), (15, 'Formación en Valores'), (15, 'Conciencia Ciudadana'), (15, 'Familia y sociedad'), (15, 'Ética en la Praxis Profesional'), (15, 'Propiedad Intelectual'), (15, 'Propiedad Industrial');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (16, 2, NULL, 'Cultura de Paz');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (16, 'Ruta de Buen trato'), (16, 'Acuerdos de Convivencia'), (16, 'Resolución de Conflictos'), (16, 'Participación Ciudadana');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (3, 'Creatividad, Innovación y Emprendimiento');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (5, 3, 'Organizacional');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (17, 3, 5, 'Innovación y emprendimiento organizacional');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (17, 'Nuevas ideas de negocios'), (17, 'Metodologías de emprendimiento'), (17, 'Iniciativas empresariales sustentables'), (17, 'Reingeniería de negocios'), (17, 'Nuevos métodos organizacionales'), (17, 'Reingeniería de procesos: Logísticos, de producción, de distribución, Informáticos');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (6, 3, 'Educativo');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (18, 3, 6, 'Desarrollo y expresión artística');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (18, 'Patrimonio artístico'), (18, 'Manifestaciones artísticas');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (19, 3, 6, 'Innovación Escolar y Desarrollo de las Tecnologías de Información y Comunicación (TIC)');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (19, 'TIC y educación'), (19, 'Tecnología y proyectos escolares'), (19, 'Recursos tecnológicos y espacios digitales para el aprendizaje'), (19, 'Innovación y modelos de enseñanza - aprendizaje'), (19, 'Modelos, enfoques y programas de evaluación a través de las TIC'), (19, 'Procesos en la tutoría académica virtual'), (19, 'Didáctica y gestión tecnológica'), (19, 'Tecnología educativa y sociedad');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (7, 3, 'Tecnológico');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (20, 3, 7, 'Innovación tecnológica');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (20, 'Desarrollo de nuevos productos o servicios tecnológicos');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (4, 'Integración Social');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (8, 4, 'Social');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (21, 4, 8, 'Discapacidad y sociedad');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (21, 'Resiliencia en las personas con discapacidad'), (21, 'Emprendimientos en personas con discapacidad'), (21, 'Normativa legal para la inserción de personas con discapacidad');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (22, 4, 8, 'Diversidad cultural');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (22, 'Genocidio'), (22, 'Políticas públicas culturales'), (22, 'Interculturalidad'), (22, 'Multiculturalidad'), (22, 'Manifestaciones culturales');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (9, 4, 'Organizacional');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (23, 4, 9, 'Integración e inserción de personas con discapacidad en el ámbito laboral');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (23, 'Inserción laboral de las personas con discapacidad'), (23, 'Accesibilidad para las personas con discapacidad');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (10, 4, 'Educativo');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (24, 4, 10, 'Integración de personas con discapacidad al ámbito educativo');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (24, 'Gestión de aula y discapacidad'), (24, 'Integración y Gestión Directiva');
INSERT INTO `lineas_ambitos` (id, matriz_id, nombre) VALUES (11, 4, 'Tecnológico');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (25, 4, 11, 'Desarrollo tecnológico para personas con discapacidad');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (25, 'Accesibilidad tecnológica para personas con discapacidad');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (5, 'Desarrollo Ambiocéntrico');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (26, 5, NULL, 'Sustentabilidad ambiental');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (26, 'Formación para la Preservación del ambiente'), (26, 'Compromiso socioambiental'), (26, 'Procedimientos medioambientales'), (26, 'Sensibilización medioambiental'), (26, 'Reciclaje de desechos');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (27, 5, NULL, 'Responsabilidad Social');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (27, 'Planificación de la Responsabilidad Social'), (27, 'Modalidades de Responsabilidad Social (Universitaria, Ambiental, Corporativa o Empresarial, Tecnológica, Interna y Externa)'), (27, 'Iniciativas para la Responsabilidad Social'), (27, 'Activos intangibles en la Responsabilidad Social Empresarial'), (27, 'Comunicación del Compromiso Social'), (27, 'Rendición de Cuentas de las Responsabilidad Social');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (28, 5, NULL, 'Responsabilidad Social, Educación e Innovación');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (28, 'Emprendimiento social en Educación'), (28, 'Prevención y reinserción social'), (28, 'Programa y proyecto social'), (28, 'Prácticas innovadoras para el desarrollo comunitario'), (28, 'Impacto social e innovación educativa'), (28, 'Inclusión social y desarrollo educativo de poblaciones indígenas'), (28, 'Innovación y formación de valores'), (28, 'Políticas educativas y desarrollo sociocultural'), (28, 'Familia y Participación Ciudadana');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (6, 'Tecnologías');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (29, 6, NULL, 'TIC aplicadas a la sociedad, industrias y organizaciones');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (29, 'Sistemas de información Gerencial'), (29, 'Sistemas de Apoyo a la organización'), (29, 'Seguridad de la Información');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (30, 6, NULL, 'Sistemas, redes y telemática');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (30, 'Protocolos de comunicación'), (30, 'Redes (LAN, WAN, neuronales, VLAN, SAN)'), (30, 'Teleprocesos'), (30, 'Servicios electrónicos, telefonía móvil, sistema de posicionamiento global (GPS), sistemas geográficos'), (30, 'Procesamientos paralelos'), (30, 'Electrónica aplicada a las Telecomunicaciones'), (30, 'Procesamiento de Señales'), (30, 'Proyectos telecomunicacionales');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (31, 6, NULL, 'Auditoria Tecnológica');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (31, 'Auditoría Forense'), (31, 'Auditoría de Software'), (31, 'Auditoria de control'), (31, 'Auditoria computacional');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (32, 6, NULL, 'Inteligencia artificial');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (32, 'Biometría'), (32, 'Robótica, domótica e inmótica'), (32, 'Sistema de seguridad y alarmas'), (32, 'Sistemas Expertos');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (33, 6, NULL, 'Hardware Computacional');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (33, 'Servidores'), (33, 'Periféricos'), (33, 'Computadores Personales');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (7, 'Complejidad');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (34, 7, NULL, 'Participación para la transformación social');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (34, 'Fenómenos complejos'), (34, 'Interdisciplinariedad'), (34, 'Transdisciplinariedad'), (34, 'Multidisciplinariedad'), (34, 'Métodos de análisis y comprensión de la complejidad social'), (34, 'Teoría del caos'), (34, 'Teoría de la complejidad');

INSERT INTO `lineas_matrices` (id, nombre) VALUES (8, 'Desarrollo Biopsicosocial del individuo');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (35, 8, NULL, 'Metodología del desarrollo intelectual y socio afectivo');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (35, 'Psicología del aprendizaje'), (35, 'Procesos cognitivos, metacognitivos y afectivo');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (36, 8, NULL, 'Salud integral y sociedad');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (36, 'Educación sexual'), (36, 'Educación en salud integral'), (36, 'Planificación familiar'), (36, 'Desarrollo personal (Motivación, autoestima, resiliencia, inteligencia emocional, espiritualidad)'), (36, 'Higiene física y mental');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (37, 8, NULL, 'Aprendizaje por competencia');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (37, 'Competencias personales'), (37, 'Competencias académicas'), (37, 'Competencias profesionales');
INSERT INTO `lineas_potenciales` (id, matriz_id, ambito_id, nombre) VALUES (38, 8, NULL, 'Educación Física, Deporte y Recreación');
INSERT INTO `lineas_operativas` (potencial_id, nombre) VALUES (38, 'Psicomotricidad y expresión corporal'), (38, 'Actividades lúdicas');

