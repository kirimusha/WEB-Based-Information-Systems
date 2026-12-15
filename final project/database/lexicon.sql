-- MySQL dump 10.13  Distrib 8.0.44, for macos12.7 (arm64)
--
-- Host: localhost    Database: lexicon
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (3,'Continual Learning'),(2,'Model Adaptation'),(1,'Model Architecture'),(4,'Model Evaluation');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `occurrences`
--

DROP TABLE IF EXISTS `occurrences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `occurrences` (
  `id` int NOT NULL AUTO_INCREMENT,
  `term_id` int NOT NULL,
  `paper_id` int NOT NULL,
  `context` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `page` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `term_id` (`term_id`),
  KEY `paper_id` (`paper_id`),
  CONSTRAINT `occurrences_ibfk_1` FOREIGN KEY (`term_id`) REFERENCES `terms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `occurrences_ibfk_2` FOREIGN KEY (`paper_id`) REFERENCES `papers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `occurrences`
--

LOCK TABLES `occurrences` WRITE;
/*!40000 ALTER TABLE `occurrences` DISABLE KEYS */;
INSERT INTO `occurrences` VALUES (1,1,1,'In the brain, such rapid learning is thought to depend on the hippocampus and its capacity for episodic memory.',1),(2,2,1,'Once updated, this fast-learning memory is then used to condition a slow-learning LLM decoder.',2),(3,3,1,'During inference, the new data is written to memory in one-shot, the updated memory then conditions the LLM decoding to enforce the edited output.',2),(4,4,1,'Consequently, the model learns to compress X in a memory M, which then becomes a distributed associative memory.',3),(5,5,2,'Such adaptation is usually done via fine-tuning, which updates all the parameters of the pre-trained model.',1),(6,6,2,'Compared to GPT-3 175B fine-tuned with Adam, LoRA can reduce the number of trainable parameters by 10,000 times and the GPU memory requirement by 3 times.',1),(7,7,2,'We hypothesize that the change in weights during model adaptation also has a low “intrinsic rank”, leading to our proposed Low-Rank Adaptation (LoRA) approach.',2),(8,8,2,'We hypothesize that the change in weights during model adaptation also has a low “intrinsic rank”, leading to our proposed Low-Rank Adaptation (LoRA) approach.',2),(9,9,3,'In this paper, we develop methods and benchmarks for measuring catastrophic forgetting.',1),(10,10,3,'Catastrophic forgetting in neural networks occurs because of the stability-plasticity dilemma (Abraham and Robins 2005).',2),(11,11,3,'We establish new benchmarks with novel metrics for measuring catastrophic forgetting.',2),(12,12,4,'Especially in the last decade, continual learning has become an extensively studied topic in deep learning.',1),(13,13,4,'Informally, with task-incremental learning a network must incrementally learn a set of distinct tasks.',5),(14,14,4,'It is often a desirable property for continual learning models to be task agnostic.',4),(15,9,4,'Thus, simply preventing catastrophic forgetting is not difficult in this scenario.',5),(16,5,1,'Larimar’s memory allows for dynamic, one-shot updates of knowledge without the need for computationally expensive re-training or fine-tuning.',1),(17,15,5,'Self-attention is an attention mechanism relating different positions of a single sequence in order to compute a representation of the sequence.',2);
/*!40000 ALTER TABLE `occurrences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `papers`
--

DROP TABLE IF EXISTS `papers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `papers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `authors` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` int DEFAULT NULL,
  `doi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `doi` (`doi`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `papers`
--

LOCK TABLES `papers` WRITE;
/*!40000 ALTER TABLE `papers` DISABLE KEYS */;
INSERT INTO `papers` VALUES (1,'Larimar: Large Language Models with Episodic Memory Control','Payel Das, Subhajit Chaudhury, Elliot Nelson, Igor Melnyk, Sarath Swaminathan, Sihui Dai, Aurélie Lozano, Georgios Kollias, Vijil Chenthamarakshan,  Jiří,  Navrátil, Soham Dan, Pin-Yu Chen',2024,'10.48550/arXiv.2403.11901'),(2,'LoRA: Low-Rank Adaptation of Large Language Models','Edward J. Hu, Yelong Shen, Phillip Wallis, Zeyuan Allen-Zhu, Yuanzhi Li, Shean Wang, Lu Wang, Weizhu Chen',2021,'10.48550/arXiv.2106.09685'),(3,'Measuring Catastrophic Forgetting in Neural Networks','Ronald Kemker, Marc McClure, Angelina Abitino, Tyler Hayes, Christopher Kanan',2018,'10.1609/aaai.v32i1.11651'),(4,'Continual Learning and Catastrophic Forgetting','Gido M. van de Ven, Nicholas Soures, Dhireesha Kudithipudi',2025,'10.1016/B978-0-443-15754-7.00073-0'),(5,'Attention Is All You Need','Ashish Vaswani et al.',2017,'10.48550/arXiv.1706.03762');
/*!40000 ALTER TABLE `papers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `terms`
--

DROP TABLE IF EXISTS `terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `terms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `term` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `translation` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `definition` text COLLATE utf8mb4_unicode_ci,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `terms_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `terms`
--

LOCK TABLES `terms` WRITE;
/*!40000 ALTER TABLE `terms` DISABLE KEYS */;
INSERT INTO `terms` VALUES (1,'episodic memory','эпизодическая память','Memory that stores information about individual experiences.',1),(2,'decoder','декодер','A component that converts a representation into output such as text.',1),(3,'inference','инференс','Using a trained model to generate predictions or outputs.',1),(4,'associative memory','ассоциативная память','Memory that retrieves stored information from a related cue.',1),(5,'fine-tuning','дообучение','Further training of a pretrained model for a specific purpose.',2),(6,'trainable parameters','обучаемые параметры','Model parameters that the optimizer can update during training.',2),(7,'intrinsic rank','внутренний ранг','The effective number of independent directions needed to represent a weight update.',2),(8,'low-rank adaptation','низкоранговая адаптация','A method that learns a weight update as a product of two smaller matrices.',2),(9,'catastrophic forgetting','катастрофическое забывание','A sharp loss of previously acquired skills after learning new material.',3),(10,'stability-plasticity dilemma','дилемма стабильности и пластичности','The tension between retaining previous knowledge and learning new information.',3),(11,'benchmarks','эталонные тесты','Standardized tasks used to compare methods.',4),(12,'continual learning','непрерывное обучение','Learning from a changing stream of data while retaining earlier knowledge.',3),(13,'task-incremental learning','инкрементальное обучение по задачам','Sequential learning of distinct tasks with task identity available at test time.',3),(14,'task agnostic','независимый от идентификатора задачи','Able to operate without being told which task an example belongs to.',3),(15,'self-attention','самовнимание','A mechanism that relates different positions of a sequence to compute its representation.',1);
/*!40000 ALTER TABLE `terms` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
