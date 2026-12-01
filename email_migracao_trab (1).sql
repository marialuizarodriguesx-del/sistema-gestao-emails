CREATE DATABASE  IF NOT EXISTS `sistema_migracao` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sistema_migracao`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: sistema_migracao
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `camara`
--

DROP TABLE IF EXISTS `camara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `camara` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Municipio` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `UF` char(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CNPJ` char(14) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Camara_CNPJ` (`CNPJ`),
  CONSTRAINT `CK_Camara_CNPJ` CHECK (regexp_like(`CNPJ`,_utf8mb4'^[0-9]{14}$')),
  CONSTRAINT `CK_Camara_UF` CHECK ((char_length(`UF`) = 2))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `camara`
--

LOCK TABLES `camara` WRITE;
/*!40000 ALTER TABLE `camara` DISABLE KEYS */;
INSERT INTO `camara` VALUES (1,'CÃ¢mara Municipal de AnÃ¡polis','AnÃ¡polis','GO','00000001000101'),(2,'CÃ¢mara Municipal de UberlÃ¢ndia','UberlÃ¢ndia','MG','00000002000102'),(3,'CÃ¢mara Municipal de Londrina','Londrina','PR','00000003000103'),(4,'CÃ¢mara Municipal de Caxias do Sul','Caxias do Sul','RS','00000004000104'),(5,'CÃ¢mara Municipal de Campina Grande','Campina Grande','PB','00000005000105'),(6,'CÃ¢mara Municipal de Feira de Santana','Feira de Santana','BA','00000006000106'),(7,'CÃ¢mara Municipal de SantarÃ©m','SantarÃ©m','PA','00000007000107'),(8,'CÃ¢mara Municipal de Petrolina','Petrolina','PE','00000008000108'),(9,'CÃ¢mara Municipal de IlhÃ©us','IlhÃ©us','BA','00000009000109'),(10,'CÃ¢mara Municipal de Palmas','Palmas','TO','00000010000110'),(11,'CÃ¢mara Municipal de Rio Branco','Rio Branco','AC','00000011000111'),(12,'CÃ¢mara Municipal de Dourados','Dourados','MS','00000012000112');
/*!40000 ALTER TABLE `camara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chamado_suporte`
--

DROP TABLE IF EXISTS `chamado_suporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chamado_suporte` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Data_Abertura` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Descricao_Problema` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status_Chamado` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Aberto',
  `ID_Processo` int unsigned NOT NULL,
  `ID_Tecnico` int unsigned DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `IDX_Chamado_Processo` (`ID_Processo`),
  KEY `IDX_Chamado_Tecnico` (`ID_Tecnico`),
  CONSTRAINT `FK_Chamado_Processo` FOREIGN KEY (`ID_Processo`) REFERENCES `processo_migracao` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_Chamado_Tecnico` FOREIGN KEY (`ID_Tecnico`) REFERENCES `tecnico_interlegis` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_Chamado_Status` CHECK ((`Status_Chamado` in (_utf8mb4'Aberto',_utf8mb4'Fechado')))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chamado_suporte`
--

LOCK TABLES `chamado_suporte` WRITE;
/*!40000 ALTER TABLE `chamado_suporte` DISABLE KEYS */;
INSERT INTO `chamado_suporte` VALUES (1,'2026-08-05 09:12:00','DÃºvida sobre configuraÃ§Ã£o do registro SPF.','Fechado',1,1),(2,'2026-09-20 14:30:00','Registro MX nÃ£o propaga apÃ³s alteraÃ§Ã£o.','Aberto',2,2),(3,'2026-09-28 10:05:00','UsuÃ¡rios sem acesso ao webmail.','Aberto',2,2),(4,'2026-11-18 16:45:00','DomÃ­nio nÃ£o valida no painel do provedor.','Aberto',3,3),(5,'2026-07-18 11:20:00','Erro ao importar caixas postais.','Fechado',5,4),(6,'2026-10-25 08:50:00','LentidÃ£o na sincronizaÃ§Ã£o de e-mails.','Aberto',6,5),(7,'2026-09-25 13:10:00','Cliente de e-mail pede senha repetidamente.','Fechado',7,6),(8,'2026-10-02 17:25:00','Mensagens retornando como spam.','Aberto',7,4),(9,'2026-06-12 15:00:00','SolicitaÃ§Ã£o de lista de contas migradas.','Fechado',9,8),(10,'2026-11-05 09:40:00','DÃºvida sobre cronograma de migraÃ§Ã£o.','Fechado',10,2),(11,'2026-09-05 10:15:00','Falha de autenticaÃ§Ã£o em contas legadas.','Aberto',11,9),(12,'2026-05-25 08:30:00','Necessidade de reset em massa de senhas.','Fechado',12,10);
/*!40000 ALTER TABLE `chamado_suporte` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_chamado_fechado_exige_tecnico_ins` BEFORE INSERT ON `chamado_suporte` FOR EACH ROW BEGIN
  IF NEW.Status_Chamado = 'Fechado' AND NEW.ID_Tecnico IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Um chamado sÃ³ pode ser fechado se tiver um tÃ©cnico responsÃ¡vel.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_chamado_fechado_exige_tecnico_upd` BEFORE UPDATE ON `chamado_suporte` FOR EACH ROW BEGIN
  IF NEW.Status_Chamado = 'Fechado' AND NEW.ID_Tecnico IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Um chamado sÃ³ pode ser fechado se tiver um tÃ©cnico responsÃ¡vel.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `contato_institucional`
--

DROP TABLE IF EXISTS `contato_institucional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contato_institucional` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Cargo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Telefone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Email_Contato` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_Camara` int unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `IDX_Contato_Camara` (`ID_Camara`),
  CONSTRAINT `FK_Contato_Camara` FOREIGN KEY (`ID_Camara`) REFERENCES `camara` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contato_institucional`
--

