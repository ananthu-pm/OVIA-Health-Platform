/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 5.5.8-log : Database - phc_db
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`phc_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `phc_db`;

/*Table structure for table `asha_complaint` */

DROP TABLE IF EXISTS `asha_complaint`;

CREATE TABLE `asha_complaint` (
  `asha_complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `complaint` varchar(1000) DEFAULT NULL,
  `reply` varchar(1000) DEFAULT NULL,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`asha_complaint_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*Data for the table `asha_complaint` */

/*Table structure for table `ashaworker` */

DROP TABLE IF EXISTS `ashaworker`;

CREATE TABLE `ashaworker` (
  `ashaworker_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `fname` varchar(100) DEFAULT NULL,
  `lname` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  `a_phone` varchar(30) DEFAULT NULL,
  `phc_id` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ashaworker_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

/*Data for the table `ashaworker` */

insert  into `ashaworker`(`ashaworker_id`,`login_id`,`fname`,`lname`,`place`,`a_phone`,`phc_id`,`email`) values 
(1,3,'asha1','j','south paravoor','1111111111',1,'asha1@gmail.com'),
(2,5,'asha2','h','ernak','4486483333',2,'abi@gmail.com');

/*Table structure for table `com_vaccination` */

DROP TABLE IF EXISTS `com_vaccination`;

CREATE TABLE `com_vaccination` (
  `com_vacci_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `vacc_name` varchar(1000) DEFAULT NULL,
  `vacc_details` varchar(1000) DEFAULT NULL,
  `vacc_ava` varchar(1000) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  PRIMARY KEY (`com_vacci_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `com_vaccination` */

insert  into `com_vaccination`(`com_vacci_id`,`vacc_name`,`vacc_details`,`vacc_ava`,`due_date`) values 
(1,'commvacc1','gjhgjk','30','2023-10-23');

/*Table structure for table `complaint` */

DROP TABLE IF EXISTS `complaint`;

CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `complaint` varchar(1000) DEFAULT NULL,
  `reply` varchar(1000) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `comp_user_type` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`complaint_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

/*Data for the table `complaint` */

insert  into `complaint`(`complaint_id`,`login_id`,`complaint`,`reply`,`date`,`comp_user_type`) values 
(1,3,'asha1comm','jjjj','2023-09-29','ashaworker'),
(2,4,'doc1comm','pending','2023-09-29','doctor'),
(3,5,'hkhkj','nnn','2023-09-29','ashaworker'),
(4,6,'doc3comm','pending','2023-09-29','doctor');

/*Table structure for table `emergency_contact` */

DROP TABLE IF EXISTS `emergency_contact`;

CREATE TABLE `emergency_contact` (
  `emp_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `home_address` varchar(1000) DEFAULT NULL,
  `office_address` varchar(1000) DEFAULT NULL,
  `relationship` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`emp_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `emergency_contact` */

insert  into `emergency_contact`(`emp_id`,`user_id`,`phone`,`home_address`,`office_address`,`relationship`) values 
(1,1,'6666666666','bkjshdkh','hdkjsh','hus');

/*Table structure for table `foodedetails` */

DROP TABLE IF EXISTS `foodedetails`;

CREATE TABLE `foodedetails` (
  `fooddetail_id` int(11) NOT NULL AUTO_INCREMENT,
  `food` varchar(100) DEFAULT NULL,
  `details` varchar(100) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `image` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`fooddetail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `foodedetails` */

insert  into `foodedetails`(`fooddetail_id`,`food`,`details`,`user_id`,`image`) values 
(1,'apple','hkjhk',1,'static/images5d9ecbca-7237-4dc6-b4f9-e493541fdb4fapple.jpg');

/*Table structure for table `gallery` */

DROP TABLE IF EXISTS `gallery`;

CREATE TABLE `gallery` (
  `ga_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `images` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`ga_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `gallery` */

insert  into `gallery`(`ga_id`,`images`) values 
(1,'static/images16a2ff38-c779-4ad2-ad00-d256b74bf923img2.jpg');

/*Table structure for table `health` */

DROP TABLE IF EXISTS `health`;

CREATE TABLE `health` (
  `health_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `doc_name` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  `h_phone` varchar(11) DEFAULT NULL,
  `email` varchar(1000) DEFAULT NULL,
  `h_pincode` varchar(11) DEFAULT NULL,
  `phc_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`health_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

/*Data for the table `health` */

insert  into `health`(`health_id`,`login_id`,`doc_name`,`place`,`h_phone`,`email`,`h_pincode`,`phc_id`) values 
(1,4,'doc1','ernakulam','7777777777','doc1@gmail.com','454444',1),
(2,6,'doc3','hh','5757766666','abi@gmail.com','777777',2);

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `user_type` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4;

/*Data for the table `login` */

insert  into `login`(`login_id`,`username`,`password`,`user_type`) values 
(1,'phc1','Phc11111','phc'),
(2,'phc2','Phc222222','phc'),
(3,'asha1','Asha111111','ashaworker'),
(4,'doc1','Doc111111','Doctor'),
(5,'asha2','Asha22222','ashaworker'),
(6,'doc3','Doc33333','Doctor'),
(7,'admin','admin','admin');

/*Table structure for table `medical_details` */

DROP TABLE IF EXISTS `medical_details`;

CREATE TABLE `medical_details` (
  `detail_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `blood_sugar` varchar(100) DEFAULT NULL,
  `pressure` varchar(100) DEFAULT NULL,
  `blood_pressure` varchar(100) DEFAULT NULL,
  `allergies` varchar(100) DEFAULT NULL,
  `typeallergy` varchar(1000) DEFAULT NULL,
  `surgical_history` varchar(1000) DEFAULT NULL,
  `surgical_file` varchar(1000) DEFAULT NULL,
  `mensuration` varchar(100) DEFAULT NULL,
  `Estimated` varchar(100) DEFAULT NULL,
  `pre_pregn` varchar(100) DEFAULT NULL,
  `many_preg` varchar(100) DEFAULT NULL,
  `frequent_preg` varchar(100) DEFAULT NULL,
  `Medication` varchar(100) DEFAULT NULL,
  `medice` varchar(100) DEFAULT NULL,
  `complications` varchar(100) DEFAULT NULL,
  `details` varchar(1000) DEFAULT NULL,
  `file_upload` varchar(1000) DEFAULT NULL,
  `age_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`detail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

/*Data for the table `medical_details` */

insert  into `medical_details`(`detail_id`,`user_id`,`blood_sugar`,`pressure`,`blood_pressure`,`allergies`,`typeallergy`,`surgical_history`,`surgical_file`,`mensuration`,`Estimated`,`pre_pregn`,`many_preg`,`frequent_preg`,`Medication`,`medice`,`complications`,`details`,`file_upload`,`age_status`) values 
(1,1,'yes','yes','jkdkj','yes','ekjjhl','yes','static/images347e65c0-4b13-4318-9627-a283560ddc73','2023-11-01','2023-10-13','no','','dkjh','yes','ednkl','yes','khedh','static/imagesbb5dd0ff-ba22-41c9-bd83-e923f152eaa0report1.jpg','risk');

/*Table structure for table `phc` */

DROP TABLE IF EXISTS `phc`;

CREATE TABLE `phc` (
  `phc_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` int(11) DEFAULT NULL,
  `pincode` int(11) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`phc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

/*Data for the table `phc` */

insert  into `phc`(`phc_id`,`login_id`,`name`,`place`,`email`,`phone`,`pincode`,`username`,`password`) values 
(1,1,'phc1','ernakulam','phc1@gmail.com',2147483647,666666,'phc1','Phc11111'),
(2,2,'phc2','south paravoor','phc2@gmail.com',2147483647,333333,'phc2','Phc222222');

/*Table structure for table `pregnant_ladies` */

DROP TABLE IF EXISTS `pregnant_ladies`;

CREATE TABLE `pregnant_ladies` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `fname` varchar(100) DEFAULT NULL,
  `lname` varchar(100) DEFAULT NULL,
  `health_id` int(11) DEFAULT NULL,
  `place` varchar(100) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `spouse` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `marital_status` varchar(100) DEFAULT NULL,
  `height` varchar(100) DEFAULT NULL,
  `weight` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

/*Data for the table `pregnant_ladies` */

insert  into `pregnant_ladies`(`user_id`,`login_id`,`fname`,`lname`,`health_id`,`place`,`phone`,`email`,`spouse`,`age`,`marital_status`,`height`,`weight`,`status`) values 
(1,3,'ammu','m',1,'ernakulam','2233444444','ammu@gmail.com','hus',30,'Married',NULL,NULL,'forword');

/*Table structure for table `remark` */

DROP TABLE IF EXISTS `remark`;

CREATE TABLE `remark` (
  `remark_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `remark` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`remark_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

/*Data for the table `remark` */

insert  into `remark`(`remark_id`,`user_id`,`remark`) values 
(4,1,'www');

/*Table structure for table `request` */

DROP TABLE IF EXISTS `request`;

CREATE TABLE `request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `vaccination_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `request` */

insert  into `request`(`request_id`,`vaccination_id`,`user_id`,`date`,`status`) values 
(1,1,1,'2023-10-06','Added');

/*Table structure for table `risk_assessment` */

DROP TABLE IF EXISTS `risk_assessment`;

CREATE TABLE `risk_assessment` (
  `risk_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `diabetic` varchar(100) DEFAULT NULL,
  `gestational` varchar(100) DEFAULT NULL,
  `hypertension` varchar(100) DEFAULT NULL,
  `asthma` varchar(100) DEFAULT NULL,
  `Heart_diseases` varchar(100) DEFAULT NULL,
  `Infection` varchar(100) DEFAULT NULL,
  `Genetic_factors` varchar(100) DEFAULT NULL,
  `Specify` varchar(1000) DEFAULT NULL,
  `mental_health` varchar(100) DEFAULT NULL,
  `cigarettes` varchar(100) DEFAULT NULL,
  `drug` varchar(100) DEFAULT NULL,
  `contraceptives` varchar(100) DEFAULT NULL,
  `unsual_sym` varchar(100) DEFAULT NULL,
  `vaginal` varchar(100) DEFAULT NULL,
  `domestic` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`risk_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `risk_assessment` */

insert  into `risk_assessment`(`risk_id`,`user_id`,`diabetic`,`gestational`,`hypertension`,`asthma`,`Heart_diseases`,`Infection`,`Genetic_factors`,`Specify`,`mental_health`,`cigarettes`,`drug`,`contraceptives`,`unsual_sym`,`vaginal`,`domestic`) values 
(1,1,'no','no','Yes','Yes','YES','sexually','yes','sdsds','depression','YES','Alcohol','YES','YES','YES','YES');

/*Table structure for table `vaccination` */

DROP TABLE IF EXISTS `vaccination`;

CREATE TABLE `vaccination` (
  `vaccination_id` int(11) NOT NULL AUTO_INCREMENT,
  `phc_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `vaccination` varchar(100) DEFAULT NULL,
  `details` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`vaccination_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

/*Data for the table `vaccination` */

insert  into `vaccination`(`vaccination_id`,`phc_id`,`user_id`,`vaccination`,`details`,`date`) values 
(1,1,1,'vacc3','jhkkj','2023-10-06');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