LOCK TABLES `contato_institucional` WRITE;
/*!40000 ALTER TABLE `contato_institucional` DISABLE KEYS */;
INSERT INTO `contato_institucional` VALUES (1,'Carlos Eduardo Mendes','Diretor de TI','(62) 3311-0001','carlos.mendes@anapolis.go.leg.br',1),(2,'Fernanda Lima','SecretÃ¡ria Geral','(34) 3222-0002','fernanda.lima@uberlandia.mg.leg.br',2),(3,'Roberto Alves','Analista de Sistemas','(43) 3333-0003','roberto.alves@londrina.pr.leg.br',3),(4,'Juliana Pereira','Chefe de Gabinete','(54) 3444-0004','juliana.pereira@caxiasdosul.rs.leg.br',4),(5,'Marcos AntÃ´nio Souza','Coordenador de TI','(83) 3555-0005','marcos.souza@campinagrande.pb.leg.br',5),(6,'PatrÃ­cia Gomes','Diretora Administrativa','(75) 3666-0006','patricia.gomes@feiradesantana.ba.leg.br',6),(7,'Ricardo Barbosa','Analista de Sistemas','(93) 3777-0007','ricardo.barbosa@santarem.pa.leg.br',7),(8,'Luciana Ferreira','SecretÃ¡ria Geral','(87) 3888-0008','luciana.ferreira@petrolina.pe.leg.br',8),(9,'AndrÃ© Santos','Diretor de TI','(73) 3999-0009','andre.santos@ilheus.ba.leg.br',9),(10,'Camila Rocha','Assessora de ComunicaÃ§Ã£o','(63) 3211-0010','camila.rocha@palmas.to.leg.br',10),(11,'Bruno Carvalho','TÃ©cnico de InformÃ¡tica','(68) 3222-0011','bruno.carvalho@riobranco.ac.leg.br',11),(12,'Tatiane Moreira','SecretÃ¡ria Geral','(67) 3433-0012','tatiane.moreira@dourados.ms.leg.br',12),(13,'Helena Duarte','Diretora Legislativa','(62) 3311-0013','helena.duarte@anapolis.go.leg.br',1),(14,'Paulo Henrique Costa','Chefe de TI','(34) 3222-0014','paulo.costa@uberlandia.mg.leg.br',2);
/*!40000 ALTER TABLE `contato_institucional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dominio`
--

DROP TABLE IF EXISTS `dominio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dominio` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `URL` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status_DNSSEC` tinyint(1) NOT NULL DEFAULT '0',
  `ID_Camara` int unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Dominio_URL` (`URL`),
  UNIQUE KEY `UQ_Dominio_Camara` (`ID_Camara`),
  CONSTRAINT `FK_Dominio_Camara` FOREIGN KEY (`ID_Camara`) REFERENCES `camara` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dominio`
--

LOCK TABLES `dominio` WRITE;
/*!40000 ALTER TABLE `dominio` DISABLE KEYS */;
INSERT INTO `dominio` VALUES (1,'anapolis.go.leg.br',1,1),(2,'uberlandia.mg.leg.br',1,2),(3,'londrina.pr.leg.br',0,3),(4,'caxiasdosul.rs.leg.br',0,4),(5,'campinagrande.pb.leg.br',1,5),(6,'feiradesantana.ba.leg.br',0,6),(7,'santarem.pa.leg.br',0,7),(8,'petrolina.pe.leg.br',1,8),(9,'ilheus.ba.leg.br',0,9),(10,'palmas.to.leg.br',1,10),(11,'riobranco.ac.leg.br',0,11),(12,'dourados.ms.leg.br',0,12);
/*!40000 ALTER TABLE `dominio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oficio_anexo`
--

DROP TABLE IF EXISTS `oficio_anexo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oficio_anexo` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Nome_Arquivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Data_Inclusao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Arquivo_PDF` longblob NOT NULL,
  `ID_Processo` int unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Oficio_Processo` (`ID_Processo`),
  CONSTRAINT `FK_Oficio_Processo` FOREIGN KEY (`ID_Processo`) REFERENCES `processo_migracao` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oficio_anexo`
--

LOCK TABLES `oficio_anexo` WRITE;
/*!40000 ALTER TABLE `oficio_anexo` DISABLE KEYS */;
INSERT INTO `oficio_anexo` VALUES (1,'AnÃ¡lise crÃ­tica dos MER (1).pdf','2026-11-30 22:10:23',_binary '%PDF-1.4\n%\Ó\ë\é\á\n1 0 obj\n<</Title <FEFF0041006E00E1006C00690073006500200063007200ED007400690063006100200064006F00730020004D00450052>\n/Producer (Skia/PDF m157 Google Docs Renderer)>>\nendobj\n3 0 obj\n<</ca 1\n/BM /Normal>>\nendobj\n5 0 obj\n<</Filter /FlateDecode\n/Length 3041>> stream\nxœ\í]\ëŠ\\\Çş¿Oq^@¥ºvU\è¶\ÆC.ûF¾@ˆC¢8\Ç=»ö\Î\ìt\Ï\Ì\éi­œøH {˜>\İU\Õuıª†\\pyA.¡¼|ü\é\æŸ7\à¶û\í/??ştCKıû\ç¯v?hùô\ã\ÍË¯dùñ_7õ¹§.D,Ë§\ïo~¸ùÓ“œrƒ@W©KA:\Û\é¥ş¨u\Ù\ã_>¾\â\å¾^^½zùÍ»¯\ß/¸¼~ıöı»\ÖÖ…ŠPHé¾›5!\n‘\r½û\Ã7\ï\ŞO«\ß/¬`^p\Îûyõû}\Ç\Ôú¬/»ÿÏ“üñ\×õ\åaı·w7/ou!…Rÿør÷\Ã\r=Š\n¨gK.wu\í$À\î¢\Ë\İw\Ë+D¡\×\Ë\İ_oÁB¹r\ï¡\Ç\ã¼ÿc¸\ã\ã\ÎG\èı\îÁ‡»UûU*\ÎR\ZûFZÑ%™¸E‰ş±´G	\Û=PˆÀ¢¶÷‰w»l…4\å\éR+·%S¦\"\Ò\"K6V\ä\Û\Şq{\ì\í\×\îù\î \Äv%ˆ2‹ŸFb,aÚ”[}7\Ô\ç‰Ê›\Õl\è=°2D›y\ÔN‡Tc;¹bC7F\Ó\Â\ÅÖ¨H¥\"Ã½( Sºùy1p\í|BKû\nõ¥\àö´î™¥‹‚(§\Ò4ñ(JšÔº\Şd½\Íwt+«ô®\âÀ®~½Š@$¾\0q\ê¤¶óÚù\é\Ç_ih »?4$%p\×_^\0±”{”\åK½\ä–`²q\î\\ ‹÷×¾~ö\äú5wRaO\Û2\àÌŒX£\Ê$\ÍÀ÷\"–\àn•/\'u\Ø_rõ­\í\ÚÖbx°k=£\0,)6\ï6)	·nsW©­V]MÛ·«e¦O’Ì©2ni HŠMºu\İkú) …\\gzZˆ\â,«L,GçŠ‰\r\í\Â\ÌYœOl–n¶„¢*\Z\×\ëfA-l<C7û³\èf-€&N´F7\Çg÷\Ú\Ö;\ï]Çº«µ\Şñ›V\Âİ«Õµ^Ê¶KRd\ÂjM†€ˆ–§cuKV°9­Š\×QŸF=\Öõº\æ¡\Ç\ê~h³>û³^Æ®SBF‰y+³ZDKx\è|85ÉŒ°\à \Ô\ë­HA°\Ìô2ÃŠ\ä³X‘ƒ”ôĞ÷\ÓÂ¿\ä¥O\\\ÏnšòÀ]ü\Ë?¾ıû«W/\ß|üù\ß\ßş\í\îûÿü¼¼ºıp{Ëˆo_/¯_/õ•—¿/-\Ø\ì­¾yW_}lTOJ·\ÆB@h¤bv&¨9wS\Öz´#Ã·\ïh\Íz|uk]\è~Bm-·m=[ŞŸv\ÃWŸ³$•¼&Š8^\Ó #²Gˆô¼\êû\"\â£J–\ÒûH÷AôL!¿&\çæ‘†EŒ\rTµUe˜i\Ò\Î\È\ëú[@hf\Î\Z*É”\Í;—Cû¬\îûC}¹¼DLa¨9‘;—‚¹29\0]šZmxŸR}{0O\Ø\æg\îá±°\îó\Æ\"?p ‘¥½TÁZõl¨š\Z	c£\ÌT³\í¥’W¢ı—\ÛŞ®-–€%óL‹%µ\Ğ[”\âœ6\áó™¼]²OÓ‡,\âúÍ©”bS¬	*QS§\ÓU{\Ş\'\Ä\ë5Û¬?lD›jøp¡ı}”\Ó\î–eHÁ=d&Iµ*²fá­›9\ål„kŠ{Qş šUE(‘2SÍª*x!i\éo;†s?\0;`>Ş®T 8è¨;ˆ Ne~Tß‹r\Í}\Zfe:8\êThX\ëQ¥­\0o{·R;·r\ïÀX®—]\ã\r+W J\×3/¼^®W\ÅHY\Æ\Ìı\ãòBª\Ó…ıœ’\éº\Ã=\ç¶k\Ú(!IDÇ›6`	I„µ~zD‡A6\íò¸L5\ç8k—5‘+J5\çx´\ä%\nò€]\nr\ß\ï\ëbPC—,&ó(D©p6øu¦<¶>B†R½›‰œ$,\àdÁı¯\ÏO?±(h…\0L\äI€¦sYÃ²ñ°XÁ35t\âj¨\íTS—\ïu\İ~uR_\æa	V—ˆFƒ_\æh\ê±\ÑØ—¤E\ÇKvÜ®]šl¯\Ø(v\â´\ãZ\0cƒ‚]\Ñ\êFCo:.ô@`•`µÿ‰\ë€zzğLJ°K6\Ë:ë¾‡tH·Au&’\à\ì-k7±KÕ\Ü\Ğf\ŞEQ\ä0³œAy¢–/ Á`rJK_&\ÎWiéƒ…¤÷\ê\ÛvN£¿MN]HR¼¢\rf± \æ\\Z~ï±º$\Ô)zY±nz­G·\ë\0t\íh\Ú\Í÷\êŠ\Ø\Ì„¥X\ë\ßÛ•Û…®œA‘¯pPr®‚/\ìA5]ñ„*\Ã521Äšli\ÓyõŠÎµ’\Ëh\Óö\èÌ…‚V\ì™\ìów!`\ßyv\ÍB§‡&µÁ²†“dƒk[™\ê±ü\Ş1\Ê\0¿\ÇL\Ú##C˜Ö¢\ÃSù\Ó\\.ZÔ¸&´\à(r¬ü\ÃZqZ\rH9\Ên«\éó\ÈP\nHVÊ‘˜]’)Ü·\ÅûWl/£»²®1\Z\ntœ\'#B\â‰r´\âh![¸¦Ğ³&9g\í‘kiœ*p\â\é|¶@\ÆU\'\Ê\Ä\Ë1\'{\ß>l\ç\Ğ\×e”§O<S0$R…_´ú\Å^\ìşÅ¹,´?°wû\Å×®(\Ìv •A\Â&\êo\ÕjòpJFZ²pZs\Ä#—µî³¬ù]\è¼\\\Ú\\#\í\Ô*Å¯RK\ryE\È\ãNQ\\\Ï%:ûğ™\ä\ë€¬\ØZôts\Ã7k¶\ÖR\ä\Ñy\ÏøE}Q[Ï¿-µ%w\ŞÁŠ€)iE/<]ò÷‘,€ \nÇ†,Œ\Ã\Z¢‚\áy\Ê}š^¥©@t\"™x\äRxF\ã–öÙ¿¾¤}&,\\œ6 \İM\r\Ä14w\ÉñY\ÔfA°\ê|]òÁ[Àµ.J·¨UM\ËC\'5µßŸ\ÛOGzé¨‰}c\Şõ¿FMPDpEšM#P¤ik\ÉK»\ËtId7…@\Â	\ÄTSÓŒ´PŠµ\Äü‹ñ¤$ Ô¡ó\Î\ë„Z\Z—ğ÷ƒETgvA\ïk,(óhıvƒ:\ê\ä©y§ª“:+\\ó\é’}„xWµva+sK]t\á0Z8£Å¼qW\í`Á3°W2];\\b\Êiin\ÍacB¿Ÿ1·º\á\îd_…A)Vs@W62²(“2eR	\Ñs42Î·»º‘ñ—s[#cwÀ(\î±ùmbc•\ÖÎµ\ê1Ã„\çÍ‘\êWº5ÁøL\İ\Ù\íj«sõ¦\æu9VK”\í¡\"\İÑ†ı\â\Í@ù°\'Š#˜®iĞ‰]\n…£‰ô?76\ît_Ò¾`Œö%Q\Í\n\Ú5“‹Pdk{¼\ÈùšQ’¤PÀÄ©-WT¸\Ù\è8,uY@h*±¦ó­¥F»¢\ÕmŞ¶g\Èß½½fXÉ”Š;‡ø\ÓJ\Zk\ZˆµÇ•tı|G¯\ë\ê’d\Ö\á\Ş_\Ó\rÔ«Ù´:ÁQ—H3\Ùp»\äZ\Õı\rvõ‰gE’4\r\éx1SÀQ¨©§&\Ç\î’	\\+}û0«lj³\Óq\â\Å\é\æ=ôš4Uh\í<R\Ô<†\Ésô¸©1¤\í‚\Äy\Û7doQ\ä\äy¬\'4¼9qëªPk{¹g@–—Ÿ»ùºÁšƒÕ­ò;õ%zUW;Ÿ\Ò\îúù£¬NÉ‚eb—c•Uv\Z%×hP;DB\á¢¿5\ë\\)Pr—õ]Ûœ\Ö\àc\ï6\Æs?öğ\ë \à\â^‡MkŒ\Ó]?\î®r}±L¬+\Ï\Í\ß_¿m¯Y®(«i”M­\é#Bt·¿¾(½~\\_¹¢¼\ë1SX\îs¶»±7œ\Ï\Çw\ØX‰™\íT«\Ô>\Öh)\Üªu(Ÿ\ìED\Î]\Ô<…nÅ»\Ó\â3\İÕ§É3[\â!3+R\à¨q\éÿ\"B\î\îiGu”´Z¢OWAŠU/blş\ä\ÉZ‡ŠƒŠ\Õ][\\ª±0iø”\â’<Kq)j\ë\ãnJæ¥£–\éóC\Æ6kùÛ¬\åm\Öò6ky|Ö²ı\ï\ÍZL6¢ğ,ß¦røxWC~\Í\Ê6kyƒ(l…\r¢°A6ˆ\ÂQ\Ø \nDaƒ(l…\r¢°A6ˆ\ÂQğ\r¢°A6ˆ\ÂQ\Ø \nDaƒ(l…\r¢ğe \n;ğ\Ôo\áı\rc¤?\ãô9…\Ïñ}\Ğõÿ\Ğ\Ío\è\nendstream\nendobj\n2 0 obj\n<</Type /Page\n/Resources <</ProcSet [/PDF /Text /ImageB /ImageC /ImageI]\n/ExtGState <</G3 3 0 R>>\n/Font <</F4 4 0 R>>>>\n/MediaBox [0 0 596 842]\n/Contents 5 0 R\n/StructParents 0\n/Tabs /S\n/Parent 6 0 R>>\nendobj\n6 0 obj\n<</Type /Pages\n/Count 1\n/Kids [2 0 R]>>\nendobj\n9 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 3>>\nendobj\n10 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 4>>\nendobj\n11 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 5>>\nendobj\n12 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 6>>\nendobj\n13 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 7>>\nendobj\n14 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 8>>\nendobj\n15 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 9>>\nendobj\n17 0 obj\n<</Type /StructElem\n/S /LI\n/P 16 0 R\n/Pg 2 0 R\n/K [0 10]>>\nendobj\n16 0 obj\n<</Type /StructElem\n/S /L\n/P 8 0 R\n/K 17 0 R>>\nendobj\n18 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 11>>\nendobj\n20 0 obj\n<</Type /StructElem\n/S /LI\n/P 19 0 R\n/Pg 2 0 R\n/K [1 12]>>\nendobj\n19 0 obj\n<</Type /StructElem\n/S /L\n/P 8 0 R\n/K 20 0 R>>\nendobj\n21 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 13>>\nendobj\n22 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 14>>\nendobj\n23 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 15>>\nendobj\n25 0 obj\n<</Type /StructElem\n/S /LI\n/P 24 0 R\n/Pg 2 0 R\n/K [2 16]>>\nendobj\n24 0 obj\n<</Type /StructElem\n/S /L\n/P 8 0 R\n/K 25 0 R>>\nendobj\n26 0 obj\n<</Type /StructElem\n/S /P\n/P 8 0 R\n/Pg 2 0 R\n/K 17>>\nendobj\n8 0 obj\n<</Type /StructElem\n/S /Document\n/P 7 0 R\n/K [9 0 R 10 0 R 11 0 R 12 0 R 13 0 R 14 0 R 15 0 R 16 0 R 18 0 R 19 0 R 21 0 R 22 0 R 23 0 R 24 0 R 26 0 R]>>\nendobj\n27 0 obj\n[17 0 R 20 0 R 25 0 R 9 0 R 10 0 R 11 0 R 12 0 R 13 0 R 14 0 R 15 0 R 17 0 R 18 0 R 20 0 R 21 0 R 22 0 R 23 0 R 25 0 R 26 0 R]\nendobj\n28 0 obj\n<</Type /ParentTree\n/Nums [0 27 0 R]>>\nendobj\n7 0 obj\n<</Type /StructTreeRoot\n/K 8 0 R\n/ParentTreeNextKey 1\n/ParentTree 28 0 R>>\nendobj\n29 0 obj\n<</Type /Catalog\n/Pages 6 0 R\n/MarkInfo <</Type /MarkInfo\n/Marked true>>\n/StructTreeRoot 7 0 R\n/ViewerPreferences <</Type /ViewerPreferences\n/DisplayDocTitle true>>\n/Lang (pt_BR)>>\nendobj\n30 0 obj\n<</Length1 136260\n/Filter /FlateDecode\n/Length 24249>> stream\nxœ\ì½y|TEö7ü­º÷ö¾\Ü\îtº³tzI\' IX‘\\ A1²L‰€²¨‚(n@\\@Gwp\ÇmlB\Ä&2CFpAePQ#Œ\"*K\êùTuw\Çùı\æ÷şñ<\ïó¾©KŸ:µô­ªS\çœ:uªBƒ\0H!€Œ\Ş\çTTwI. Q\0O3fôø\Õ=ş¶j\0´3¾z\èK\é\Û&ô\\\0_Xt¯û\Ósr@ıÄŠ‘5c\îšõ#\à{p\Ü=õ²†¹\ã¾8˜\r\È.\0\ßN]0?ğˆ÷\Ã\0º\n@7\áâ¹—\\ö\Î\Â\ÚûË½€\îòK\Zš\æ\"\rF€”P/¹t\áÅ¿z\Û{À¢\êgL»\ìªec{¬v9û\Ü\Ó¦\ís½ö€ğşö›1czƒ³8µ ·È™q\Ùü«¾mM¿8\ï\r d\ç¥s¦6˜CÁq@\ï\É@Æ¥—5\\5×¹\Ò\Úó.o¸lº§¾\Ï@@*\æ\Îiš\Ïza@.\å\ås\çMŸ›»k\äf \Å\0˜ÿ\n@‚\Æ \0Ö¾øexzP¨(\ÄD@~\ÎüW(  \Ë\ã\ïü@\0ı\à\ÎQ¦\âøÇ¯VE\Î\éÁ\ÚW\ä(\é÷_s\ä‚k¦\Ø\Ë~4d\ZDÉ£_\äõ\âñ\Ûcm8şÂ©KT,\0Œ]o¤ed%”û•b€d\Æc\é=\\L…šu2\åA£B «Í‘£G††@\îv\åƒÎ±¤X?˜´h|À\Ã\ÊËœ2E;&h¥a^\ÃE(šºpŞ¥(ºd\Şô\Ù(š1ı¢y(º´aş\å\â\Å\äü	\ç`\ë\ê¹t\Î\ÔKÁ\ÃsH\â\è,\í  ˜Ÿ(\å#\ã\"=A7IP\ßì°ƒÀÁg)pƒ  \ÈBr‚0z€ ù (D1ú¢`\0*0£Q‚q!\êP‚™˜	‚\Ëp\æ`\è\Ñ|\\\ëA\È\İ\änk‰µ$\ÑsN^\0IP\Â%(\á4pS99z2{ú¼\Ë\Ï9£\æŸQÓ€¹˜…zLÂ¹Š8K”Jp!Gô~ªQ\n;››!°p° Á>‰}{\ç\ÏptşŒ6ƒSŒµrd+P\Ë>K\ä\æ°	\Ê\n.€+\ÎÕ¢\Ç(s\íD\0=‘³PŒşˆ!¨\ÄŒÁxTc\à*\\5ø_\à+t\àx\îv\Î+ ‡øN\ï\Äw†a\Î\Ç8T£—ş\Şw\Øÿ\í3•-c\Ë\Ù2¶”\İôÉ«¿•–ÿ0\è1‰R6˜…\æN`Â‚NaÃŒ.AC.ŸVGAl	\\€!˜‡™bl#11óĞ„™˜.}qú 7\Z0R\ä\ÌÁ|,\Ä\\LG\0#p\Zp	f\âr\\‚\0\n8\ímŒ\Ãt\\‚+p)\Z0\ï7©_\ë=\0Š\Ğ}\ĞLÀñ\îmm\æ`\æ\nØ€ù‰%Ú¼4\Ñ\ŞL\\‚˜¦D\ëMb40\Óp–Ò†t¥\r\ÊSH—\ÃH\ØW\0;\Ä\ãÎ™\ì/\ç1ı@,ñ\Ö\ây2\Ïc3^!G†°­xT\àA\\‹»±:L\Â¸\ã0\n*p7Ig­(\Ä#ğ¶Áƒp=\Ú\à&i\ìk,\Â\Í\ÒXŠ›aE6†`\æ\àvr>»“±W¾ıq>.\Ç\\\Ò\Ìj\Ø\ì.ö8ÀF\é\rv\nfd`*¦bûNùˆ}ŠL\Æ=¸{\É]\Æ¡\á4c£ô\æ\á~©N&\ìv‚¸\Û c$¶‘v\ZÁù˜¯H\Z¹V\Z¦|\ÄcQ¶¼¨\ÃÜ6Ò—œCƒ\Êd6’mƒ¸\nÍ¸-Ø€\rˆ\á/\ØM,\Êö8;‚t\äc¡\ï’v©ó\Ô\â\Îr®÷‘†(\Å\ÌÁ_ñ:vù£X”\"ES®f;\áBT\ã<…V|I~¢\×\Ó\ë\é\"\é5y8\nnÆœ\ÚxŸ“RHF“‰´\'C–\æÁ€|Á)\Ó0·\à^¼\ÏH„l º]zL~V>¡\Ë\ê\Ü\Çl\Ğ!ŒğşF¬$H¹\ì\"_\Ğat\n}€\î—î–Ÿ–\ß\×7À‹?\à2Ügñq’d,¹\Ì ×’¥\äNr\ÙFvCt@g\Ó\Ã\Ò©Qú‹<T*—›\ä•%Ê­ºC5[;\ß\ëü‰±%‹k±w\â<ŒVl\Äv|Œ±û‰B\Ì\ÄFl$@‚¤š\\C®!×“\ÛÉ£d-yš´’d\ÙO¾&ß“\É	\n\nª£™4H³i6\r\ÑyôJz7}n§\Û\éú-ıEòH\ÙRD\ê+•Iµ\Ò©QZ*­”VJ/JŸ\Ëòv™)EJ‘²JY­¬UU^Q\è,ú0¼sò±S½N}Ö‰\Îe«:[:[\Ù\çHE:2\à…e‹4`®\Â*<ğ±4’Az‘Á\ä|2–L!³H#¹Š\Ü@n\"÷“\'D\ßÿL6‘m\äCr˜‚Z©Wôù,Ú—¥£\éhú:6Ò•ô.\ÚJw\Ñ\ã’^2Kv)U\ê%#\ÕIÓ¥ù\ÒBi••Ş‘öHû¥c\ÒI\é¤\Äd“ì—³\å°‘Ï‘§\ÈW\È\Ë_\É_)“•·•ƒ:“\î2\İ]L÷O}?ı`ııX}~…~ƒ~§¡°/\â¥3L•}\Òb©Rzw\Ğb9¾K\ßE¦`š4’–t-YF¯#­4G¹J7ˆ\"£pDÓ»\ékt5=FI#IY´Oüm:—ü€2y:\äMt:}WzW\é,\äzzXgA-È«Ro9\"½\İ\Ò^¢—Á\'²‰xH}J\ZC\Ì\ä/ò`¥A\éAüYj$\×\áEZ	˜Nn#2Š<ƒ¥˜@Š\È\ÏƒDG¡ı¥/p#fÓĞ+±\"\Ó\äKpŠÉµø\nOÒ‡¥\Ê\åº^ºTò&)/§)¤T~\Z ¥$‡HŠ7‘:\é~\İaú1®ÀvÙ„Ï¤\ç\äMt;ı³4R>¢Œ#3p®\Ã4²\ÅX¨\Ô\È\ï“K ‘‰È•÷\án\\+\ÉAÜE˜‡\É(\Ä¤¡\r1‘Fb\Ò\à\Çùd©\Æ}¸÷\ã^´@\ÆU˜	.À\åx­º	4†K™¯\0ù\í\Îq˜Ä\Ä}\ì\\\Î\îBÛ‰¥\ìZÄ°±k\ÉÍ\×`.|øŸ‘ó•\át»2œ\Ğ\åôc:®:s~’K\Òğ\r¾ÁŸV^\ÆrùCŒG9»ı©\èlÜ‡‹p\à2|‡ƒ8WjGq\ç(º\r—\æb¡²c\ÙS\ÌOL˜Á.\Åhl\Âz\rú:\ä(yp\r¦\Óql¾4½s&\î\Æ\nL††%¸·\àmXõ„!Zù\à³\Ë\r,Ğ¿oIqQŸŞ…g\äGzõ\ì‘\Î\Í	e~_–73#=\Í\ãNu¥8ª\İfµ˜MFƒ^§\È%È¯\r¯D\ÃõQ9:÷\Ü5¢\á†\Ó2ê£†@tø™u¢ş½†h\àÌšZC zñojjñšZWM¢\ÊPV¨¢\Û*B™4¶&ˆ\Ş^ª\rD;>R\à+n­\Õƒù@eÚŒŠ@”\Ô*£\Ã\ÌX^Y_QOÖ™M\ÃBÃ¦›\nò±\Îd\Zf.\ÈG\Ôš»xPO\åÀukA~e4#TQMUğD¥\ÜÊ†i\Ñ1ck*+2ƒÁÚ‚ü(65tQ¡¡Q{DTÁ0\ÑLT7,ª\Ífò\Ñ\à\ÖÀºüö\å·\ÅT\\T±LMk˜\\•\ZjyH\Ôªˆz®>ök² ?\êV³ôô\ÒLiye\Ú\Ì\0O._¾4]3¶\æô\Ò ‡µµiùùQš;¼~ùğ¨\ÖpÛ¹ùU\ã“k¢ô\æÚš(¹¹¶ ?ÀG\ÂG\ßôP%Ï©Ÿˆ\ZCCC3–ÏªoD3–G1na°%#C\Û\Èö!£2°|BM(-\Ï\Õ6Tx×¹°|\Ü\Âõ\éZ ıÌ’‚üuª#N\Øu6{±XOG¦w•	LT\çXÕ¸.\ÊŞ£Ğˆ¨V\rL\rD1®&¥¹8˜>\0Ë§\ÈòPK\nò«¢\Ó\Æ\ÖTÎŒ\Z‡\Õ/Wò|şı¨’«†\ËD”Ô‡:¾=3§!‘£\ËUG9Ÿt±Z”4$ñh$\íÕ‹³ˆ~XT\ÇG0X¤û\ä/ˆ\ÑPh®\ZˆQN>Œ©‰’†Ú…iùÁ Ÿ\à[c\Z.*\ÈF›\Ç\Ö\Ä\Ó\\”\Ù­0R¥õ¼¤=Y’Z\ÍKš“%]_¯ò[…)\Z5„»ş\ÙUwJåŒQ\âş/Š§\ÇË«Æ‡ª\ÆNª	T.¯OĞ¶j\Â©xù€®²MV#e\ÒF3%Q\Zu›\ÜU™\'j,Q97*\ç\êSO‹\é\rck\â9$0<ªÖŸ‡µ¦`ğ?üRŒ\á\ßÑ¯_Kt3:0rfz\Ğ\é3ºgY.UMˆ\ÊaZ5a\Òò\å¦3Êª\Æ%\Z‘ˆ\ZQL¨	†EQ]•r£RnŒµ\àŸ\ÚÌ¨6¡†—L¨‰R‘]›™HQ13\×\Ö\Ö\Ör\î,\È\Z^¿|ùğP`øòú\å\r1\Ö|Q( †–o¤¯\ĞW–Ï­¬O2NŒµİš~[mT­ŸAä¯£º.D–]§‘e\ã\'\ÕlTÀ²	5-”\ĞaõCk\×\åeck6\0M\äR\Ë3y\"À¨\"U\ãjZ¨A\Ô\ÏÜ¨Í¢T\"=5F ò\â•6j ˜\Z£ñ<5™G15&\Çó4‘\Ç\×1\Ã&Ôœ\Î=B$k€˜ õXNó\ï\Ø$õ\Ä>©\'¨Ô³%’\å\ß(\åIY-ƒüZL\n­w¦Ù‡H\î50 0G\n\à)€\Í\ßO‘| P%I>4K>¼ ù°Yòa‡\äƒ|¢4 ù0Gòaµ\ä\Ã>^\"eIŞ–€_’\'¥c‘”\Îwñ’‡%˜\ä¿\äA¡\äÁhÉƒ)’+$VK\èD=3Gò`‘\äÁfÉƒ#¢D“<-wk1\É\Ór«ˆ\ÖÏº´H$\â\É\Éu\"¹ş‚\Úx<rl<®¯60^­OI<û¬¡ñ8/?;s‹šyl²µqKn\ìÜ ˜+¹A\èV\Ø	k¤TD¥TPI—\È\Ñ$\çúœp\Ñ\êÍ’\"Q‰`\Zü¬]\"-VG\Ñeô0œğ\Ó\ïhG¼„v¬·9ŠV9\î\Çt?6\Óı\è~ºŸ~N?\Ç\"ºÓœ\îC9İ‡\Õt6\Ó}\ØN÷\á0\İ\İG÷Ñ½t/ıŒ~;İƒBº\åt¦\Ğ=XM÷`3İƒ\Ãtôt\İ•~\Êõ“€/§Ÿ‚\ÒO\é§P\é\' ôú	\ìt7\İMw³vúAKÿÒ¢‰&nñd&§»(F\ßoù¥§£–¼œ£^–²1\ÅRvKnLJk)›\é\Ñ/\Ö\"ş5CzÓˆÒ\ÜCwB¥; ;1†\îD=İ‰¹t\'t¨§»0—\îB3İ…•t\Ö\Ğ]ˆ\Ò]œ\Ë\è.¨tô-\è;\Ğ]\èMwA£»0†î‚\îh	Dü1º½%<\Ô?\ÄMß¥¯\Ã?\İFù\ÜOß¡¯‰ømúªˆß¤¯\Â?}‹¾\Ö\âócˆ™¾\Ğ×¡\Ò× \Ò\×QH_…Bÿ¶>\Ç\égCt3üt3\n\éf”\Ó\ÍM7c\nİŒt3tt3\Ín™\æw1Ó—ñ–ğ\Ó|-\â\'ñ¨\Ú,¿6¢Hpxv‘xv\Ñ\êÀ\ê0\ÕÂ«\î+\Ò„ï¸«Hp¾\é¶\"-ÀAø\ê\ÅEZ€ƒğ¥Š´\0\ái³Š´\0\áISŠ´\0\á\ÑŠ´À\è	E1úğK9yşş£g“À;½½\é•\Ğ\è•C¯„L¯\ä~‘y\ßh\é\Õ\Ë£÷k‘½ü\Ím¤yiGš%\Í\ÓIóõ¤y1i.#\Í \Í\Ò\ì%\Í>Ò¬‘\æ—	w(6­õŒd©–Fš\ß\"\ÍÏ“\æ&\Ò&Í¹¤9‡4H-Fƒ-#ŠET)¢õC¸\Ğ\Ñ\àú³Ù‡\Øi\å4ˆE4	›i\ÛiL¤4\Z\\ÈWN÷ñ8{}¯òxú¬Es†œK·`İ‚tö\Ò-QH· nÁvº\ìt\Ê\éL¡[\ĞN·\à0\İF·@‡½4+´\Ól\Òl”\ÓlL¡\ÙXD³q˜fC\'ºs˜A1\'\Ñ\ÅD\Ç\n\ÍSt\İ\"6\àA\ZÔ²T¯\ZQÏ•Vx‰\İGFû˜ö‡\Û\rÀ\é08bÄº\á\'\ë\Ï?Yab¤w\ĞÈ‚Ÿ®L\Ä+Z~\Éò\ÇÈ½-\á—ıCRÉŸ\à“	ü¤a’?€&‘\î¯\Ç%ğ\Òg\á\'E-Ş‰ş±·„óım\ÄÆ¿µÁÿ‹÷€ÿkoŒ’\rşCŞ—ıb2iñÿ\İ£\Ïnğ\ïô\Ş\â³0f -şM\á!-ş¶€¨º\Ñ;Àÿü[¢\ê\âpŒ\Ü\ßâ¿Gü\×y\Ïñ\ÏöŠ‚\éñ‚?4\Åd¢\Ùı\ãÂ“ü\çzoñWx/òkM1\Ù\à/÷şÁ_¯Õ—gƒ¿·÷e$öòNô÷ôŠFC>ñ\Â\êş12C\Ë×¯\Ò\×\èG\ëû\é‹ôùú Ş¯\Ï\Òg\ê]§A5\Øƒ\É`0\è²\Z`p\Å\Ø>-\Â}\Ë.8T\Ğ\É\Â\Ñ,p•r\È¾\\\é\Åyˆ¦HU´jüPRmŸŠª‹\Ñc\ãC1b\Z;)ª„†’¨³\nU†FDªbz6.\Ú?RÕ¹°f!w\ÔFD¢tYŒ`BMŒ0us&\ßl!›o\Ï\äq›o¯­Eš{AyZ¹s°£tx\Å\ï€úŒü\Z\Ò\ÎÀ³¢«ª\Æ\×DŸÉªq„e\ÕVEÿ\È7\É÷\äHe\ÅFòO\Õ\Öl”“\ï+\Çñ|ipEmmUŒLõ ÿ¬¬Øˆ0jk6\Z|ğz|ñz÷\Ç\ë\å’\ïy½\Õ\Öl4\Z‘+\ê\å\Z¢Lx½uM9•\ërrDO\0M¢N“\'pz·r++\Ö\å\æŠ:\îf¼%\ê¼\ån\æu¢ƒE¯·²b\Ï+ªxE/\ÉU&şZ¥0Qå–®*·ˆ–$òkjk6Z÷%\ëX÷U\Ô\ÖFş\Ó0}h$B\Öª:™oº\êC•\Ó\ëC•õ\Ñ[\ÌH‹6_¬›Z›Ø…\ë/š:ƒ\Ç\rÓ£µ¡\éÑ©¡ŠÀºA“§x2/ªX‡É•j\ÖMÖ¦W´\ÒU†\Z*j×Ÿ3¦¤ÿm\İ\Ò\ÕVÉ˜\ßy\Ùş²\Ş\Ö9ı§¸?/>‡·ÕŸ·ÕŸ·uvh‚\Ç\ÇÔ¬3`h\í°\Éñx=5›œ\Ãj\ê3ƒµC\İ\ê\ÜÁ‚yÓ®\Ïl“A\Ö\Â©ZBC£\Ö\ĞPQT0¤`/’!Šl|g(J»~P0³¬M©¡¡QGh(\"ó¯hºi•3+\âÿšššš\æ_\Ñ4ÿ\nNğ8Œ4ı»‰D*£ZCE\Ó| *\Úk|U´|ì¤šuz}eT«\çCŠL\æ™Í•1\Ö\Ï<k|Ut Ï”¤®Š<¯Œ\ç‰Šÿ:ÿñ\ŞD\"Ã¸4Ó—\×\ÍGæ£©VŠúª&Ğ¨³jBbÓ†\ÕbyhªEd~‰\ŞÕ®±ñ4ø˜“ŸùW$°-\æ\'\âø7#ˆ4%I\Ò8±ó#‘ø	\'$Âƒ\"I„‚4\å[s;~60``0\Â\ÈNÁ“ğ÷›\Ù)X`a§`…•‚M@;l\ìT\Ø\Ù)8`g\'á„ƒD\nœ\ì$\\Ha\'‘Švn¸\Ø	x\ÊN \r©\ì8\Ò\áa\'tv™\È`\Ç\á0™\ì8|ğ²_\à0€,ö‚ğ³_\0û!\Ø\Ï\ÈAıŒ\\d³ŸF6û	y±Ÿ\Ğ9\ì\'ôD˜ı„^FÇ!=\Ø1xz±c(D„Co°c\èƒö#Špû\Å(d?¢½\ÙQô°ú°£\èbvP\Â~@©€Ñ—ı€A–¡ûg£?ûƒ1€ı€r”²\ï¡a ûC0ˆ}¡(c\ßc\Ê\Ø?Q³\Ù?Q‰Á\ìŸrv\ç@cGp.†°#¡\ì\Î°\n\Ã\Øœ\nv#1œ\Æ(G\ãvcp.;Œ±Á¾\Ã8\Ç\ã<ö& Šu \Z#Y&\nxF±\Ô`4ûµÃ¾\Å$Œa¸cÙ·˜Œñ\ì[\Ôaûp\nª\Ù?P‰\ìhÀ\ì¸°o0µ\ìL\Ã$ö\r¦\ãBö\r.\Ædö5.p\ê\Ø×˜‰?°Cü–}\Ù^Šö5.\ÃE\ì.\ÇTvsœ‹i\ì+4b:û\nóp	û\nM\Î\Çö%®ÀLö%`ûWb;ˆ«0›\ÄB\\\Æ\âj\\\Î\â\Z¯\Åv\×a.;ˆ\ë\Ñ\È`‘€\Íhb°ó\ÙÜ€+÷c/`_\à&oÆ•l?–\à*¶K±\í\Ç2\\\Íö\ã\\\Ã>\Çr\\\Ë>Ç­¸\í\Çm¸}\Ûq=ûw`û+°˜}•X\Ìö\áN\ÜÀö\á.\Ü\Èöá¸‰\í\Å\İŞƒ›\Ù^¬\ÂR¶\Â2¶÷bÛ‹ûpÛ‹û±œ}†p+û\â6öğa\ÜÁ>\Ãj¬`Ÿa\rV²\ÏğV²=xw²=xw±=xd{ğ\îfŸ\âI\Ü\Ã>ÁSX\Å>ÁZü‰}‚§|÷²Oğ,\îcŸ\à9<À>Áóş²OğbŸ Š‡\Ù\'X‡‡\Ùn´`5ÛõX\Ãv£²ñ\"caƒ€/\áqöbx‚}„x’}„6_\ÆZö6\áiö!ş‚gØ‡ø«€›ñ,û\íx}ˆ¿\áyö!^ÁŸÙ‡Ø‚\Ø.lE”\íÂ«X\Çş\×|-\ì\ïx\ë\ÙN¼‰V¶o\áE¶ocÛ‰wğÛ‰mˆ±x\ÙNlp\Ú\ØN¼‡Ml\'\Ş\Ç_\Øø\0a\ïc\'ş\Ê\Ş\Çß±™½]hg\ï\áC?\Â+\ì=|Œ-\ì=\ì\ÆVö>ğS¼\Ê\Ş\Ã¼\Æ\Ş\Ãgx\íÀ^÷\áM¶Ÿ\ã-¶ûñ6Û/<€w\Øv\Ä6¶_\â]¶_a{‡ü\Z\ï±wñ\r\Şg\Ûğ|À¶\á[;°“m\Ãw\Ø\Å\ŞÁa|\È\ŞÁÿ‰\Ø;ø³wğv³wpTÀñ){Ç°‡½Ÿğ{?\ã3ö~Á^öc{\'ğ9{\'<…/Ø›\è\Äö&²7»uúÿş\Ïÿ\Ëuú?şcşõ¿\Ñ\é_ÿ‹N?ôotúWÿ¢Ó¿ütú.>\ïşÅ¿\Ñ\é_şÅ¿\èôıB§\ï?M§\ï:}¿\Ğ\éûO\Ó\éŸÿ‹N\ç\çr¾\ïÿBşñÿ!¾³[§w\ëôn;½[§ÿ‡:ı\ß\Ù\é\İ:½[§¿÷»vúÿ°Ó\Ô\ß}ª±V<p€PB\éÙ´]\êT\Ò\Ïñ<tú£Û¦Û¦¿\Ê\Ğ\ÏğTü1Vˆ\çnó0K\ËO\Öû¬÷Ù¾SPpÿı\Ç\Ù\á\"©y\î~A\Ò\İ4\ã\ëÌµ™k½ú\à;0\å\à‘\ì\ër\Î.\Ëk\Ìkì±ªÇªü7ÏŸÏ‡=?ì…®\'÷waÿ\ås\ÓÿËW{½\Z\Ğõ\\\Ûıüo¥À½\İO7º)\ĞMn\ntS ›\İ\è¦@7º)\ĞMH÷\ÓMn\ntS ›\İ\è¦@7º)\ĞMn\nü–Q\İiÿùÿ¿ş«@ŸÁµüsZıgq\å&T\ËM\Ø+7¡Ln\âÿƒÓ¯AnB\Ãi\ß\Ûø\ï\ÚP&²S\"~+¯\ãae\"=£¥\Ø|\Ú;W\éÁ½\Ê\ëxPWŠ©\ÊD<œø\î#\ÊDLN\âø¹	\ç\ÉMX\"c\ä&—›PEK‘\"7a¨Ü„¥\äu,#¯3\Ñ\'ò:n\Ô=ƒ¥<_nBE\">—>ƒ›e œ–\"GnÂ2!\Ş\r\ØqÿiŸ~/\ÍûøÛº´ù\ßy\ãÿ¤g´ñ>ûú\İÿ?ZŠ\×Düÿ‹\Âß”=ƒ\ÙÿG:\Õº\Ãÿ† ÿ-İ„\îİ¡;t‡\î\ĞºCw\èİ¡;t‡\î\ĞºCw\èİ¡;t‡\î\ĞºCw\èİ¡;t‡\î\ĞºCw\èİ¡;t‡\î\ĞºCw\èİ¡;t‡\îğ\ßş÷9 \â\Ç\Şù¯\ÑK\ĞAGĞ‘tùO„ŸH\í\'5\'\ÛùO·\\\Û9–\Ö+@\ÅÙš)\ÏN :õU‘\âõXm3\ÄH±\æĞ¯¶ı’*$Iz\Îñ\ĞmiõXİ©c\ê±”—•—õ\éM\êH˜:Jú÷\ë_¬\Ó\ëôºT•½÷¼;rÒ¦\Åó\ÎEH¤s\ì&ò3±}·ûÔ‰µ\ËW½ü—Ng\àŒö§k–´‡J&•Ài\ä=0­–HŒ·bµô[ŒiUUZm‹±Ÿ[\ívhµZò­f7™hµ\İ\æ·Q\Ûs\ÎDù>ü¦Ÿ)!8Jò\Ây\á¼b·Çª\ÒS‹I$’}v\ŞÕ‹7M\Z¹½s,\ÙG>ß´q\ÕòI\ïŸ8µû»\Î\ï;ù\ï©?\Óù¹\Û`Â¨Mô\Ï\êbdŒ&R¥\ÄD\Ê`¢‘Ê  8\ZS0‹°\nÖ˜¹7-¢­;z@\í(S\ËPÎ¡Ú¡\ê giŸ\Ş\Å}‹S]:}^¿~ı7lsAQi?iÛ¶\Æ[\Ã#\Óø\ïÇ·d)¶AB®–Fy3eñ—¿\0y\r\Ö\È\âı\Ç\ê\ê:P\Ş]Û¶m\Ûø/±W³¯d‡\ÒYÔ®Y\í‹ehµ\İb6­\Ö\Å\Ø!\ÍÁ\ÓJ\ZO\ëU3y®™cñZ™1vTs[­C«½:\íõ*‡\ë(ÿI<Í”\á“—\Ïjõcì˜h\é|ZŒXx\Ü­†…\ç¡0‰l+ŒD¶¡¼ƒ÷8s\î_\ßt´\Õn\×ñ7}\Ùjµ\n\ä;-\İl\ÖñWª<ª\Å\Â!\Ï\ëz\å¯\ïl\Õ\ÒUoŒi¡ó_\Ù>¸\Ù>8\Ù>\Ø\Ù>m”¬[J—™—\Ùß´)F½9V¦œŸz^ú°\Ì	)“S\'§Ëœ­Ÿmšri\ê\ìôúÌ…ôJ\İó\Õö¥º{õ«\Ô7\Óv\Ó]º]\æO\ì]\İ\å½\å”ô\Ä\Ø÷­œlûYsq\"yšŒZ0T\Ò\ÛH`TTŒ\×$òò\ZÆ•~‡˜‡8<\ÓÑ„k\×ÁPI\0ü7	E\rx\rˆ\ZX\é{ıV>\ï‘H¤.\Ò‰´®Q 	\"ºF\Ôa\0dÀ€§ıt\"‘\ÕÙ¯¸\È\ív¦ªT\Ê\Î§¨\î\â¢~5\Ê\Ö\ëªg°fA\Ëü¡³>xd\ç\Â;7>}\íµO?}ıµ\ç\Õ\ÑˆL\Î~n\ÊúN¶»³³s\Ëó÷¾D\êü\Ó\á#d™õ\İ\Ì%\\Ÿ\ì\è	¥&\ì\Ö*Lñh#„€¦ø(”4«£d¶¼ˆ® ÷\ä\çdb„N¡’Q!J\Ş2	R˜8A¸¾ˆ±}B Æ¾\Ñ‚½¼‚½l‚½bìˆ–Î™\'\É!‚[2,Šfµ—(ü]6ş.…M¡Jº¹”‘›‘¥¨kŒ\ÓQ„º\ÆH\Ù\ÈSe(/÷”G)§\'\ê\"$^9t:}\ß~ıú\Ó­C>˜ğ§ı…ó\åk_\ëÿó9oMA \ë•vøh\ÚF\è\Ù!Á!®¸„¸qY\áˆ\ÈBcG\×¹ŠKƒÑ¡Z\ÓRRt\ÕV\Î3‡@¾ÓŒªª«¶ú\\Šs‡Wğùx©\ÏkSu\Õ>­/F_\Ö,\Ô\äñüªƒÒ€\ß\á,-Ü¹\Ãm(\ä,)\çpk?\ÚÕ \Åé¤¢A\Íhw\Ğd;û4³3…Vû\\<¿»…š<ñP\Î\ë\ßj‚ò¿\×\Z—H\ŞoM4¦õ¤Ò½¬lÖ½¬\İğ¦W?\ÂRk™`›m™f»\Úyu\Ê-\ÎMÎƒ3dX6›_J¡™ªW\ÍR}ª\î¯\ìôl\ìŒìˆ–\á3©\î-o†\Ë\ë\Í0x3$B\r^\É\êScôñõ£\Ä#i/ò€wy=¡SRPMIA5qA\Ú\Ì\Ô\äù\0 \\X\É\Ët1P\É\0\Í\âx±œN¡s\è\"*\Ó6š?Y±Nˆ]\İ\ÑõX¤L=\Z—·²Se\å§\ê8œœWœÒ¥¶³\"¶\ëÔ­q¤@©›—\Ä\Ü\Ô`¸¿~ıûõ\ë[e‹5 ¸È\ê\Ò\éô:^ÖŸ\ìO=¹\İx\í}\×\Üğ Ù˜òó{;÷©W\ì{şù!eSÛ¯\ßzğ\â\Ù|py\Êö¿y¾\æ™M/k\è\Ã%p\"ûRv+íˆ\Ö\rRšPò|º’Hœ\Í\â³nNO\Óø\ä¥yA¸lD,VZMz†LV»\Å\î3™z¦ú¼²¯§W\éi\rY-i\éÎ€Ê¥- ‹wZiu¸+\ßm…ü³´¼\\\íP;œ¥…¯©¯9KÕ­‘\"ş\á“\ßC±º­•\Ö%V¹\ÒqcA¦4\Î}©:\Ë5\Í}…u¡k‰u¹\ë–\Ì\'¬&% 	¦3[¬6YOBV\ás\Ê¯õe’†°’¾­Kªœ\ÖFG:¡S}^Eöõ´:“S\ìLN±³K;›¦\æh ‹H YŸ¬ªOV\ÕwU\Õ7……\Ú„\Õ0\r\Ç\ØÑ—ø·\Â+\Òbd@Kú¤\0X»f\î\Ò\Ñ+óc\ä®wD:$ôñ\ÑH]—Z>u€\ËE‡*˜%\Î+}z“¸r!µ\\½¤ôwsU,˜Bß¿Mòg=‡e‡\'¶úï™½\è…G¯+>\ß\å47Å–Ìšy›«5øÍŸ¯zkö\Å\ÓnX\Ùyh\×\ß¹1\í¾¥\Ñ®}\Äõ0½êº©7\ÜtS\à\Å\×/i™6\åÁ³|¹£½ó\Ç/9\×4\0²[y\nV\Ì\Õl[­D¶™\Zd£d\×\'½)‘k“$QN›\ÑB.$ša74ÿ\Ñd\n™B¥r2…\Ì!‹ˆL\Òm	jŒR\Ö5–<\Ú1J=\Æ5ªÚr./¥>z>øÆº”¾ÁT$>\Ô\Ï\é\ì\ß ½x[gGU?ûF\é†n‘?\Û=\Î\Î±O\'ß\×\ä–\ÍF€,‘\ÃÂº d:½‘\ê\Êd©Œ\èd-+D9(_-1$\ì¯F\Şn‡*¬®RgiiŸ\Ş)}‹S¥¾Å©·m\Û&\Õn\Ûvò©m\Û@ù_\ß+µJô°Ñ¬ \ì\ç¤\Ò8)#W\Ù	YŠ#2gPğu²\à++1v<nRt\Ê\\»Š4&\á\é!\Â$3	&t‹ER”™u¢a“x€F›x¿Àõ\'6»J«)\ç\á\Â\×Gjµ|4Z8T,T{«—f\ë\Õe\ÒJõM\å5]»zD5”Z2‘Qg˜£\ê–¬?ØŒ²E¶\Ê6\Él2*²l±\Ú:½\ŞbTdƒÎ¢\'\0±]¬º½Å¥\×[¨$ñ¼T\'d‹K–-FŸ¢|:I£s5#–¯5şŸv·31kNK\0\ÓõÒ¸1òvy¯,­”‰#D3±´\ë÷Z¤•b\áiÕ®ß®§‹ô\Ízªÿ£}×‡ñ\ÙL?Z\×x´®1­C\í\ÈHW;:V^–\ÑQ~ Œ[\ÙK•³\"‘\ëÔ­K\ÏJ±˜tGi\éRu\ëV\ÛÖ­K•xÜ§7©Šš\ÇWE}c\'Õ´\ÊvÉ ocG\0ö3\×Õµd^£\Ø@ü»\"\Å$$¥” \Î\Ó\é%Zü­\Ùó\ì©ù˜üó¾\á\Ù\Şb¥\íøp²©³‚N\"«6^yû­\\\Î.f_)”…\Ã/N¥³²(‰¯¥:n»Ò¦p,€\"\ëT\Ì\Åü¬fÜ”µ÷+\ÏJOX7J­\Ö×­;p \ë‡,‡Í™\å\ÈÊ’z\éz8zyşs¬]¤NLŸ¡\ÌÎº\Æy«ó~\é>\ÛıŞµ\äqº\Öñw[\n\\\ÈP]j†Lcì³–¥B\ÙWö(U\í rfŠ\Ï\"eúd£\Z¶Ÿ‡p€’\á÷Pa\Ó\nk\Íc²pc60ƒ…£\ï¥!\İ7u²ğH¤n$Wq£\Ôcu#;ò­Hy‡C¨¶H¤Û¡‘™G<:9”Cû–8sŠ‹d>\Ì\Õ\ZMu9¹’“[_9»s\ËÁ\Îx{\åS’?hsñ+|ú‹É—}¹\ä±ı”ö9|\âo\äò÷’\êuû\Ş.Xs×£‡\ï|¹ó\ëå›¸FxP&)m°#‹¤kÎ€Ÿ3x³|”P‡\ê³\Ã\à‰±\Î±ÒiÙ‰‰_¬ƒ\Æ\07-&±I9\\ò„ eø³TA\Õ\ÄW	UXµj@X¥\â{ˆ±cb$„9z¼U\ÈIŒı\Ô*R.&&a”\ÖùMN\Øğ\Ü\Ş,;‰D\ÊÉº_\r‹²Se}z[¨õ“2õA1\ÈY—–‘Fuf“\Åd5IºT·Ë\â–t™’\'Hœ6O¤¼A\â69‚ˆp›µW¯^½“ºbG°\È\ãö¸©.j£¡\Ü`Q\Âü\È‡‚“_t}\íü¦QWß¹\í\æ\Îu¤ô\Î\'úTüÓ¥£\ï|GiK\Í:ÿ¢\Î\í[Ÿ\ê\ì|º¡\èù~}*¿~òËŸzñ\ß,)m0£UK\Õ)>ƒA¯‡$sâ›Œ>3z\Îm…ª³D?A:/`\nX©)\Ã*‡E‚ÃŒÿ1-·\Z]9‚¨G’Dµº0Á“	²t¬yôÀ¯4u––©œ´Å`j0ñyT\Î9ù°9ùw\é&¥\íù\Îò\ç:­Ïƒğÿq…,V\Ú ‘l-Š~KR=\ï½$ ‰±_g!\Æ~\ÑB\Ç+|X’€$\ÆN´r1vB\ã%\Ê÷$\ëœ-ö&\ë‹K\âqA\ïxÜ£g<\å\Æ\ã,_<NËˆ\ïezYÕ’€²RyA‘¤\0V`\r¢¡aö\âg\0+°’¨ntLK\Ğ÷\Û$}¿K\Ò÷˜&Œ;„:zT\ŞU{\Z›\\\Ó\ÒB\êjç•\êÒŒ|‡$\ä<ŠÅÍ¯p\Õ‚U€\ÜKiƒ‚4¡²\äS`pUOŸÒ‚z\Z\'£$˜@D‘şc&8ö/¥û=ú².>\ç|¦ù\\¯z…¾¯´ÿ\áy®\ïtv¥\rª\ä\Ñ,†^f\ë\Ğj*`\Ü@\Ş;¦™yƒ›\Õ!\Ø\ïZ9¢ğ\íXYœ¼X±[$#5\Í6Œ\Ôd\Öñ˜U\ŞksŒ\ßÀk™UpŸFblq/¸eq†k„û1\Ê\Û\Û\Õ;Ú¹‰\Äé‹¤«Ä¯¤PPP\Ğc\ßk!qCW-\é8¨\íWk€o\Ëu\Â\à\Æß…j~a\á*\Ä09K\ì(	\Äf†Á@¨‰œ¿M \â%/Ó‰pB¥5+7Xt\Õ\r‰‰ù |,G\nMV^VL\İi\Üÿ]\×Lm¨\İà¢™ye‰\å\r‹d´Œ°Œ°K=\å\\k¾­FºP^`½Ê¶\Ôj0S\ÅPj\ígM«¤\n½fij3\İK\ï“V\éW\ÖJO\éuNj·\Ùz+Ô¥(\Ô`±Z{+—¢,\ã\ì\ãˆF(5Œ&³\Ùjµ\ÙT>Oõ\Îf\'u¶Ñµ°’>-JÀ#}4·\Åh\æX\Üø24\Ë\"31·Ñ‰°s‹ 1bn±sgÄ±¤\È6Z€}®J\ÔøR@©WšI‰Ñµ\ëƒj\Ó\"\é\ÜXW–vŠ³¥°[Ö•eœ–<P‡´òò2\î!\ìz2\Ôa\Ï,½N˜3K¯\ÛÚ§7~5[ş;\Û\Êv	«¥*j_\í1vR\ÍFX\Ù\Ï\ël&+~†\×\Êvn–\Úòƒ¥\ÖÛ¹¡©­¨¿@_,(µ\å”\Æ\'¥v^c\Z\ëH]m-¸8‰\ÛÓ¯?	:B\"{I¹°·;½/™B”—;\'¾\ĞY£´øş\Îs\Ç< <>\\~ûD_yß‰\0—®Å¯´ÁH6%v¢†;ô¢Ø¡™…_\'%µÄfq\Ój‰?Y3PI\n\è\r.½\Ş@õ’d0Ê”\ZõY\n”k‹\ä\Îs4£\È\n\ètJR£)œÿ…ªS\â¢c?ia!u3	˜Ç˜\ë\Ís\Í\Íf\Ål\èZ~øR\àÚ®YSRKşW	fÛ¿.\í&>ß¿ú’\"\\•©ubY*S…fB\á,\åŞ¥Ò¥²˜á¸€o„\Äö½dq”G	\"‘\Ú>½ù2>lrM«A^*\ÅXû†\á¥­(•\ê³\ÓK¹i·!½TŸ]GynH š9Tª·¹Jõ¶>º!¥ToËŠ£Y¥z[*G^—š˜ÿ¤“KgœŠ‰£\Ø\"_—h\Û\ë\';•¶‹\åEÇ‡\Ë\Í\'šA1•}¥\ìQvÂ†L\âÖª2\ìÄ¥º\\™\ÌLYVe—\ÙcÎ”Ÿöl°½f“<´L\Z\È\Ò£SF{´Œ\Z¥\ÆxZí˜’2\É3%mb\Æ™·z\î£jºO’œ>³15i¶¥&\ç<•KšX(R\Ã=\Ûø.—\ZŸ0}r=\Óóó>MúûF¨.Q™ÏOa¹Ğ\ÍY$\Ë.V!»\à»x¹=\Ì9 \îq&/t§i¸to—\áû«\é[\×5\Û#ë…­«kLQ,’¹\á%l\àş*Š‹\à(¡\áP6¦’e¤\ß\Ûdø³­6o\ïl[û\Éúğ’¹ğ\ë;\ß\íü¾E.#½\ÒùÄ§{;×¼ø™ô\×ÎŸ:·“’¹˜ÿ\Øy0nıÊ§”6X‘†#šoºc¶‹V©U®\Õ]²\Ù\â³\Ûlğ¤qƒg’¤gøH6I\ØÀ©\ë\à¸Á\Äihv·ø\È\r\È iVA2« ™U\Ìú\ß.\Ü	©‰¯¿g»¥Ÿ¾~\'ğQjcœ´	²&7n»q·‰0j}4\ÕEƒA‡#X\Ôe\ÏÒw¼ô®\Ú\ï:\ß\ì\\F®\Ùôp\İù}n\ê¼Ei³9§o¸\ì\å\ÎS§“\Èm‹&ß˜j\å;ˆG\0\åy¥\riÈ¦µ \Ól#\Î~\ŞIş‹\r—ùe£p#\ä\çº\êœk\Ü%´±$sq\Æ\ØşõÎŒgŒYŸW\â\àé¬¼5\Û±3\Æ>ZŸ—;3\â\å\ÎQ®pf”\ä\Ú\Îóo\ì½\Ì;\Ïx•m¡ıf\Ó2ûŸ¬O\ÛcöC¶¯\ìª\Íb	8\ì.‡\Ã\î°[Œ\ÎL\Z\Ìp›tN\î\ÓUÒŒF·\'#\İ\ç\á=N\ì|ÚµT>	‚Ù‚-\Ò\Ò\ìv›Á—\ä\r_’7|œ!Œ|z}aÛƒü\ØHL«.9­:\îª+\áƒ\Õ\é8Ytuœ¹9\Í9RNvš\à4Á!i‚C\ÒşS\Ñı[½\Z\Z´ö÷¬û„ğ¥HK\ì›øÊ™`”H\äT™ZVZ(|³q×¬r\Ê7ÿg\î\î‘0r5“A³—\ÚÕ\ç@®\0I£X;m\ì3-#½Ô‘^\ê\ÌN/µi\ŞR5\ÛUªfûK\Õ\ì.\ÕYË¹1\á£ó¸=)!\é,š…c\nG^ğº|\ë;W¿õÁ\È\Õç³£¯T_~AA°\êsò\ÈÍ«Fı\é±\Î\ŞJ\Û\è7>¸++7g\Ô¤\ÏM·\r0\ëO]!÷_x\Îq\Â2™}%ÿCù\0½\é«‘—8@\'Or…7Šci*Ÿ€t3´&\Ï,IÄœD¼ID-–Wq4H$N•¦\ÊM\Ò|Y\Î\Í\ë+•z‡I#ô\çgUú+r†ç—jõ“³.\èqKŠ-Ä™‡\ÏqN\ÉM\"\á$’—DBbú\ã•\ãHn	\'‘<Î„\Ã9\Ö\Ã\ZÎ¡9R^n?{I¨\"·²pR`b¨:÷Ró,\ël\ÛÅ®\éi\ÍW[¯¶_§^‘Ó”»DZn¾Åº\Ü~»zsÎ¹wYW\ÙW¥ú&tA0\ì\Ìg\Ã=I\è™á”‹ú„1Ö‚…™·d\Ò\Ì\\·µÀ——Kr·\Âõ_Ü\æ+0ú|nI(÷ˆ\ÃYZ\çp–&¢:\á\Í-\ìˆ?™ZAn\ÍjV‚\Ş,_¦A¯“%ª#¹9\Ù6«Y§ø224\Î\ê+2HF‡\Â!#¬•\ÈROæ’•DGb$ª\Ù\nx“¼\é\Ìp\Æy\â1áˆŒË¨1!C«aô$=ùrg³\Ñê¼\Û~şÎEA\á­\niŠs·`\ØI\ÂNn4ñ\ÊÎ¤:»|{\Î	\\Z\ÓûLo¨\ëFˆD\"j\ÂÑ“\\\ç\ŞõT]\ä\0G9N•R\âô”\Öö\é\r~°–\äô„º”ş>Z—¼pN^8Ü·$\î\éNxˆR]·\ìB¥e\ç„\'¿dò\Æus?fò \ÎK\ÇÎ¼\äú\ï\ï~\ì—%J›ıù§£” \×4_½\ä\ÄC¯wşpùP½üö†6UT^ò4Dú?6}\Îß¦\Í|g±\í\Ö;_8º¸xvA/.¸b{\Óü¯¹d=Â¾R²•6¸ˆE3…\í5r\áMƒ\ì\æs\ãNI-)‘†\Ë\çØŸT\ÙõP?\Ó]I½\éJÎ‰+Æm\à:\Ï¦I»”vÙ¥Tl³)×g‰}Z]ÀM\î1nZ\ï\ënvK\î\ßY^\Ã1%f“P¢¦¤³©K‰š„qjJ*QS—5Õ¥r\ãôW%\Zw6T\ë\ê\ZO_g;\â÷%\"¨#Å„\Ù\Ò\×Q\ìp‰\ã	‡\\ÿÊ´\Î;\ß\í<>÷•s¿n\×¥\í\äº=\'»ƒX¿–FŸl\Ùü\âE¯(\Îc‡d¯<=ĞŸ®\ÕòVc¯tkF¯\Ö^½J­ıRûg\ì5¢Wµ®\×,\ë\Ì^õ½—[—ô¼\ßı@\Æ\Ó\Ö\ÔI\×h¸SÀ±\'ÓŸ\é±!ı\å[Ó·÷x?uOC…›ø8£;ø(\Î_\İ}9yGs\Ì\ïñ§Eò{•”Ê¥ù#\äsó\'\Zj#fFX–ZŞ´übı%\â\è_b#²Z˜S\â)\nºÒ¦ôœÓ“öô\Ú\Êm+l«mÌ¦¬¶½`;l“l]\î|›¸\Ù`ã²–¸“rTò\ÓY›8ƒµ\éø´-\Ì\Í&v>6›Wò\Ä\è3š5-_,‰÷¸¼^=ºº\Ê<S‘W2÷lPN\ßW\Æ\Ï¸“€Ÿ³rCT,–¹Á\ÎW	5ûmœ¯rd>ó9üZ?œÍ‰\Ç\ÂXùT3ó\Ş\åˆ~\å\Ä38B/\Ôly\Z?\ç\n„{‡_+¥\ÜL\à\Z!c»’\ÈQa†ûğB\Í\ê•ô.m/¥kJI)¿ş \Í\æ¯öˆOnZv¡\Ğ/…B\ã\n.\ÌÙ¬Û®£~]¹\ê\\\â¸Cœ´\é\â&6aSˆû!º4aLXxÿ9\ÔU\ëlÂ°\Çùº>º\ÌCqF\×@‘ˆZ\×—!:º¸ZX‘ƒ9\'ˆ”wœŠˆ³·Ó¾\ÛW\Ş\Éc8î¥Dwú£1—\ë\Z¡‰ú‹§oI^ün0ªÉš\êr{BaI§·\ÑT‰şıúJe\Ó6\Îza\Ó9M\çö½ûR\\¹l\ÑÂ¬h\Ú\å;nYö\Ì\Õ\è\É\Ş\äõ\\´u\Î\ä¢\Ëf\Îx4œucõğgoµx”\Ëf\Í\È\É5]^pvmcZ\ã­UZ\Ãyg]u\ä\Ä\Íg {zx\Õ#Ï­¿pô\ÙWr;u	;$ó=µŠ,ò¦v\rQ,ö¥¯R©(\åş¨Ÿúı\Ù\Şb\ïP\ï\\ÿJ¿n`J™»,\ã|÷ùu†:k½\Îı‡ŒY†K­3ì—»/\Ïh÷l\Ù\íÙ¾?\å[Ï·\é_d\íó3z@)´ºz+\åvM9\ß>F¹XÙõ£|\\µ¨©6YG‘\é\Õ\é‰)\Õk3§%-´äŠ”\Æ\\®`\îœf¢š5s½¹\Ù,\Ç}\ëf!1f\áU7Ç½w9\"XTÍœ7\Íü‚Ÿk£\çsoOT\\Œ\ì\â(†S‡,\äAğ<\Çu\Õ(–\ÓIñ‹%¹”¶²’¬!Qr„\È~RNF‰pe\Í\å†p™\Ê\âN\ë¡•‰“³¬Gø9o‹ªn\Ş=’\ÆûF\\¼9’\î;§ÿš”³Õ¼²‘|/òD\"b¯\Z·rv,\ï(wp\Î\ã<G\ê\Z\ç¡1r;úùhªŠPv\äòüzòK\nj·\î¢\Zµ\Î\ïÿ²i6-©¾sÁsO\\±\à9¥\íÔ+F¯x«©ópç®‡Èª\ÍÕ·n{{\Çk\ÛøZ6†’:\äÁ\È ?l„‡Ñ²…+KP\Ğ( ]@5NS·Jl‹\ì\Än&Ü‰<d§×¬Oó\ÊfbK\Õ8Áô‚`z‹\Ø^«œ`z!X\Ûv¾·¶\Öñ?õ?\Çh!~ï°”añ)\ã=õ)õ\è\Òı\Ö\Ç\Õ\Ç3,kºi)\ÍR®°Ìµ6[Ÿ´¼h\Ü`z\Ñbq[–X¾ ’-{Š}}‘]²®;Ã½…g»s±k°G`„\İnÆ¯}ôÚ‰=ÉvÎ‚W\ì96ƒ\Ğ\ËÙ™\âQ¼œû¾µÅ‚—r\Ì?! „h¶\È\Ğj¢q\"š8c\í\',`Mp„&\Ø\á\\Á‚	FxS»¥\n\ÖKú.5g»øõ\åzª·	Ïƒ‰M/V\'N»¡‚vC«õ}2K¶vmy\ãò«‚«›W5>T%y„µ¨\íˆD\æ\åW\n\æ	\";K¥…j\İµ\î€0²H]ü\×b®¿\à(×¼º)\ÎSRÙº¬\Ã\Ş\İùÓ¼¯oyşSÿ\é‹&-{\æñ›f\İAnö¼´d\Ós„.~\á‘\ÌÙ—nù`\×+7€b8;$\íU\Ú\à@Ù¬]k¢²5\×Zb­°*}]}½\Ğ	¦q®ñ\ŞK\è4eºqª«\Ş\Û\îß©ü=eOúÁ”ƒ®Ã¤º\Å\í÷G2¸Bª\Ê\à\ÚIÍ±\åHûZ«h¥u¸k„÷\ÓD\ë%Öƒº¯\Ü\Ç\ÉQ›JR%›Yµ#\Ók\Ö;`JõJg(Ÿ_J§˜\Ï\ç÷/‰Y\ÌuØ“\Îd‚<Á¹ªº\ÃAT‡\æ¨w4;d¿\Æ97®N®b9\æzÊ¡\ã|\î\Ú\Ê!7>ŸGG\Ò\îHºº9¢\ÕAš\ï\Ü\àó\ë\Ü\à\ÌÑ‹\íWü\æ\äfıvı^=\ÓËœ?F\ë%½OÈX÷ô¾¸\\	†„>CğLº¯d\Ìiš†\Û\Ğ\ÂL\ëR.\"³L\ç\ê©HÙ„\Ç?¿ª\Z\î\×\rö\å[¸o‚3\Å\âúU\ÕH¦o]ô÷+f\í¼±~U\áúS\ç®Xğ\Ä\Úk®zd\ÉÃ·xl5‘–BmÇ‡S\ç;oı\íµ\İ\ïl\å+R;$û\äÁHEyXóø\áM¥\ÕRRg¬6O—f+sŒ\ÓÍ†\Ôø]]Aª\Ú8ey9\Ìs~¬wËû8¦÷ñq\Ì\âëœœ>\Î\Û\à¼,£Á{•\îª\ÔcôXš\n7±[=1nn$Kn¯}¥ºF¥ª*gzMz´\Ñg¸”$5{»&¦J%„Ü“\â•Í¸7ğ7\×4…Y\ãÑ¬1ö©0Ÿù%;\ÑK+7\ì8\å­üUÆ¼^%Q+±føù\á[n¸„\Ç/q3\ÈOün¾6L\æ/rÇ•i\â”Xğš£\×rz•$\ç:.õq\r8mŞ½b\Ş\ãº\Â+f\Ü-f?\İWr\æ\nS‘Qjc$r¬ñtƒ\Êz¡®\ìTcY\âªK\â\æ\"·l\æ%\ÕB\Üû\è\Ò…-O‚\Üa–­“şĞ–ÿ\İÆ¯;×§\'6rò©\åæ©·\ÚM\ÇZL¼\åÚ§\ÉD\Ïc­\ÄO$b!=:?\ëüE\r¼\Ğ6ƒÜ³dØŒ\'ùš“\Ğf\åxHO\Í\ç2{zaz\ït-}nú–­O[\r\Ö\Öhz{ºœ\ÎÉªeøK²V\Éb÷šH*¸RdI\Ójq±A\ÃMN\\A\ÄôòyreHô.\"¼õ\ëû(^ûˆ\×_²$]\ãÒ›®Ym´\Z.\ái\ê!\ÜL\Ù\\‘Ÿğ4}Ÿğ4¹&n\Å\äKa„p_\ÔK\Â*,-}iCÇˆ	iad&C÷<-SË„\ÔuD:\ê¸w²L\Ü,\åWF‡-\Ô\\ªCg\Ô\ë:ªS\ÎL8töL!‘^‹“Hc\æ;B}‹û–ô\ç[^^¨\é\Ô\âÔ£eõê”Œœ?9s@Ñ¸Š\íÛ¥ûokœ]2ü\çC¦\áõ\İvòbP\í+}#†½È«Z½Ù¬¸òÍ¹®óÍ•.1+=+\ßv\å‡J\Íı\\ç™‡»&\êk\Ì3\Ì\ÇM?¦\Ú\Î\n\å\ç\r\r\Î;?oeşš|}¿`¿\åù\Ã\ÍÃƒ•=\'\'ôœ©Ÿ\ZœÚ³>¿9wŞ¡\àw¡\Ãy[—\Z£\ëZ{xSôb)V\è-\âf´côˆ\Ñ\ë4Uñz\í¦\Êl¯\Å\äN-\Î->ıª\å÷\É{T?ky\â\ÎenZ\ÚQ=š§\Ş\Ó\ì‘ó5³…V\çm\ì\Ú\ØÓ¥=B{Ü¢Œ_üÚ˜\×\Òñt\\{\â©\á¾e!\âÇµ‚s\æ\ÛI.²ı‚™ü‚™ü‚™ü9›\í\Û\í{\í\Ì.û\í\åö\Ñv)qO^\èj»Q{\ç{6o\İ\î\å-ó›ğ:‘¯«¶§Gò\ç¹zŒúULÎ‘_Í¿xvü\ì\çÀ1ş—\0Ä¥Q‹v#\ê\Z=üz†\ØK\ä\éB\Ùüªg‹¾\Å\áû§œ¦ª/~Á\\4lşu\Ë\ÒldAô“#—¿wû¦«ŸœşÉš¿~sß“\×]»öù«¯Z[“16·hÚ¤ş\Ñ[IÙ{	¹\í\Şæ“³~\Ş~Õ³R¯÷\Ú7¿³\åµ-\\j—¿¿\á\"÷l„›µ¯Oõ”ˆ+˜b\ã•+÷•*¥6+?Û§¥z\ÒK<‡\Å\á’»WÑ»\Ì&KrÍµ$§›ûÂµ^œ–\\£VÜ¯„I»‘¸Å‚\ë\Ö\Ä%›ºø\Ä\Zù\Ö!®\ÛkŞ˜Á\ëÅ¡ª¸õ\ï\â-ü\\fñ÷\0¦ÄŸ\Û µG	MÏ’~%Q÷7\ë^ãº™[vS—˜j—˜R—˜|Wnü”O-\îWr„ÿøO\0;°²8Hx¦k¡-\â[\ïL\×Y\ßñø>\0T¨*¶£R\Ïs\ÚÁ…¸;ğK7\Æ7§•$<\Ôñ=@)\á\nz\ØBÍ¦³\ésm:K&±\Z\ì™ün1\"ü\Æ9¿¶¿ù\é9\Ä\Ô\ëRK[¯o_ğ\çª\Ö+f¹½Li;õı]u?xj\n}d\é5\ã\ï¸\î\ÔË X2~kzò”–NÅ‰¶d:\í²¡€|o“t6\Ä%‰\Èb‡$¼À\âp[P\' ^@c§’¦tQ’ˆc§´,qKFl\Ô$u\ê-‹=\\Q’ˆhy ğiö\ã\äm\\i\\cŒ\ZÛ{GŒzıÆ¹\Æf\ã\êD\Ö>#3šüF¢—©d\ÔñcQ­@´z=N\Ñ\É&>W¼Z^#G\åvyŸ¬k—\Èr@\Ş!\ï“e~‰SL¿\Ü5ı²˜~\Ù\ÄÛ—\ÅB!\'\n™\ï!ùÔ‹~š8+È£¿e‚ye\â\ï\Ê\Ê;\"ñˆ\â\Ş)©›wºô\Ì .¥:Š\ËZ[[\ål\ß~\"UŸ\Ø\rPöh\çX2PÌ¦“\Ò\æ\Ñø•-q7¡€6Á\ê4¾\r\Ğ\" 5\ßh\Ğ* ¬\ä*ƒ\äbe‰¢xŠ¢—e*+) V3•\\Ù¡˜õ‚¤\á$I\Í:½\×a_\é\".\'\Ãb±\æšL+\Í\Äo.76Küº‹ÖŸ“0qıEl¬\ÍÂ§cö‰İ¾…S\Ñlû|¡K\Í\é)®\çƒ\çüV‹ò½t\Ù(µrzÅ—(É·\Î\Ü\í.®N\Ç	\ê(.^ª\Z\âW\äl\Õ6¨¦Lb´\é3¢\ßóp\n“øµj\î\Ì\Ô\ëB\ÙKZ;gd÷ó÷\ï\×Z<\äO#\ä¯\ß{\ï—kî³¸K|b\ÍÖ‘Ó¸¼ ı\Å\r°‘šõtI:Cz·¾N“•3\ä#şW§K\ÃÀu\Û\ĞjEğ»¸\å\Õ@ü¶WI\ßxÜ»O<Î\ß\ÓrS=%vÅ¯¬Vö*òhe¯rD‘ü\Ê\\¥YaŠLÀÿ&-®\ìø›„\ÒK-\î[²\Z¤G@O\×|q\Ö\Ú-\ë4\Í\'X?a#Rœ\ïc,y8—\0Œ’\Ï\0.\Ü\r—¸!&R¿\r\\·\İ\Ø*.‹\ÅW\"]XŒİ¿)‰µD=\íœ:8’HV’|\Ş$’™D2’ˆ¨\Ã\é\îM\"¢8K\"–¤ÿŞšDlIÄDR’Œ\èO\×º\Øó%‘”\äBø¿\Ú;(·ªó\Ş{Ÿ£ó~\êuô\ZF#iÆ’=¶G\Z{f<6\Ä6mÀ˜`3CœğHm\ì?bL!`ZÀ¡	\ÈM i\Ò ¤¥¹ğ¹‹[—\0mBÜº\r4\r)¬J^¥Y^¬6dfº¾}$d‡®®\\\ãµöo<\ã-­££­}öÿ{É©7‚õFM*²§ğƒĞ«^\Ïnû\ç\ê\nİ¬\äÅ£\âQõ§\Ş™ÀKw2\ÔS2j,™Q¡3’\"¸ô‰Ô™ˆ;Ú‘<¹;ÿ@\æ=/a\å\ïv‰+2c\â•Y„™€\r\ã\é²l!|3]\Êd,ûø¹\Ì\ì\ÖñMb–ŒU\Ó1¥\É}\Ëk,w’$\Ù$OdODCŠ‹Od\×\É$³w$Ç§&ıv\ÒÀ§ªxl±j7\Ğr\'ë¾“\ÍAl†\êÌ“#@Ğ¸C\ÛaV€c®6*\Ùl‚‰]~fÖ®Ê¿­¯ßW\Ã\ìò\ìI¶‚x.?Nv\í;qvñmul9\ÖdÁcÎfƒ\Ş\ÄJ6ûl\\ÚŒ`\nƒƒÁ\Í8\Õ/\ŞF8Tn’\ÍHı\â]W]\ï5Õ—\İr„ù¹<–öÃ®\ílù\ß|•ÿF\ï#w\Ş\×~\Ó÷ÿ\ì\Ñ}£\Ã\×ş¯ı—^ù\á[\Å\ÂW~ô\ã—~\ç±\'\'º\è\×6}tğ‹O\ÜG÷\î\ÚuÁW\î™øqmM÷¦8QòD5¤ısg\Üù™ğ¯¡·…wB’ˆAYİ¬\\\ïû#±\×cS11£„­p4˜\n\ÈDŠšši,Ó–¹0\êŸ8\æ\çhgŸ\\Œ­\ãblM§³Õœ\ÎVszc5§³iDÏ²G\Ô2¤5:[\Í\é%\Ë‡\ÎVshF¨´FgFL\éD_\Ãik&®\ìbo\Çèµ±b\Ç\ÅÄ˜@Ë‘(7Q6†¢lôD\Ù|÷\Î~×­…Šş\ÎvÂ‚\ÎmZ\Ğùvd\æ=q¸\Òs\Şiv^úK¼\ãl‘×²İ¤lõ\ÇB¼FM¯ò¢’«jŠ&k‚\ä\\\ÉJ[\Öho…\Ò\ØV60jN†¦Q±\çÁO½²ş8\Úş\â5K·K,\Ü÷\Øy×®\èıô\Ävzû\'7Ÿs\ï&X$ü¹So‰]\â0˜\'õd„¥;…Ğ\ÆNWa+\Î6e-n,‘–*—Hk•OH¥\â£}±óœ\åÁ\å\Ñób£Qõ\"g,8½(¶9°Y½\Ò\Ù\Ü½2v‰¨RÀ¼L¸8p±v™±I¸*p•¶\ÉĞ¼”(»)]oö„úv¸0.\ßCl9K2•—dCÃ³|•\'3k[Í\\w°F-h\ëm&\Îk]¬q¨j\åò•92Ù‘3²€!^¾/\\ûZ’$ñ›\ÑP“$I´\0\×H–¿XÊa¡q \È&fÎ†\ÌS›?\Øl‰I\Ì\Ò\Z¨\æòœ˜(¦3\×S[ı|˜›@cM-)·y$8[Kc\ï”Æš\"\Íbh•Ã¸uu`µúñÀ\ÇU‘Œa\Øf\éÎŸW\î\ßñ\r\Í\â\ïÜ‡\ïx\î\'$z\Ã/?û\Úä±§ö\î¹}\ï¾\Ûö\ì¥!\Òu\×\ÎÉŸNş\å‘41ğ\Âş\á¹¾öLn;\ÄaBš|©º\Ãpf9\å8’y<C\Û33ŒÎ¶\ŞHoÛ¢¶k3wg”Ao0y¾w~r­r™1\ê&7*\×œ\Í\Ş5\ÉC™†_‰½’øaúhøhúõ\ÌT&\Ú)–œR¤Ot>$\ï¬s\Ş\Ğ\Ù6\é\è®%DS\è,’¢)K+^ñú€ˆ\×Â­‰\çh\ÄÑª\Úzm·&fØ°È°!¢O½YÕ™‹;V÷o3\ÇQs<²\ï8\Òpl÷1_÷*\Ór\Í\ë›`}sl\àw{„\ê §\É\ä´8‚\Ş9\ÑÄœ\Ì$\è;‚Ú—Ì‘OP\ÃT:~ôds¹\Í. Pız„1\'»\Ğ\å\nM\ïø‡\ïıƒ\Ï\Ùø©\×nX÷ù÷‘»şò[;¶?1¹!ğôŸ\\x\á\ç¦\îhò\İ\Ï~xp\â]\á\á\ÃÏ¾ğ\Ò\ßÿ\ÎK\'7¯‹\Ã\à@Š\ìªn\Òi‰c\èrz½!DF\â\Ë\ãw§H*¡Jr$}n\è\Ü\ä\ê\Ğ\ê\ä¡+’\ëÓ»\Ó/J/ß”~nü\"\æÌ Y£ }\Æ2ú!c\İ@lü$ö³\è\Ï\ão&Km\"š\áDJ—-)œu°<«ŒF¶úÂ¸\ám©™~\0\rñ6qìª½\Ş\Şm‹ifúI³w\Üf¦´\Şû“‚\ÍL?63ı\àb\Ì7\Ü\ÙQ|7p:c3{ø›\áv\Ôrè›³\ês\'\ÙÜ›}096\ß0\Ìl<2û¨\ËÌ½#\Ç\Û\Ò\'ZwjÆ‰“\í:Ç‡N~ka+qk\Îf\ã\ë;Á\â>³xßš§\'ÿm\Ëozn\ëƒ\ßŞµı‘\Çv~\ê¡\É\rTY°’ôù\É?~\ä®\ß,ş÷\á\Ã\ßı›ÿ\éop¥|\0}^^­®˜\"H:ÅŠ¸X\\-^-\î%\ÕUTE5C®j‚ }AS»\ïVˆ’Í„Hˆf[Jø§\ë½m#\r…ğU·\éR*±É²eı\å›Gü@Y\æsƒ•Á%\Ïş.ó\ÈQg\ìø¶£0\Â\Î\æ\ç1Q\Î÷öX,\Ê}l¦,ùŸ\n\ß4*K÷¶‡7Œ\\vùğ¢E.§\Å\Â7¶.üV×’‘õ\Û&^#So	Oˆ\Ã0Gx¢\Zò\Çş\"6\Îşv\×GcW½Q¨7òõ‹›`‹\Ñz#[ot\Ô|©73;G6œT\ÏW\Ï\Í]’½*{£z—zk\î‘\Ğ_\Î|F0U/ó\æ,ŸùO^ I\×P\êô-6ªŒª£Ú¨>jŒš•\êFm£¾\Ñ\Øh\î/\ì\ï²1\0*7c^n¶V¿²pe÷\Î¹İ¹/h_5\î\í¾o\æ\ç<¬ı…ñP\×\Ã\İû\n\Ï¢\ìµ\à\Î\Ö\ì€k\á©~£özkÁF\íE\Õƒ6Œ¦\Ö)]yC™BD\Ô{\Úh\æ\Í\Æg2\'Y|$¾*ş\Ñøcñ¿Kv¼=¾%şZ\\l>N\ãO\Ó5a\ß\ìK¦U\ÃøpS-r„P Á\ÇCû\Â\Ñ\nó\Ë8–[!¤g´mSmKEdL‰e\á*¢Ÿ\ZÃŒ*oVC8Œ\ÄTŞ ‰\\¼\ZŠUzq÷>f\ßg*\×0tMœU‰gp\Ïx÷ÂGiMœyPp\ë¢5ñ\ï\Ğ\Ë@úõ“\Ì\ì•+O:\Z8R$E|NÜ¿Xme\rÜ¿ˆ\Æì¢ˆñ/\ØK1Á £«XY\ß{¨—ô\îî¥½\èb\Ê;”Zµ	Ì\Ä\Zx\\l´´\ã±e\Ø(\Ì\älvu±Ù±Û™\Ú\äö›jMy,U§fcfIÀvö5 ¨†(\Ä\ç\Ö<Bc[W\Ô\'$V\ÒÁ)•m[Y„)•¶¢_¨I\ÈC¯1+ı°•…Á Çˆ=ü\Ï„©\ÅÁ,¾¾Zíš•\î„g\\\'\è„AÊš™$¨\İr’f\ÉI’g’\Ğau&!\Ûi\Z\Ê-Iº»TM*‰Ihw\ÚpE[\Â\\ÿ“@\Å\Ò-·\Ü\â\çûøs\0\ÚÁÆ¦\ïhI}\ï*tõĞ¾\nf\'\èEY¬7³†\ìµ\ï¸\á\Æ]}ù/<ÿ\åU\çô\ïYı\é§×¹\Û7Ü¸1\Z¼õ¯\î»d\ÃóŸşû“…©k¶]u\î\Â\ÎX¾w\Ù-+—\\\ß\İ^Zz\Ã\'b^4¿3\Õ\Òr\åsn]÷õ|\ç\Ö\ÜÔ¯i1ğeğHûS`\Ô\ä¿^·(õ†\\oHõF\ç\í\ë,TT%«;•\İq\Ä05\"@\ÔQK¶&ES‚n;Y\È³ey\ÂP‚yƒL\É\Êy\êy\ë\åk\å\İòİ²rF~@~\\>$‘%–\ÚP\ËqÀ5küš\Åh\Õr¹jZ\Ö\Ê¹ŒK(i\Ì&e–)Á.mß¡!F\æ=qõ	VV«È·_\Å+\Ú1Œ¤\Æ+š[.;\ßk\nœ\Î{¾/]X\î|\İV,::‰}|\Ó\Ì[o\İw\à@¨Ôş\Æ×\á«¤W|È›&\ïü\Ü\ÄV\ÌL Um\ê-\áu±\01ò\ÇOA­¯B3¡(†¾¿]Ã•Rˆ\ä”P\Ô ¡¨.\æ¦\ÊÑº.\ÖÑ†.\æc\n\ÈS§Ó¥^¹\Zqr»x1÷’\ïHbŠ”\Õ\íaŠ\Ôc\æ\n–!l\â)›ò\È!x+ø\Æv¡M¼ \×&H<˜JˆÆ‚U\ß\ë]ój\ãBŠ\Õ2\êõuUd\Å˜ß£q!­y<4\æ\çÀgd\×OLÅ¿\Ì>´2\ŞbX«ùN–şE•\rùSöaNˆe\Ú&•üôaArD#	¦\âú\Òbñ\ÃO_-2 «À£û(2#©0r\ãK—?´\Ê\Ñ÷\ë\î\'/¼ğ®û¿º\é\æU}\Û\é½ûîœ»\ä\ÂÕŸÿx÷e @_’X\0\Î\Ã\ÜI6±ho¬fnV–[\Â<xØ¢¬ºTc…¨°\\f$ušâ‘¼€š\"Iƒ€ª\r\äX\×\ì\Ò+‡W»\å2®!ğ\Õ&öd\İ\r/i¦; Fƒ©Š‚\èø\Ô/öSx\rbÿkhuS\Ó\èNwà­·ªj6_h6·^®\Ş\Ô\İSLwO\Å6f@·Z\Ğ O[\nK´K\È%t­r©z5¹šnP6¨»\à:r½^Ù¥^§\í!{\è\í\Âòg”?Q¿÷«÷hß†µ§\á ü„ö=xN{^\Ò~?\ÓŞ…\ã\ÚL\rZ¢Z7´ù\Ú*¨jj \ZŒVUİ¬\Ô\àK\Ô9U›ğ¢ô”\Ö\à¹Àû˜Á³\Âî¥€¡cœ\ã+¥\Ãş..Á\ì‘6\Z’\Õùš¬(yU«ª¥yaB  i ©ŠB)‘dM€f\Ä\È*\ÕjUİ¥«Hò@5°;@\ã$YU3´J²ú/ş‡\å±D|blb,;vt¬V]£‘\á´\æ.b4x-\Ær\Z«‡-•J¤\Ât\ÃP™ÿ3¹\éÿÍ·\ÇJ¿zjò“ba\â\ÖOl¹x\'ıúC\Ø\0Â¿‹p(Á\Ä\Æ\ÚHóC/04¾\ê\é\Ù\í\Ú8Š\ØD—DªJT25\Ğl¶ˆ°g£a\å\n’\í ±³ñ	\Ç\Ïñuö—\Ä/)_¶¾b\n’\É/Øª]$„\Z1N\Ôo!w\é\Ê\ì\àGÄµòZıR\ë>r¿v¿~«\ßúó²ğ’ú\æOœ7´`°ö\ê];f:’_ˆ\ÍÂ–-5AÓ¨\ÄòñD–|·Q²zµ$	²¢ªD’Ô€(ºm;–i\Û6€JM]0M²©­9\Ï\Ãó*uò †TšÏ›\Ä\ÌB\Ø0MUJi\Zh«‚$¸Ì¼\É\Èjö\Ç$õ¦ª6N’«\Ò\ÒnV³cq\Õ\Ê7\Ñ\ì* °Ì½‘­\àÇûov\"v\Ìy\Ã9~Œ\åVû\ï4ş\Å÷z¬öf}\Úyğğm{ò\ì\Ëy\Öÿû¬ò¬l9CC\Ê\ĞÚ¹s0-u¿k\ĞYšbÛ€‘õ„¬\Çn\ï\ípX¼{d€d;\ÔjªeSZ\Ë,e˜LÀj)•	){8j\æ—	\éºˆMnüòO\êI\Í\Ì\ïû\Ñ\ä=ä³¯¼<8ùs\ÚM&ÿsÉœE\åw\'‰¿#ç¯Ã‘\Ô\r ¼(À\"ı$id©úÎš\à8ıBƒ¤7\èU”ñ©¿«ªA¯B†\Óx\ë™\êù\é\ÊÚ­\ÎvÈ€¶Œ|ˆ~HY¦®rF\É\Åôbez³‰\\A¯P6ª7\Ê\r\êg\Ém\Ê\ê’\ã4W\nd†RR”o*?\"2¾ÒƒN¤Bg\Ôñ©«ÁBU*š–\'4L%X‡…~,P’%Iû˜	~©.¼p˜%K£\ã\ÄŞ¯(r@ú¿ô2\0Q‹1Z\Ö|À\"`U­õ\Ön\ëm+ÀŒ¸9\Üd\í\0\í&B²\n¶Àcv¯¸\í\ì\èÀ·E/ó\Âa \Ã\ØÖ¡£%ğ\âL\àZr\Èycdh\â\r_Vû˜;Ö³µlõ\Ú\Únñ\è¥f‚‚\ZÀ?{\nK2>õ\ÌA<‹x*\Ù±ú¦_\áe\ãÕ½6„\ÚoL¨J4¹PÅ‚~\ŞõU-:@\Ã\ÑšˆN\nLU\í#RgG_G„\Èó\Ê‘núğöK\'W	WNüõ–\ë7’_\Ş+(Ò½\×M\\~ƒú§05\åg&¡8€\Èp\'ü;\0$«½`d]‚¥%J<E³0/•[û¦÷z´±×\àU\0è¯¦\é²*NÁËªš†\ã‰\Ê2œ\Éo^öùetYj|\ê\È~\ìnI£;6	öMMÁ“[0V—\0\İ`2ü|\Â0ÿ	’\ÂñŸ‡¥5\í©\Ù)\ê¤È¿¥¦ğÿ9©›SBJŸºÿÉ¥%BRŠ\ß!.\æ\Ù1>\r@{\Ø+{	€Hp\çk\0½‰Ì‚X\ÑnºÏ‹W|ûi6_™-™¬Ãä–ƒ\Ãcck4\ÖÓ¥µsô¯\0\ĞQ\r‘T\Õr*\í©U)šr‡\ØQLŸ¨R~²^¥«Ï€\0Wa\ë\ß\â“\ÒÚ“ûşd/^¹™ì¦¯a‹p3\Ü,[`¡«\È”V¥\Â\"’qº~/½]§«@\\üñ·˜şY1q|F&\ÆX\ì\Ì3®†Be\á\Õ\Û~õ/\â£$6ùÁó\0\äY¥¨(^E~\è°\å\ÃC\Ì=\n €Á‰ª¦Ÿ•\è\'3/B\İÈ\å1¤5\Ğ\Æ>#‰şå¯¶(šz“e§úu&\ß\Ï÷$ñ»ô\áÀ£\àÁ}UwEªJĞ‘¢\îÁ =¢Œ\Óñ½¡qœ\î¯\Æ\rˆ£3}§~‹³\Âıš·n\Å_\ï\Ø÷‡u6ñ\Î\Ñ\ã¾#\nFV¼ù«\ßNk3\ÃQ\Õ\"B$Oa!\Ú‘(%aÁ\ë\Õ\Ò{I„†zI”„z‰f*½€Ÿ5Rg%”dd,T@+³vTFa…Á€²\ä\Édp`\íğ5:3Yù„\Í|bq{6%\âwÿ`xx^º³²m[.›\çùš\É\Ëh\n<ˆÀ9ûu\ÕT\Ç\é\ÖWñ\Ú1N\×UmJ4cPÿ¦´3¸‚Ğ¯’q2¼/ú‘\ëñôM8Ç?Š%:¶¾s\ì¸34w7¿\Ì\nœá‘ £“/\n…®\ÜŞ±æ’»\ï¹hX¯¦//´y\Ã_y\â\ZmMeùv\ãSb\"\ÜL…À^¸C\ì~&\0a–T\è\Ìfq\Ğk>ù\â\Î\É\É\'NN\î|QøÍ¶·œœ$ô\àön\Ã\Ï\Æ\ÊL\É3\é<ø0\0ñ\àÎ©\Ç\ÉFˆV5Š\Õ/\È9”(O\Ñp÷@À\ì\×+\ìúˆ\"¶$I\0©±EY\Æ{(€¤ÈŠ²ŒEy\à’(I”Uü¶ I€?Mb¿\ì\Úrg\"œ\Z¨\ßÓ©\ê\îı¦ù\Ür8‡\Ã\áp8œ3CWO\ÖM²,\ã\Ê]nl‘AU`7e›ø¯©Y–dYeA\0AÇ½EYñKO\Íb¿L(	\ï¥N•\Ğ¸n\âp8‡\Ã\áp8§L]›V+¨›D›tSm‹\nªª\Öt“®jxó\İ$Ÿ¨›D9\0­N)¿Kv\×Mÿ=¨Q9‡\Ã\áp8\Îl\Ä\Ön¾nRŒ\Ş\Ã\Õ{C7é¨¯P\ï(ø\Åz k€·\ë\àŠ¨(¨›Ll\ã7ñ¡Fj\0~—J«n:A!N\ÙOew\ï7Íš”\Ã\áp8‡\Ã\áœYpL\ãdİ¤ú\Ş%µ±E\Ã\Ğ}½£šº¡ƒ®Ş®£ªŠªŠª\"2İ¤ªj]75û›ü.¹núĞ¬I9‡\Ã\áp8Î™E\×4§\İ2X\rs’¦uS U7\ŞS7¡VRU¦›°-)¢z¢¿\É\ïRmõ\àY9¡L\Ä\ïMÀW|§ª»÷®›8‡\Ã\áp8œ\"„\ëdİ¤\ë:ª\"½±\Å\Ë2}¢Û¦m‚eb¹¿šµ´uMAt4¬\ï­0ªE¡¨…÷I\ï¥N•Ğ‘ü#?[uS³&\åp8‡\Ã\áp8g\"®3-/°\ZV\n\Ç\ï!\0£±\ÅÛ¶|b¸–cmŞ®c\èºnHº@İ„_\Ö.ë’®ƒÖ¢›ü.õV=£ŸÜ’\ß\Ó\ÙZÏ»Y“r8‡\Ã\áp8œ3K\0b\áà´¼Àj]gš½‡«÷\Ú\\\ÔW¨wÌrÀuÀm\êÇ´Ë”-+ ¶L\ËR\Ù\ÂP>£ùA\ì\×h\ÕM\Ö\é)$\'ù=­u\é\ì3}\0‡\Ã\áp8§A\0’^xZ^`VV¼³mW\îvcKÂ¨¯ğ¦\í…\".„ƒj:¶mÙ¶l\Ûø]·Q\Ü[µ5R³\ã\Ä\ï\Òj\ÕMö\é)$W\ÓMgk]:\çL\0‡\Ã\áp8‡\Ãi A[<:­›4\Í\×M\ã\à\Ê\İil	A$‚:Ip¼ˆ‚H\"M\ç\Ñql\ÇQG–A\ãŞš­8˜\Õ\ìNò»´[õŒsz\n\"\Ô2«\Î\Öú\n¨Q9‡\Ã\áp8\Î2\ÉØ´ŒÁj¨8‚Á ®Üƒ-ğ<\ÔI*@0\é\Å#\àEÀk\ê\Çu\×\Õ\Ü \ê¦d\Ğu]\İQƒ\è[jv\'a`Ÿ\ë%õ½‚~ju\Ó\ÙZ_¡Ù—\Ç\áp8‡\Ã\áp\Î,2t$\ãÿ\İ…X,Z\×M±DbQˆ5õ\ãİ «\ëº)\Ô]\ÔMv‹;\É\×M,-Š\ë¦ÿğ)~Ÿ9‡\Ã\áp8\Î\ïùö\Ôt8V\Ñ\ÃJ\á‘H½K‘Æ–8$Q_¡Ş‰´\'\ÛâŒC²©Ÿp$	k‘ˆ¬‚Ü{A-‚\Z)x‚û®”i\İ\Ô\íW«¹w*P}WÓ©\ê\îı5*‡\Ã\áp8‡\Ãù` C1—™––…m<\Ï\Ã(<¯±%\ét\Ê\×!^gº#\é¤›úñ¼ˆç™§i \åpo+lxD[d‘\ße¤U\Ï4Gû\\^\ï÷¦V‘\âTu÷~ƒ\Z•\Ã\áp8‡\Ã\á|0Ğ §\Ğ9ıuAXE«9$‰\0$\Z[Ú¡££\İ\×;‰|G®:Ú¡£©ŸD\ÂK$¬DuS÷¶=3\áş4=ˆız­º	\ï<\r¸kº\él­\ç\Z•\Ã\áp8‡\Ã\á|0Ğ wFa\Ú-\ãºØ¶ •J\á\Ê=\Õ\Ø\Ò¹\ê$ 5#\×\Õ¹\È5õ“J\ÅS)+•240ºqo7n¥\âkqœø]\Æ[ı@\'(„\æ/…úÿ¡V‘\âTu÷~\Ó\ì\Ë\ãp8‡\Ã\áp8g\æÍš1\í–ÁjX\Í!N\ã\Ê=\İØ’ƒ®.\ÔI6@zVW1]9\èj\ê\'N¦\Óvº\Í4ÁœÕ–N§ƒI»-	‰w’\ße²\Õ\Ôvz\np\×*Rœ­õ¼›}y‡\Ã\áp8\ç\Ìb\Â\àÜ™\Ó_¢\naÛL&“€LcK‹¨“l€\Ì\ì\â¬.(vA±©ŸL¦-“q2\ÔMsq\ïP›“iƒT‹;\Éï²­U7á§¡\0·\í»š\Î\ÖzŞgú\08‡\Ã\áp8NôNË‹h\Û!\È\çóy\0\È7¶Ì‚9sfù:$?NeÌ™sš\Îc>Ÿ\Í\çCù¼mƒ=€{G³¡|dZ\'~—\ÙV?\Şy\Z\n\ÉıR\Şgk]º\î3}\0‡\Ã\áp8§\r\ËGú§‹\Ç\ãØ@±XDoR±±¥\æ\Í\ëõ«†\Î\ì…y½0oº(\Åb¤Xt]pGp\ïx!R\ÌC®Eù]°9]f¯xz\n\ÉEü¯—:[\ëÒ¡F\åp8‡\Ã\áp8\\X½dxº8VƒÀ\Zx====\0\Ğ\Ó\Ø2††\æûU\Ã{\Î:g>Í‡¡¦~zzŠ==±`‚Kp\ïT\Ñ\ë™\ÅÇ‰\ß%J^Ë§¡œ\çë¦³µ.jT‡\Ã\áp8‡óÁ £+Î›.\ŞŞ\í”\Ë\å2\0”[Â¢Eıª\á\åå‹–.„EaQS?\årO¹œ¬”\Ã¯(—Ë•öDy\àOÓƒ\Ø/J±–;›Àbç§‚˜/™NUw\ï7ıgú\08‡\Ã\áp8Nƒ0\\yñòi·LG¶S\Ğ\ßß+÷şÆ–Å°t\éb\ßÓ¿z\é\ÊÅ°t1,m:ıı½ıımóû£Qˆ^\Ü\ß\ß?¿£7\Õ?ğ§\éAì—¹R’-w†BrI_2­u\éš}y‡\Ã\áp8\Î(Qø/W_õ…\nendstream\nendobj\n31 0 obj\n<</Type /FontDescriptor\n/FontName /AAAAAA+ArialMT\n/Flags 4\n/Ascent 905.27344\n/Descent -211.91406\n/StemV 45.898438\n/CapHeight 715.82031\n/ItalicAngle 0\n/FontBBox [-664.55078 -324.70703 2000 1005.85938]\n/FontFile2 30 0 R>>\nendobj\n32 0 obj\n<</Type /Font\n/FontDescriptor 31 0 R\n/BaseFont /AAAAAA+ArialMT\n/Subtype /CIDFontType2\n/CIDToGIDMap /Identity\n/CIDSystemInfo <</Registry (Adobe)\n/Ordering (Identity)\n/Supplement 0>>\n/W [0 [750 0 0 277.83203] 11 12 333.00781 15 17 277.83203 19 26 556.15234 29 [277.83203] 36 [666.99219 0 722.16797 722.16797 666.99219 0 0 0 277.83203 0 0 556.15234 833.00781 722.16797 777.83203 666.99219 0 722.16797 666.99219 0 722.16797] 68 69 556.15234 71 72 556.15234 73 [277.83203 556.15234 556.15234] 76 79 222.16797 80 [833.00781] 81 84 556.15234 85 [333.00781] 87 [277.83203 556.15234] 105 109 556.15234 116 [277.83203] 126 [556.15234] 404 [604.00391]]\n/DW 500>>\nendobj\n33 0 obj\n<</Filter /FlateDecode\n/Length 369>> stream\nxœ]’\Íj\Ã0„\ïz\n\ÛC±$ÿ%`©bƒı¡nÀ±7©¡‘¢òö\Å;i\n=XğI\Ú\Õ\Ìx#\Ûl7½û©o)\È\Ã\èO\ç\é\â{’{:Nh#‡±7\âµ?u³ˆl³m¯\ç@§\Æ&QRFt\ÏÁ_\å\Ãf˜öô(¢7?\İQ>\ìlû(¢ö2\Ï\ßt\"¤e):ˆÈ¾tókw\"q\ÙS3c¸>\ílûw\ãó:“4\Ì\Zjúi ó\Üõ\ä;w$Q(¥T)‹º®\ëRş\ëeûCÿ\Õy¾—²PÊ¨’©Y&­Ah\Ã\ç -h\Ãd¦Dƒ,h\Í¯˜Ò”)}f\ÊW t\É\Ñ%[3U\è’á¬ŠAPV\áõ\ïU[P\ÅTs½^\ÎLjÀ\Íiş\ëû/\'Q\Ğj G#\rÁB1 	ô\è‰Q °8\Å&\nRÃ›\É-\Ø\É`.Ay\nÇ™½i…º\å¿-óuŠş\â=¹ÀCÈƒ°ŒÀ\è\è>§ó4/U\Ë÷<¿;\nendstream\nendobj\n4 0 obj\n<</Type /Font\n/Subtype /Type0\n/BaseFont /AAAAAA+ArialMT\n/Encoding /Identity-H\n/DescendantFonts [32 0 R]\n/ToUnicode 33 0 R>>\nendobj\nxref\n0 34\n0000000000 65535 f \n0000000015 00000 n \n0000003336 00000 n \n0000000187 00000 n \n0000031177 00000 n \n0000000224 00000 n \n0000003553 00000 n \n0000005208 00000 n \n0000004842 00000 n \n0000003608 00000 n \n0000003675 00000 n \n0000003743 00000 n \n0000003811 00000 n \n0000003879 00000 n \n0000003947 00000 n \n0000004015 00000 n \n0000004158 00000 n \n0000004083 00000 n \n0000004221 00000 n \n0000004365 00000 n \n0000004290 00000 n \n0000004428 00000 n \n0000004497 00000 n \n0000004566 00000 n \n0000004710 00000 n \n0000004635 00000 n \n0000004773 00000 n \n0000005010 00000 n \n0000005153 00000 n \n0000005298 00000 n \n0000005495 00000 n \n0000029833 00000 n \n0000030069 00000 n \n0000030737 00000 n \ntrailer\n<</Size 34\n/Root 29 0 R\n/Info 1 0 R>>\nstartxref\n31316\n%%EOF\n',12),(2,'oficio_interlegis.pdf','2026-11-30 22:35:49',_binary '%PDF-1.3\n%ºß¬\à\n3 0 obj\n<</Type /Page\n/Parent 1 0 R\n/Resources 2 0 R\n/MediaBox [0 0 595.2799999999999727 841.8899999999999864]\n/Contents 4 0 R\n>>\nendobj\n4 0 obj\n<<\n/Length 7173\n>>\nstream\n0.5670000000000001 w\n0 G\nq\n62.3622047244094517 0 0 62.3622047244094517 56.6929133858267775 737.0081102362204319 cm\n/I0 Do\nQ\nBT\n/F10 11 Tf\n12.6499999999999986 TL\n0. g\n127.5590551181102512 776.69314960629913 Td\n(C\ÂMARA MUNICIPAL DE ANÁPOLIS  - GOIÁS) Tj\nET\nBT\n/F10 11 Tf\n12.6499999999999986 TL\n0. g\n127.5590551181102512 762.5199212598424765 Td\n(Poder Legislativo Municipal) Tj\nET\nBT\n/F10 9 Tf\n10.3499999999999996 TL\n0. g\n127.5590551181102512 748.346692913385823 Td\n(CNPJ nº 1616464848944) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n417.7826771653544142 700.15771653543311 Td\n(An\ápolis  - Goi\ás, 30/11/2026) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 671.8112598425196893 Td\n(Ilmo. Sr. NILO AMARO BAIRROS DOS SANTOS) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 657.6380314960629221 Td\n(Diretor-Executivo do Instituto Legislativo Brasileiro \\(ILB\\)) Tj\nT* (Programa Interlegis - ILB - Senado Federal) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 629.291574803149615 Td\n(Assunto: Of\ício de Solicita\ç\ão referente aos Produtos e Servi\ços do Programa Interlegis) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n4.5320411871592894 Tw\n70.8661417322834666 600.9451181102361943 Td\n(A C\âmara Municipal de\\(o/a\\) An\ápolis , com contatos institucionais de telefone 61986097388 e e-mail) Tj\n2.268044619422573 Tw\n0. -11.5 Td\n(camara@anapolis.leg.br, sob a presid\ência do\\(a\\) Sr\\(a\\). Maria Luiza Rodrigues, contato 61986097388 e e-mail) Tj\n3.284711286089244 Tw\n0. -11.5 Td\n(marialuiza.senado@gmail.com, realiza a solicita\ç\ão a seguir referente aos produtos e servi\ços do Programa) Tj\n0 Tw\n0. -11.5 Td\n(Interlegis.) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 544.2522047244094665 Td\n(1\\) Designa\ç\ão de Respons\áveis T\écnicos desta Casa:) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n56.6929133858267775 538.5829133858267141 98.8259534940945059 -19.1999999999999957 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n61.6929133858267775 526.7829133858267596 Td\n(Nome completo) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n155.5188668799212905 538.5829133858267141 63.5309701033464478 -19.1999999999999957 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n160.5188668799212621 526.7829133858267596 Td\n(CPF) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n219.0498369832677383 538.5829133858267141 128.4737395423228179 -19.1999999999999957 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n224.0498369832677383 526.7829133858267596 Td\n(E-mail) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n347.5235765255904994 538.5829133858267141 90.9198772145669238 -19.1999999999999957 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n352.5235765255904994 526.7829133858267596 Td\n(Telefone/WhatsApp) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n438.4434537401574516 538.5829133858267141 100.1436328740157506 -19.1999999999999957 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n443.4434537401574516 526.7829133858267596 Td\n(V\ínculo) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n56.6929133858267775 519.3829133858267824 98.8259534940945059 -19.1999999999999957 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n61.6929133858267775 507.582913385826771 Td\n(Maria Luiza Rodrigues) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n155.5188668799212905 519.3829133858267824 63.5309701033464478 -19.1999999999999957 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n160.5188668799212621 507.582913385826771 Td\n(07679886121) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n219.0498369832677383 519.3829133858267824 128.4737395423228179 -19.1999999999999957 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n224.0498369832677383 507.582913385826771 Td\n(marialuiza.senado@gmail.com) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n347.5235765255904994 519.3829133858267824 90.9198772145669238 -19.1999999999999957 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n352.5235765255904994 507.582913385826771 Td\n(61986097388) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n438.4434537401574516 519.3829133858267824 100.1436328740157506 -19.1999999999999957 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n443.4434537401574516 507.582913385826771 Td\n(\\(x\\) Efetivo/Concursado) Tj\nET\n0.78 G\n0. w\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 477.5057480314960685 Td\n(Para a exclus\ão de respons\ável t\écnico, informar nome\\(s\\) completo\\(s\\): ____________________________________) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 460.4978740157480388 Td\n(Justificativa obrigatória da exclus\ão: ____________________________________) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 426.4821259842519794 Td\n(2\\) Solicita\ç\ão de implementa\ç\ão de Produto\\(s\\)) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 406.6396062992125735 Td\n([ ] Dom\ínio .LEG.BR \\(único produto que n\ão exige ACT\\)) Tj\nT* ([ ] Portal Modelo \\(formato www.municipio.uf.leg.br\\)) Tj\nT* ([ ] Sistema de Apoio ao Processo Legislativo - SAPL \\(formato sapl.municipio.uf.leg.br\\)) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 355.6159842519684844 Td\n(3\\) Solicita\ç\ão de desativa\ç\ão de Produto\\(s\\)) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 338.6081102362204547 Td\n([ ] Autorizo desativar o\\(s\\) Produto\\(s\\) _________________, atualmente instalado\\(s\\) no datacenter do Senado Federal.) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 321.600236220472425 Td\n(Justificativa obrigatória: ______________________________________________________) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 287.5844881889763656 Td\n(4\\) Solicita\ç\ão de Servi\ço\\(s\\)) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 270.5766141732283359 Td\n([ ] Hospedagem do dom\ínio LEG.BR no datacenter do Senado Federal) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 253.5687401574803062 Td\n([ ] Delega\ç\ão¹ do dom\ínio LEG.BR para hospedagem em provedor externo) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n85.0393700787401627 236.5608661417322764 Td\n(Dados necess\ários:) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n85.0393700787401627 219.5529921259842467 Td\n(NS1: __________________________________________________) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n85.0393700787401627 202.545118110236217 Td\n(NS2: __________________________________________________) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n85.0393700787401627 185.5372440944881873 Td\n(DS²: __________________________________________________) Tj\nET\n0. G\nBT\n/F9 7 Tf\n8.0499999999999989 TL\n0. g\n56.6929133858267775 93.5435433070865656 Td\n(1. Na delega\ç\ão do dom\ínio, todos os produtos/servi\ços ativos no datacenter do Senado Federal ser\ão automaticamente DESATIVADOS. Por isso, \é preciso preencher) Tj\nT* (tamb\ém o item 3 deste of\ício.) Tj\nET\nBT\n/F9 7 Tf\n8.0499999999999989 TL\n0. g\n56.6929133858267775 73.7010236220471597 Td\n(2. Conforme exig\ência do Registro.br, o Servidor que hospedar\á o dom\ínio dever\á estar habilitado com DNSSEC \\(Domain Name System Security Extensions - Extensões) Tj\nT* (de Seguran\ça do Sistema de Nomes de Dom\ínio\\), para a seguran\ça do protocolo DNS \\(Sistema de Nomes de Dom\ínio\\).) Tj\nET\n56.6929133858267775 48.1892125984250868 m\n538.5826771653544256 48.1892125984250868 l\nS\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0. g\n213.8777952755905858 36.8506299212597241 Td\n(Avenida Jamel Cec\ílio, Qd. 50, Lt. 14, Setor Jundia\í) Tj\n-29.0800000000000303 -9.1999999999999993 Td\n(CEP  75110-330 | Telefones: 61986097388 | https://anapolis.go.leg.br/) Tj\nET\nendstream\nendobj\n5 0 obj\n<</Type /Page\n/Parent 1 0 R\n/Resources 2 0 R\n/MediaBox [0 0 595.2799999999999727 841.8899999999999864]\n/Contents 6 0 R\n>>\nendobj\n6 0 obj\n<<\n/Length 6043\n>>\nstream\n0. w\n0. G\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 685.9844881889763428 Td\n([ ] Reapontamento de DNS do dom\ínio LEG.BR para nova hospedagem externa) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 668.9766141732283131 Td\n(Dados necess\ários:) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n56.6929133858267775 660.4726771653542983 113.3858267716535551 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n62.3622047244094517 648.0033858267715914 Td\n(Nome) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n170.0787401574803255 660.4726771653542983 56.6929133858267775 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n175.748031496063021 648.0033858267715914 Td\n(Tipo) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n226.7716535433071101 660.4726771653542983 311.8110236220472871 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n232.4409448818897772 648.0033858267715914 Td\n(Conteúdo) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n56.6929133858267775 639.9340944881889754 113.3858267716535551 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n62.3622047244094517 627.4648031496062686 Td\n() Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n170.0787401574803255 639.9340944881889754 56.6929133858267775 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n175.748031496063021 627.4648031496062686 Td\n() Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n226.7716535433071101 639.9340944881889754 311.8110236220472871 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n232.4409448818897772 627.4648031496062686 Td\n() Tj\nET\n0.78 G\n0. w\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 585.3797637795275932 Td\n([ ] Reapontamento de DNS do E-MAIL para nova hospedagem externa) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 568.3718897637795635 Td\n(Dados necess\ários:) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n56.6929133858267775 559.867952755905435 113.3858267716535551 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n62.3622047244094517 547.3986614173227281 Td\n(Nome) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n170.0787401574803255 559.867952755905435 56.6929133858267775 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n175.748031496063021 547.3986614173227281 Td\n(Tipo) Tj\nET\n1. g\n0.78 G\n0. w\n1. g\n226.7716535433071101 559.867952755905435 311.8110236220472871 -20.5385826771653548 re\nf\nBT\n/F10 8 Tf\n9.1999999999999993 TL\n0. g\n232.4409448818897772 547.3986614173227281 Td\n(Conteúdo) Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n56.6929133858267775 539.3293700787401121 113.3858267716535551 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n62.3622047244094517 526.8600787401574053 Td\n() Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n170.0787401574803255 539.3293700787401121 56.6929133858267775 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n175.748031496063021 526.8600787401574053 Td\n() Tj\nET\n1. g\n0.78 G\n0.2834645669291339 w\n1. g\n226.7716535433071101 539.3293700787401121 311.8110236220472871 -20.5385826771653548 re\nB\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0.314 g\n232.4409448818897772 526.8600787401574053 Td\n() Tj\nET\n0.78 G\n0. w\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0. g\n70.8661417322834666 501.7829133858267028 Td\n(Acesso \à Interface de ger\ência: correioadm.municipio.uf.leg.br | Conta: usu\ário@municipio.uf.leg.br) Tj\nET\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 462.0978740157480047 Td\n(5\\) Restaura\ç\ão de dados - Backup) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n1.401181102362212 Tw\n70.8661417322834666 445.089999999999975 Td\n([ ] Autorizo a retroa\ç\ão dos dados referentes ao produto ______________________, para que sejam restaurados) Tj\n1.7011811023622097 Tw\n0. -11.5 Td\n(conforme a posi\ç\ão vigente na data de ___/___/______. Consinto expressamente que todo e qualquer conteúdo) Tj\n4.0858873410054484 Tw\n0. -11.5 Td\n(eventualmente inserido após essa data seja descartado, considerando-se inv\álido para fins de registro ou) Tj\n1.8877690288713966 Tw\n0. -11.5 Td\n(continuidade do processamento das informa\ções. Estou ciente de que a restaura\ç\ão \é irrevers\ível e o conteúdo) Tj\n0 Tw\n0. -11.5 Td\n(posterior \à data indicada n\ão poder\á ser recuperado.) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n70.8661417322834666 374.9167716535432646 Td\n(Justificativa obrigatória: ___________________________________________________________________) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n56.6929133858267775 332.3970866141731335 Td\n(Atenciosamente,) Tj\nET\n0. G\n184.2519685039370358 247.357716535432985 m\n411.023622047244146 247.357716535432985 l\nS\nBT\n/F10 10 Tf\n11.5 TL\n0. g\n247.8377952755905937 233.1844881889762746 Td\n(Maria Luiza Rodrigues) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n276.8877952755905767 219.0112598425196211 Td\n(Presidente) Tj\nET\nBT\n/F9 10 Tf\n11.5 TL\n0. g\n275.9877952755905994 204.8380314960628539 Td\n(2025-2026) Tj\nET\nq\n62.3622047244094517 0 0 62.3622047244094517 56.6929133858267775 737.0081102362204319 cm\n/I0 Do\nQ\nBT\n/F10 11 Tf\n12.6499999999999986 TL\n0. g\n127.5590551181102512 776.69314960629913 Td\n(C\ÂMARA MUNICIPAL DE ANÁPOLIS  - GOIÁS) Tj\nET\nBT\n/F10 11 Tf\n12.6499999999999986 TL\n0. g\n127.5590551181102512 762.5199212598424765 Td\n(Poder Legislativo Municipal) Tj\nET\nBT\n/F10 9 Tf\n10.3499999999999996 TL\n0. g\n127.5590551181102512 748.346692913385823 Td\n(CNPJ nº 1616464848944) Tj\nET\n0. G\nBT\n/F9 7 Tf\n8.0499999999999989 TL\n0. g\n56.6929133858267775 82.2049606299211746 Td\n(3. Ser\á desativado o Portal Modelo, enquanto os outros produtos ser\ão mantidos.) Tj\nET\nBT\n/F9 7 Tf\n8.0499999999999989 TL\n0. g\n56.6929133858267775 70.8663779527557836 Td\n(4. Ser\á desativado o servi\ço de e-mail oferecido pelo Interlegis de forma definitiva, ou seja, n\ão poder\á ser recuperado, mas poder\á ser mantido o dom\ínio .leg.br nos) Tj\nT* (endere\ços dos e-mails.) Tj\nET\n56.6929133858267775 48.1892125984250868 m\n538.5826771653544256 48.1892125984250868 l\nS\nBT\n/F9 8 Tf\n9.1999999999999993 TL\n0. g\n213.8777952755905858 36.8506299212597241 Td\n(Avenida Jamel Cec\ílio, Qd. 50, Lt. 14, Setor Jundia\í) Tj\n-29.0800000000000303 -9.1999999999999993 Td\n(CEP  75110-330 | Telefones: 61986097388 | https://anapolis.go.leg.br/) Tj\nET\nendstream\nendobj\n1 0 obj\n<</Type /Pages\n/Kids [3 0 R 5 0 R ]\n/Count 2\n>>\nendobj\n7 0 obj\n<<\n/Type /Font\n/BaseFont /Helvetica\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n8 0 obj\n<<\n/Type /Font\n/BaseFont /Helvetica-Bold\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n9 0 obj\n<<\n/Type /Font\n/BaseFont /Helvetica-Oblique\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n10 0 obj\n<<\n/Type /Font\n/BaseFont /Helvetica-BoldOblique\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n11 0 obj\n<<\n/Type /Font\n/BaseFont /Courier\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n12 0 obj\n<<\n/Type /Font\n/BaseFont /Courier-Bold\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n13 0 obj\n<<\n/Type /Font\n/BaseFont /Courier-Oblique\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n14 0 obj\n<<\n/Type /Font\n/BaseFont /Courier-BoldOblique\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n15 0 obj\n<<\n/Type /Font\n/BaseFont /Times-Roman\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n16 0 obj\n<<\n/Type /Font\n/BaseFont /Times-Bold\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n17 0 obj\n<<\n/Type /Font\n/BaseFont /Times-Italic\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n18 0 obj\n<<\n/Type /Font\n/BaseFont /Times-BoldItalic\n/Subtype /Type1\n/Encoding /WinAnsiEncoding\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n19 0 obj\n<<\n/Type /Font\n/BaseFont /ZapfDingbats\n/Subtype /Type1\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n20 0 obj\n<<\n/Type /Font\n/BaseFont /Symbol\n/Subtype /Type1\n/FirstChar 32\n/LastChar 255\n>>\nendobj\n21 0 obj\n<<\n/Type /XObject\n/Subtype /Image\n/Width 92\n/Height 92\n/ColorSpace [/Indexed /DeviceRGB 177 22 0 R]\n/BitsPerComponent 8\n/DecodeParms <</Predictor 12 /Colors 1 /BitsPerComponent 8 /Columns 92>>\n/Length 5047\n/Filter /FlateDecode\n>>\nstream\nh­™‹[\Zwº\Ç\Â0\Èı~¿‰f\0\r\"\napPÉˆ\\®*1˜‹©)\'±nh7=MrXL·\í\Ùnsv·ewÏ–Ø½¸ÿ\áyµ¹\Ù&›³¿\Ç\çq`†Ï¼óş\Ş\Ë÷…¡¡·[a\ëócgø-?ô–\Ëy>°{z$\Æ<ÿN¶5]\ÉCN\ës‰òú½—ÿğ`v%W\"\æœ+\Ù÷\"\Ç^\çÿ“\è\Ì[O%‚\"ü\ïœ\n\çù4D)÷>ÌŸ\\\ã,XšğspM)\ì%€¯Tr¾ó\ÄJ¶À—\ç\Ê?‘õ––\àŠ\ËKùÀØ»=C™ó\Íys\Äef)[ñ÷•fù««’j…8¿[«Ì…@¥’¯”\ß	^óÎ•jA¿/»\âeˆ\ÊQ«ñ\Õn~½³¶øUkUÂ¿\Äx\Ïı\ïÂ¶ıÁ1_nÅ›İ¸\Ø rµ\0\Ã_t_Y•l:¯6	f\ëªs=·Bœ÷f‰\à;À½Ypu)·”¿vQvı\Æ\ÍJ)\ËWo3n©\ÆsõVùıu§§\á£\Zo­Rz¸/K0¾±\İÚ‡¦I­>¹`$ón9¾3/nÜm\ïfo\ß\În­5ˆ[Aÿ’ê­™N«sÉ¹4´\ä~Ğ©­\Ü4M\Z²H§Œ\ã¡m¹W\ã¸\êjkf¿°\İt^Uµä›—™\ÕP\ĞtZ\ß”\Ä‘«T²\Ù\Õd’	ú“zÙ¸Ö´\ée$;W„rd~GRº\êùi‡¢\ìsn5l#\ëÅ—Yb\Ìûf\Ë+cÁ,x²R\Z\×^\\»ó¡V¦3™ô²pM\è\î°\\#\Å\İ\Z\Şz{kk†³\İ\Ùn\ìN›\r÷#\ë\Şlp¬¢|#\ÜŒ\ç MnMÚ‹F^«Õk¯5\Ä{¿\æ\0\\4¿\'öo\\õ|d’\ßı¨]º\ëR†Šjp,P	¼\ÙrH˜1,\Ètz@:.Óš´\ëa?dÀ¥¸\ÚÏŸm¯\Õ\Âû\ÛrWmbØ¥º†ÀÎ¾9W	¢TúÜ¾Vo’\Éd`ø\Ív V\íıB\Èa\á<\Ñ\â(»\ßz\"»\Ï!\ß1rg\Æ[*o¶\Ü\êjŞ±\à\âD§\Õ~\×vy«!9\ç.•ªW¥¾«\ëZ-Ğ¶\Ù\\r‡Á6]ƒ¬}s´\ÙB2ûa~C/\ÓNhõ:\íş\\§\ÃH\ÔO\à<şª[RW\íûµ\æ[\ë\ë¡Ã¦°E8\ír~‰x³åšµ\ÍÙ¤\î“_j\Çe\ãú	\İxòN¸):6|\às”¯†\"P	\ß1\\ƒL78†\ï\Ş7i–\Ş@¶\îú}V¯ğÉ§ƒºqñf¸P\ä‡şSÈ‘\Ãò\ã8O*ZUK\ëùN`}\Ä\æ\â¸\ÍB\à›\å>ùòOv¨÷* %ø™Q+›\Ôÿ\èÉ‹\É\ä\Íf©Ü”,†lQø`i(\nw/Jf;\á\ÒM›\Ù\å2(\\.¹\Íly¬ùƒ•ğ{g\Í{Ln©\'2½I+3­ÿ\×õ›şv§Z)w\Â\0û^÷u†!dW•\ã1nwš\á6…#¢08›\Ëlk%˜õ¿w\ÆNf\ÇJÁƒÚµ	Io¼Ø¾\'»U\Îv\Ê\áp\'…38A£ \É(Šq©\Â)¼\Z\ÏÜ¸\İt\\\â¸\ÌÂˆüv¶æ«\å\Î*ÁK\à\\\ÃtKf\Ô\'e:6\Äo\é®w:Y/#‹Æ¢	¥2J\Ç0L€¾\Úq˜9r—\Ùq\Ñe3C\Ôl½T9³¾—¨À5\ĞNÈ’2Ù“¯3.¥\ê`u&Š\Ä/Dñ87q!†D”\Ìix<ªø\è\á]…M®‡-Uœ¯ùVü•37”–M\ã\ãFYòó\'€‹E\Ô*õ”‹¢Q«K$H‚ ™Ä¬(†–ñ_Q\"±DŠS\Û\\\ÈÓµ\Z\ã\r§Ö¹\Íd\Òtk³Hñ\Åb>\Î,\î¸\Õ\êÕŠ ±µdd7P\çC”\ã•.™ˆ[¢	‹\ê¼:\ä\ŞYd4\ìõ\ìCøˆ¹\ì™y\êT…Ss\ç÷\Ôj÷\ŞÎ¢Ÿy*À¢<º%­oEI!é­œt\Åb0Am||E­\íÍ¯\ÂCˆ¥¸¦P^:«~yy`–`.k.‚EÕ¹(Ift=G[¢$Š\"CÉŠ¶€$QA\íG(\Ê\ïş–½|\Ê)&=\Ó\éM>\åV\ï¬ú5|‘ˆu\0OŠ\ã4!h—¿…b–¸g!!\ìt¥ğF,F\"¼»lU\n9¶û¿p»ı¢\êY^Y	vD~õÁ\Ã\"\Ï2,)E ¨GIwù4$Ï‚Ri\ÃŒ”nA\\r±-jPsu\ç\áŸ\Zn¿¤\àÍ½\æu«/Pc	úŒcû¦ˆƒ\é¬\á$F’Q’\Ï2pš{G¸¤4\Z%I«?¡:\àb¿\Û/.N¯\Ä+\ÆS¥\æjUJt¶D=,\âREp£q® ¾…²<K\\¹GO\àÖ•blôo\å\ÇWóE”š#\æ\ê\\¾¢|±\äı¥€\\<`Ä«¡û\ÂS[h4v!š©±…Á†.Ae7ÑH,‚\â³lFn¾\rŠõ<óB\È\\^©ùÏi’\Æ\Z?\Ò9\ë†\Üzô\Ä\Ü\çd\ãrI>w!Š¡\Í`‡€½*¦ “\\6$\àKn/\×\Ş\'‚»&­öó\çôG„¡ ZÁ\ÜS«­®hiK€$\Ğ-\r\ï˜ı+1õP`l#R~öe§‰÷«³Ğ‘?ù5#^m³Í˜Ê1%½»‹½Z­J\Ë\ÔHO,‘ÀÙ‹b\Êf€:|\Ï{ÿ\æ«\Ñ\ÂP·®™L2=KŸgm—\ã´ ®Dr]\î+hnT©TfP„–\nb1ÁO\Ù×°Y~\Éğddú5ñ¨$nƒĞ›¾\ĞN}[(\ÇI.Äš”~±\â@ˆ\"’‹\Ôq`\ÏKph\Õr›MqŒ^+\0\ÎÆq“Nf”\É&“:\'	LJ¾ht\"€½N\' ¶\çp\r°5\nÇ°Á,4\Ë\rP\ß_\ËĞ­Èµ	\Û)Àş_R\â\Ğ6\ĞV¥\à(\áI”Ä¬ƒPl‡—XR\ïˆq›\Ëk\Ø`“G¯Á=Êº	Vf×S’5\äg|Á!+cJ\å±ıX\"¶ğü9øH4nQ\ïˆğ\ëróˆ\Â&‡¾\Z\æ\ËW\ÙV\æ\Ò8tı	hq&#ˆ•ºd\ï<T‹ \×%=Je\\p\ê˜\ç±*\0¯kv$x§3£0\Û\Ì…\Ü\ì0O7^mtª\àM\ã\äÄ„Î¨7\ët¦{y\èo4\Zúv¡xy¬/zşdg3Oñ”\Ö\àx#_ûJ-Z¨p@5½Á—w´¬\Éu’`µQ¦3‚Š“\İ,¯\ãš2\Z·fhC0\Ëkl«u£\ÖI\Ôùñ•M.t)@6\ÊeRî¥’®$Ê¥\\\Ã$Ó‚h6iÁöN5Ü¦ ıA½\Ë}=`%¤§Ÿú›\ê“Î‡\nópDn\æDF\Zš\\)ğ¢c˜±¹\\Å»\ï2\Õ\ÆIcr½	‚¥‰C©MD»ø‹ù\ÏÅ°\ã¤Ô¶\èdo¶R\r\Ì4›³A>l6\ßóy+9Í‹…Ë©\nÔ²Lm\íÉ¥K_|ñ‰¬qûIe½S (iõ 9\ßs:¶\n–Á‘Ø…ª\Òd;ğŒ+|_:f\îO\Ü`²µWR\ÔKø¹¹\Ñú\ï~³qÑ´{=‹\ã‰D<Uµû£_@dX\0\Çh\èN\Ñ8\Ô5T\'Üq\Øögl®›kŸ\É5¯\ï5Y¤\ÌBY¹sğÉƒ´F\ã­^\ãŸja[\Íï¢§jUZ\ã\\¸¿MˆÀ·J\á\Í\Î=ù%Nób\Äu\ßÙ½\\:K\\şRp\ß4ş\à7_\Èd&½^‹¯ªq°™•pR=5Ş³@#‚->H;+‰%`\Ê\à\åg] ¡o<\á„.s¤qo¢u\\y­\í_\îõ	ı¤I¯“.ª)œD\â1‰<\åe°‹b‚n=G’–xœ\äÖ¿¹²(i®\Ø\æ\é¡B\áhùúöĞ\î’\îC\Ó8¤Œ…\î‰wö@¸`(’ˆen]\Z\È\Ğ$Iw\Ë\ÒzYğDTğ´\Èùx^œ*\\.›\\‘Ã˜1òzea—õú8\ÈPÈ ‰IÀ\ëo‰÷vD<*:\Â\êHb\ëi\Ç\ë5%qk:\\Q.ü\íx¶vs	\ÌV`QŒ¬	/\ïF£\áø„v\\7‘|,Q/B{¤\êÀMq+‘¬`!R	ı\Zh–\áûjSºgvp\"r–‘‘‰³‡t/uST“n†½¬‡Vù ñ(^¡L$¬1\nB”ô\ÄQL\Å±z\È\Â\ë»r—\Âl—(¶‰Æ™ßXkÁ0L\ä\Ú	¶¬É¢&D\r4\İ]¼F \ß\'bqYPÒ \Íd§J£\Ö\àûr@….‡Í±™%g‰emó’Nfš\Ô\Ë\ÆÁñF\î\á¬hxÈ‘\Ã{\ÚEP`r¹R€ri@\ã|\rk¹\Ğ\í\ç\ßqÁ¸¨pØ†fù6“=k¢c˜k0#B„\ë&ŒZ.\ÉÎ²<hğğòo(ü©ªK\Ã\ê²û\nh˜Ó‹pJxeU´\ï; ó\Ë.½¦\ïœ¡¡\Î\Ù\'.\Ù$l\è\ä¸N;ş©d~O}ıXhsö)\ÅÅÿ\á‹J•ÿ\rÀ?\åŸ(\ä.\×Åˆ\ÂÑ¬øú§¾iEL0k\éô\Æ_ÿV²7/’\â¶cô}wh^#ÁK\\¢\Ù	Áğ\Ï\â¥<gø`Gş\Â.·¹\\\àuó\Ï|u\álG’“n<øİ¦D½\Ê=¨oKğ†Ê£ò4p1>\ã«ƒù”mø®Z\Ô\0M\ÕV®\0\Û#?û½\È\åË¥\Ü\å\Í\ß%ñ\Õ~Ñ£CÜ¡E¾/T«¥\Êsgvó\Õ\êE°vD\î\æ9ƒÆ x]±\î~\á8[\"²k‰<7NÉ‡…nx1\ï\Î\ïÿ\Ğ	³ğp\á\Û\ï64b\é*\à%\"\éC›§‰†9\Ã#3\Ó_?\ç¼@\ì=?$l¹¤üj©œÃ¢%¼ú\Çs\ç\ÎM•T,ü[öp£.’°x)O\î\Ö\àfƒÙ¼^z\Ï¦\ã\ÏoY\ÊcûI¾º÷ğÀ\í^‰©\ÍÎ±kª\Â\Â;\Ç/¾cŠbVõâŸ®¬ò\îšÍ›+•\ìó0‰¥Gÿ3qøO\Û<q9§bµ›Z\é¢Û½\ÇÀ\ÜøU\ÒôÁÔ¹)°ı[\ŞşÇ¹)öNq¶‹|1³§v/J¶ƒşµÀ\ã­\ÓN\ÆûCCi26\Ú\Å\ÈÑ“Öµ\å\å?—’=¿DR\Ü\Ü\Ğ\É\ÆM\×~_©5\ÏM-)U\Ö\ï\Ïıoa÷/\ß\ÛF\Ì],Ş¿·#ş¦\é-,/÷O\r…8\Z£Y\ë=”\î!\ÜS/--?{¶üg?!\ÒHD\Å{\É[; ¬½•õs\çXøÔ¹?„\ËY\ç’\Ë²\ÓÕJ4üN®\Â2\'h_=\Zµ\ÄH5¬{rW.K\ï‡E¼â“¤L\'ûl\\ÊºÙ™:…O\í8 *f˜$ñ$\Ì\ĞÆ³CP±cG\Z.ú#o D2\'wµıFm\í¢L?a4B\r\Ó\édŸ\í;…Ÿû!\ïp\â*†\å\n…\Ë5\İ`b\Ïr\Ï\Î\ÒOd%}\â\ç\Ñc!hzÌ‚R©ôò³\å˜7·1B…4\ê_%?OV;™Zò¨–¾ÿ\ãµÓ®û(V …¶ÇjAš$;s\0Á>€‘?J\0\'ûº\Ö\Ëe0¬¥)V{\ég\ËkKš\İMĞ¼Z}’‡7\ÊE·\Ú\r‹!\Z‹8/‚|\Ä`°|´r\Éj3kAÀ\Í\'lûÕ‹}‹¦z½Q1µ_l­¥—«\Ş\ê=“\îS½6\Éûş»va®\nıõo¡P!şö»)\Ü\0/w@c›\Û=ª_\Ø\×ô3Cñc6\Zza\Å,4Ng»J„œ-´û©\â\á³\å}¨À&ök#\Şq]ù»\Çó÷+\ß^\à3‘\Ûôô\í\Ç\×`\ê\È÷\n…õüa|(sÌ¶Ä‡^Zñ4\İnöQm¥\Óù•/¦Ú¤}ùúmX­oj\0ıM©ü{\èø\ßj}ùu¹Cs\éT¿P\ì¥:i\çP÷x/™¡WV\Ü^M	Z\í¢\ÌXú–Bø \å\Øôo\êhW…ş\êQı-T(„ø\Ë\'Fã¤€.\Ï6ó­\"¸t\ÔIc?Áfıuù>œS’‚4UXÏ¦ŠHß’^P:y8•-„‰;ºò*k,*ô­\Ùf½½‚\ât\ân\Ä\r©j_+6©<JÒ¸ı\èH“\Ú\è\Ğ\ÅB\ÊN¦ú¾üJö²U\Ë\ZôWUŸ¶º[\íÂšOÍ®¥•N:}l·=v\"’\ì\îô-ø\Ña\×ÚµµŠ½N³µ\ßò[zı47}vaE£‡fO·z•*ô)\Ë\ZE.[3–>\Ógepú\'[öZh»Q8X2­C”n3©~¯ZD;\ß ­µZ}ûZ?Um¦\ÊLJ\0Y(’d\\&M3Í”$õi^¹\âv8…\ÙŠ@–¦‘n¡I\ÅÅµY@õ\n\Å#ÿQ¶Õ§\Ö\n\Ù/¦z½C¸\Ìn/\Î\æóù–%óslp\rı\ÏBjn\0…j\Ì!ˆÃ–…ú\'•.´R\Ù~‚¨•=jU\Û\Åv\é¥! `{\Ù\Âzj­G¾ùG‹˜½_\íS)j|x\ÈòAzr\×Ú³ùµŸª‚KŠ½Vïˆ„†ú–&v¤Ÿ‚˜i¥\ß`ö‰\ç3öş\ÕL˜ı\"\Ìn\È!\æ\Ú\Óì²§1’\î\rŞƒRu\Ô)¹‚\âa›Œ¾\rz€_°÷[£\Í\Ù\âl¯%L:[±Ø–\Ó	”yRHı…ü\Ò;Œş+?¹f\È\ÃVa6•j–C\Şõ(•\Ç\Â$v:€US\íb\ÛıW\ÍE\Ó\ç½bZ	÷¸­°I48pd#\Òm’ñ·u\È\Ë+N§-­>;v—•\Òsô.µ\Óç»¡\í_H \Ô~üÜS\ËGiÀNvc\ïö\Ëù‹ü¡XüÔ§*•óô¦±·0ùÿ\0;\æĞ¢\nendstream\nendobj\n22 0 obj\n<<\n/Length 534\n>>\nstream\nÿÿÿ\0ÿ\0€\0\0\0ÿ\0}ÿ\0xÿÿ\×\0\0{ÿÿ\İ\0\0ƒ\0\0vÿ\0…\0ÿ\ß\0ÿ\å\0ÿ\â\0ÿ\Ù\0&R,\0x\0e\r\Ô\ÔÔ¸¸¸\æ\0\ì\Â	%M*$I)#B&\ri(Y.)_0`\0rÿ\á\Ü\Ñ\nq	\0h\0\0mñÿşøû\Æ\0óÀ\0\ì\É\0X\ä\å\éQ\"=$+h4\é\à\Î\Û\0	 3!\Ì\Î\Ò\0\0\ì\ÕÅ¿¹©\ËÀ¢\ä·\0\0V\0Ô¿Š\ËÁ­û\0\0J\0¸›KÈª_C>p ğ\'‚ôÁ\Ê\Û\î\Ã0Ö´\0°\Â\ß\Óm\n”³\çÚ„	L“ù5FŒ\ç\ÆÆ¸\0B,\0^Ÿ³¤Y\0cÙ˜¬\Ôİ¹8\äÊƒ\ÜÒ´\è\ÄU\ìòÿÍ§Ì©.½¤5Ê°%Ú¿o¿­ƒĞ»xÛ–½Ÿ?\à\Âb\æ\È5˜„”‚Uooe®\0¹!\ru\0ş\ìõ¦‘O›¡¬-UOe\\${{Kgd>;`SZ\çÓ™\Ú[OeN#CH‰’\0$\0€/8D33o¶ªGb-\àF	<K\0‡~f¬1\nUd\0œ‘l>\nS\052<,,D\nOK\0K~\0“–\0rw\0jI6»¤kÀŠ\0pš\ĞlX\08G!\0\'&#\08\"S{[[t.;\0\0I\rm„m}Tsˆ\0\Ğ\Ìu³m\01\0hXˆ}n©“„`W¥Ps·Â®²>e‚ZJ¸OC\Å\0\0\Òk{–`\0X®y˜\Î\\]\Ëvv½—˜M>\ÖTv¥\0P\ß\nendstream\nendobj\n2 0 obj\n<<\n/ProcSet [/PDF /Text /ImageB /ImageC /ImageI]\n/Font <<\n/F1 7 0 R\n/F2 8 0 R\n/F3 9 0 R\n/F4 10 0 R\n/F5 11 0 R\n/F6 12 0 R\n/F7 13 0 R\n/F8 14 0 R\n/F9 15 0 R\n/F10 16 0 R\n/F11 17 0 R\n/F12 18 0 R\n/F13 19 0 R\n/F14 20 0 R\n>>\n/XObject <<\n/I0 21 0 R\n>>\n>>\nendobj\n23 0 obj\n<<\n/Producer (jsPDF 2.5.1)\n/CreationDate (D:20261130223503-03\'00\')\n>>\nendobj\n24 0 obj\n<<\n/Type /Catalog\n/Pages 1 0 R\n/OpenAction [3 0 R /FitH null]\n/PageLayout /OneColumn\n>>\nendobj\nxref\n0 25\n0000000000 65535 f \n0000013609 00000 n \n0000021331 00000 n \n0000000015 00000 n \n0000000152 00000 n \n0000007377 00000 n \n0000007514 00000 n \n0000013672 00000 n \n0000013797 00000 n \n0000013927 00000 n \n0000014060 00000 n \n0000014198 00000 n \n0000014322 00000 n \n0000014451 00000 n \n0000014583 00000 n \n0000014719 00000 n \n0000014847 00000 n \n0000014974 00000 n \n0000015103 00000 n \n0000015236 00000 n \n0000015338 00000 n \n0000015434 00000 n \n0000020745 00000 n \n0000021592 00000 n \n0000021678 00000 n \ntrailer\n<<\n/Size 25\n/Root 24 0 R\n/Info 23 0 R\n/ID [ <D871DD6469AE4C56AC00B2D3BE200791> <D871DD6469AE4C56AC00B2D3BE200791> ]\n>>\nstartxref\n21782\n%%EOF',1);
/*!40000 ALTER TABLE `oficio_anexo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `processo_migracao`
--

DROP TABLE IF EXISTS `processo_migracao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `processo_migracao` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Data_Inicio` date NOT NULL,
  `Data_Conclusao` date DEFAULT NULL,
  `Observacoes` text COLLATE utf8mb4_unicode_ci,
  `ID_Camara` int unsigned NOT NULL,
  `ID_Contato` int unsigned NOT NULL,
  `ID_Provedor` int unsigned NOT NULL,
  `ID_Status` int unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Processo_Camara` (`ID_Camara`),
  KEY `IDX_Processo_Camara` (`ID_Camara`),
  KEY `IDX_Processo_Contato` (`ID_Contato`),
  KEY `IDX_Processo_Provedor` (`ID_Provedor`),
  KEY `IDX_Processo_Status` (`ID_Status`),
  CONSTRAINT `FK_Processo_Camara` FOREIGN KEY (`ID_Camara`) REFERENCES `camara` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_Processo_Contato` FOREIGN KEY (`ID_Contato`) REFERENCES `contato_institucional` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_Processo_Provedor` FOREIGN KEY (`ID_Provedor`) REFERENCES `provedor_email` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_Processo_Status` FOREIGN KEY (`ID_Status`) REFERENCES `status_migracao` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_Processo_Datas` CHECK (((`Data_Conclusao` is null) or (`Data_Conclusao` >= `Data_Inicio`)))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `processo_migracao`
--

LOCK TABLES `processo_migracao` WRITE;
/*!40000 ALTER TABLE `processo_migracao` DISABLE KEYS */;
INSERT INTO `processo_migracao` VALUES (1,'2026-08-03','2026-09-10','ConcluÃ­da sem intercorrÃªncias.',1,1,1,4),(2,'2026-09-14',NULL,'Faltam migrar as caixas da assessoria.',2,2,2,3),(3,'2026-11-16',NULL,'Processo recÃ©m-aberto; aguardando validaÃ§Ã£o do domÃ­nio.',3,3,1,1),(4,'2026-11-23',NULL,NULL,4,4,3,1),(5,'2026-07-15','2026-08-20','ConcluÃ­da; DNSSEC jÃ¡ ativo.',5,5,1,4),(6,'2026-10-19',NULL,'60% das caixas migradas.',6,6,2,2),(7,'2026-09-21',NULL,'Faltam ajustes de propagaÃ§Ã£o do domÃ­nio.',7,7,1,3),(8,'2026-11-26',NULL,NULL,8,8,4,1),(9,'2026-06-10','2026-07-01','ConcluÃ­da.',9,9,2,4),(10,'2026-11-02',NULL,'Treinamento dos servidores agendado.',10,10,1,2),(11,'2026-08-31',NULL,'Em fase final de testes.',11,11,3,3),(12,'2026-05-18','2026-06-30','ConcluÃ­da; contas migradas em lote Ãºnico.',12,12,1,4);
/*!40000 ALTER TABLE `processo_migracao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provedor_email`
--

DROP TABLE IF EXISTS `provedor_email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provedor_email` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Nome_Provedor` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Provedor_Nome` (`Nome_Provedor`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provedor_email`
--

LOCK TABLES `provedor_email` WRITE;
/*!40000 ALTER TABLE `provedor_email` DISABLE KEYS */;
INSERT INTO `provedor_email` VALUES (1,'Google Workspace'),(2,'Microsoft 365'),(4,'Outro'),(3,'Zoho Mail');
/*!40000 ALTER TABLE `provedor_email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_dns`
--

DROP TABLE IF EXISTS `registro_dns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_dns` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Tipo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Valor` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_Dominio` int unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `IDX_Registro_Dominio` (`ID_Dominio`),
  CONSTRAINT `FK_Registro_Dominio` FOREIGN KEY (`ID_Dominio`) REFERENCES `dominio` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_Registro_Tipo` CHECK ((`Tipo` in (_utf8mb4'MX',_utf8mb4'TXT',_utf8mb4'CNAME',_utf8mb4'A',_utf8mb4'AAAA',_utf8mb4'NS')))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_dns`
--

LOCK TABLES `registro_dns` WRITE;
/*!40000 ALTER TABLE `registro_dns` DISABLE KEYS */;
INSERT INTO `registro_dns` VALUES (1,'MX','1 aspmx.l.google.com',1),(2,'TXT','v=spf1 include:_spf.google.com ~all',1),(3,'MX','0 uberlandia-mg-leg-br.mail.protection.outlook.com',2),(4,'TXT','v=spf1 include:spf.protection.outlook.com -all',2),(5,'MX','1 aspmx.l.google.com',3),(6,'CNAME','autodiscover.outlook.com',3),(7,'MX','10 mx.zoho.com',4),(8,'TXT','v=spf1 include:zoho.com ~all',4),(9,'MX','1 aspmx.l.google.com',5),(10,'TXT','google-site-verification=abc123def456',5),(11,'MX','0 feiradesantana-ba-leg-br.mail.protection.outlook.com',6),(12,'A','200.252.10.21',7),(13,'MX','1 aspmx.l.google.com',8),(14,'NS','ns1.interlegis.leg.br',9),(15,'MX','0 palmas-to-leg-br.mail.protection.outlook.com',10),(16,'AAAA','2801:80:1a0::21',11),(17,'MX','1 aspmx.l.google.com',12);
/*!40000 ALTER TABLE `registro_dns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_migracao`
--

DROP TABLE IF EXISTS `status_migracao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_migracao` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Descricao` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Status_Descricao` (`Descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_migracao`
--

LOCK TABLES `status_migracao` WRITE;
/*!40000 ALTER TABLE `status_migracao` DISABLE KEYS */;
INSERT INTO `status_migracao` VALUES (3,'AvanÃ§ado'),(4,'ConcluÃ­do'),(2,'Em fase intermediÃ¡ria'),(1,'Iniciado');
/*!40000 ALTER TABLE `status_migracao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnico_interlegis`
--

DROP TABLE IF EXISTS `tecnico_interlegis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnico_interlegis` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Matricula` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Email_Acesso` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UQ_Tecnico_Matricula` (`Matricula`),
  UNIQUE KEY `UQ_Tecnico_Email` (`Email_Acesso`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnico_interlegis`
--

LOCK TABLES `tecnico_interlegis` WRITE;
/*!40000 ALTER TABLE `tecnico_interlegis` DISABLE KEYS */;
INSERT INTO `tecnico_interlegis` VALUES (1,'Rafael Nogueira','INT-0001','rafael.nogueira@senado.leg.br'),(2,'Beatriz Campos','INT-0002','beatriz.campos@senado.leg.br'),(3,'Thiago Ribeiro','INT-0003','thiago.ribeiro@senado.leg.br'),(4,'Larissa Monteiro','INT-0004','larissa.monteiro@senado.leg.br'),(5,'Gustavo Pinheiro','INT-0005','gustavo.pinheiro@senado.leg.br'),(6,'Aline Teixeira','INT-0006','aline.teixeira@senado.leg.br'),(7,'Diego Martins','INT-0007','diego.martins@senado.leg.br'),(8,'Renata Azevedo','INT-0008','renata.azevedo@senado.leg.br'),(9,'Felipe Cardoso','INT-0009','felipe.cardoso@senado.leg.br'),(10,'Vanessa Lopes','INT-0010','vanessa.lopes@senado.leg.br');
/*!40000 ALTER TABLE `tecnico_interlegis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_painel_migracoes`
--

DROP TABLE IF EXISTS `vw_painel_migracoes`;
/*!50001 DROP VIEW IF EXISTS `vw_painel_migracoes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_painel_migracoes` AS SELECT 
 1 AS `ID_Processo`,
 1 AS `Camara`,
 1 AS `Municipio`,
 1 AS `UF`,
 1 AS `Provedor`,
 1 AS `Status_Atual`,
 1 AS `Data_Inicio`,
 1 AS `Data_Conclusao`,
 1 AS `Observacoes`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'sistema_migracao'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_atualizar_status_migracao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_atualizar_status_migracao`(
    IN p_id_processo INT UNSIGNED,
    IN p_id_status INT UNSIGNED,
    IN p_observacao TEXT
)
BEGIN
    DECLARE v_descricao VARCHAR(50);

    SELECT Descricao INTO v_descricao
    FROM Status_Migracao
    WHERE ID = p_id_status;

    IF v_descricao = 'ConcluÃ­do' THEN
        UPDATE Processo_Migracao
        SET ID_Status = p_id_status,
            Data_Inicio = IFNULL(Data_Inicio, CURDATE()),
            Data_Conclusao = GREATEST(IFNULL(Data_Inicio, CURDATE()), CURDATE()),
            Observacoes = p_observacao
        WHERE ID = p_id_processo;
    ELSE
        UPDATE Processo_Migracao
        SET ID_Status = p_id_status,
            Data_Conclusao = NULL,
            Observacoes = p_observacao
        WHERE ID = p_id_processo;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_painel_migracoes`
--

/*!50001 DROP VIEW IF EXISTS `vw_painel_migracoes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_painel_migracoes` AS select `pm`.`ID` AS `ID_Processo`,`c`.`Nome` AS `Camara`,`c`.`Municipio` AS `Municipio`,`c`.`UF` AS `UF`,`pe`.`Nome_Provedor` AS `Provedor`,`sm`.`Descricao` AS `Status_Atual`,`pm`.`Data_Inicio` AS `Data_Inicio`,`pm`.`Data_Conclusao` AS `Data_Conclusao`,`pm`.`Observacoes` AS `Observacoes` from (((`processo_migracao` `pm` join `camara` `c` on((`pm`.`ID_Camara` = `c`.`ID`))) join `provedor_email` `pe` on((`pm`.`ID_Provedor` = `pe`.`ID`))) join `status_migracao` `sm` on((`pm`.`ID_Status` = `sm`.`ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 22:37:02
