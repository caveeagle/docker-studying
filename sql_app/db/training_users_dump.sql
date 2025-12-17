
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


USE `mainDB`;

CREATE TABLE IF NOT EXISTS `training_users` (
  `ID` smallint(5) unsigned NOT NULL AUTO_INCREMENT,
  `inner_id` char(6) NOT NULL,
  `name` varchar(50) NOT NULL,
  `birth_date` char(12) NOT NULL,
  `residence_city` varchar(50) DEFAULT NULL,
  `birth_city` varchar(50) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  UNIQUE KEY `inner_id` (`inner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `training_users` (`ID`, `inner_id`, `name`, `birth_date`, `residence_city`, `birth_city`, `updated_at`) VALUES
	(1, 'Wu7072', 'Karry Spencer', '1978-08-14', 'Rome', 'Зуевка', '2025-12-16 16:58:48'),
	(2, 'Wu8877', 'Anya Drake', '1970-11-14', 'Delhi', 'Заволжье', '2025-12-16 16:58:48'),
	(3, 'Wu2258', 'Reginia Small', '1970-10-25', 'Prague', 'Кисловодск', '2025-12-16 16:58:48'),
	(4, 'Wu9301', 'Tiny Chavez', '1975-04-28', 'Delhi', 'Юрьевец', '2025-12-16 16:58:48'),
	(5, 'Wu0747', 'Obdulia Mathis', '1957-01-19', 'Amsterdam', 'Новопавловск', '2025-12-16 16:58:48'),
	(6, 'Wu9262', 'Yolande Mcfarland', '1955-05-08', 'Tokyo', 'Киселёвск', '2025-12-16 16:58:48'),
	(7, 'Wu1600', 'Marcell Solomon', '1973-10-28', 'Hong Kong', 'Артём', '2025-12-16 16:58:48'),
	(8, 'Wu8247', 'Cruz Finley', '1965-02-05', 'Barcelona', 'Корсаков', '2025-12-16 16:58:48'),
	(9, 'Wu3315', 'Rufina Parsons', '1981-04-26', 'Stockholm', 'Райчихинск', '2025-12-16 16:58:48'),
	(10, 'Wu0297', 'Ollie Rose', '1995-05-14', 'Copenhagen', 'Нарьян-Мар', '2025-12-16 16:58:48'),
	(11, 'Wu6770', 'Ruben Oliver', '1950-01-12', 'Bangkok', 'Жуковка', '2025-12-16 16:58:48'),
	(12, 'Wu9698', 'Eulah Dawson', '1976-05-30', 'Barcelona', 'Дедовск', '2025-12-16 16:58:48'),
	(13, 'Wu2025', 'Antone Mccarthy', '1966-08-09', 'Beijing', 'Волгоград', '2025-12-16 16:58:48'),
	(14, 'Wu0001', 'Julene Bowen', '1983-01-30', 'Barcelona', 'Фатеж', '2025-12-16 16:58:48'),
	(15, 'Wu2871', 'Bee Rush', '1955-06-17', 'Jakarta', 'Ливны', '2025-12-16 16:58:48'),
	(16, 'Wu3221', 'Jacqualine Norman', '1986-10-08', 'Madrid', 'Комсомольск', '2025-12-16 16:58:48'),
	(17, 'Wu1436', 'Tommie Moran', '1958-01-28', 'London', 'Валдай', '2025-12-16 16:58:48'),
	(18, 'Wu3451', 'Loreta Patton', '1985-02-25', 'Seoul', 'Пролетарск', '2025-12-16 16:58:48'),
	(19, 'Wu4081', 'Porter Dodson', '1994-12-04', 'Delhi', 'Лысково', '2025-12-16 16:58:48'),
	(20, 'Wu3972', 'Joette O\'neil', '1978-06-25', 'Delhi', 'Куровское', '2025-12-16 16:58:48'),
	(21, 'Wu6266', 'Harrison Navarro', '1998-09-22', 'Shanghai', 'Екатеринбург', '2025-12-16 16:58:48'),
	(22, 'Wu0757', 'Will Burgess', '1958-10-20', 'Hong Kong', 'Великий Новгород', '2025-12-16 16:58:48'),
	(23, 'Wu5596', 'Arlena Harmon', '1962-05-14', 'Barcelona', 'Волчанск', '2025-12-16 16:58:48'),
	(24, 'Wu0634', 'Roman Mcmahon', '1955-10-14', 'Mumbai', 'Корсаков', '2025-12-16 16:58:48'),
	(25, 'Wu5993', 'Glennie Ware', '1980-05-27', 'Jakarta', 'Сычевка', '2025-12-16 16:58:48'),
	(26, 'Wu2414', 'Del Hodges', '1973-01-15', 'Stockholm', 'Мосальск', '2025-12-16 16:58:48'),
	(27, 'Wu6259', 'Clinton Fischer', '1974-05-29', 'Warsaw', 'Сальск', '2025-12-16 16:58:48'),
	(28, 'Wu1038', 'Monserrate Hopkins', '1953-03-29', 'Copenhagen', 'Наро-Фоминск', '2025-12-16 16:58:48'),
	(29, 'Wu4100', 'Georgann O\'connor', '1977-03-17', 'Madrid', 'Сусуман', '2025-12-16 16:58:48'),
	(30, 'Wu6841', 'Micah Miller', '1950-09-26', 'Warsaw', 'Михайловск', '2025-12-16 16:58:48'),
	(31, 'Wu7495', 'Moon Dyer', '1958-07-02', 'Mumbai', 'Нижневартовск', '2025-12-16 16:58:48'),
	(32, 'Wu2282', 'Antony Bernard', '1964-12-16', 'Jakarta', 'Ковров', '2025-12-16 16:58:48'),
	(33, 'Wu0914', 'Andreas Reyes', '1968-12-09', 'Rome', 'Бор', '2025-12-16 16:58:48'),
	(34, 'Wu0432', 'Doug Campos', '1968-07-28', 'Copenhagen', 'Опочка', '2025-12-16 16:58:48'),
	(35, 'Wu1467', 'Edgardo Nixon', '1989-11-08', 'Stockholm', 'Октябрьский', '2025-12-16 16:58:48'),
	(36, 'Wu6092', 'Lester Knapp', '1965-04-08', 'Paris', 'Алапаевск', '2025-12-16 16:58:48'),
	(37, 'Wu7839', 'Bruce Walter', '1999-08-20', 'Brussels', 'Волжский', '2025-12-16 16:58:48'),
	(38, 'Wu0349', 'Harley Mcdonald', '1974-12-07', 'Singapore', 'Жердевка', '2025-12-16 16:58:48'),
	(39, 'Wu5967', 'Rocky Durham', '1974-10-06', 'Madrid', 'Курск', '2025-12-16 16:58:48'),
	(40, 'Wu7249', 'Bob Key', '1963-03-08', 'Berlin', 'Кушва', '2025-12-16 16:58:48'),
	(41, 'Wu8626', 'Santana Waters', '1971-10-14', 'Prague', 'Абдулино', '2025-12-16 16:58:48'),
	(42, 'Wu5360', 'Trudi Torres', '1981-06-02', 'Hong Kong', 'Сосновый Бор', '2025-12-16 16:58:48'),
	(43, 'Wu3713', 'Isreal Donovan', '1950-06-17', 'Vienna', 'Красный Кут', '2025-12-16 16:58:48'),
	(44, 'Wu7628', 'Shelba Bishop', '1998-02-03', 'Copenhagen', 'Азов', '2025-12-16 16:58:48'),
	(45, 'Wu6934', 'Damien Norman', '1992-11-20', 'Barcelona', 'Шенкурск', '2025-12-16 16:58:48'),
	(46, 'Wu5803', 'Eloy Meyers', '1984-03-30', 'Delhi', 'Ленск', '2025-12-16 16:58:48'),
	(47, 'Wu3155', 'Jacquelynn Britt', '1984-12-14', 'Hong Kong', 'Невьянск', '2025-12-16 16:58:48'),
	(48, 'Wu0454', 'Tatyana Carpenter', '1962-01-05', 'Warsaw', 'Выборг', '2025-12-16 16:58:48'),
	(49, 'Wu3804', 'Danial Livingston', '1988-07-22', 'Barcelona', 'Калязин', '2025-12-16 16:58:48'),
	(50, 'Wu0544', 'Brady Berry', '1988-12-12', 'Singapore', 'Емва', '2025-12-16 16:58:48'),
	(51, 'Wu3710', 'Sena Hubbard', '1969-04-20', 'Bangkok', 'Семёнов', '2025-12-16 16:58:48'),
	(52, 'Wu9051', 'Lizzette Olson', '1982-03-27', 'London', 'Петухово', '2025-12-16 16:58:48'),
	(53, 'Wu2244', 'Columbus Harrell', '1954-02-10', 'Singapore', 'Добрянка', '2025-12-16 16:58:48'),
	(54, 'Wu3310', 'Lino Beck', '1968-05-14', 'Beijing', 'Алапаевск', '2025-12-16 16:58:48'),
	(55, 'Wu4591', 'Camie Vance', '1981-10-26', 'Brussels', 'Дивногорск', '2025-12-16 16:58:48'),
	(56, 'Wu1042', 'Anibal Cline', '1963-05-02', 'Brussels', 'Мончегорск', '2025-12-16 16:58:48'),
	(57, 'Wu1985', 'Kandra Ratliff', '1976-08-03', 'Amsterdam', 'Нелидово', '2025-12-16 16:58:48'),
	(58, 'Wu2790', 'Vannessa Foster', '1963-05-24', 'Delhi', 'Бодайбо', '2025-12-16 16:58:48'),
	(59, 'Wu9293', 'Aurelio Mcintosh', '1999-10-03', 'Copenhagen', 'Гусь-Хрустальный', '2025-12-16 16:58:48'),
	(60, 'Wu7386', 'Debbi Levy', '1987-01-12', 'Barcelona', 'Калязин', '2025-12-16 16:58:48'),
	(61, 'Wu3779', 'Willis Mcknight', '1960-11-09', 'Milan', 'Урай', '2025-12-16 16:58:48'),
	(62, 'Wu2915', 'Elton Vargas', '1959-11-15', 'Beijing', 'Сураж', '2025-12-16 16:58:48'),
	(63, 'Wu2782', 'Colby Rich', '1999-06-21', 'Berlin', 'Мышкин', '2025-12-16 16:58:48'),
	(64, 'Wu2001', 'Jacinda Kelley', '1992-10-08', 'Hong Kong', 'Южно-Сухокумск', '2025-12-16 16:58:48'),
	(65, 'Wu4762', 'Amos Hansen', '1963-03-27', 'Tokyo', 'Северодвинск', '2025-12-16 16:58:48'),
	(66, 'Wu4931', 'Annabell Rowe', '1985-12-19', 'Rome', 'Беслан', '2025-12-16 16:58:48'),
	(67, 'Wu5609', 'Kris Madden', '1985-03-13', 'Berlin', 'Слюдянка', '2025-12-16 16:58:48'),
	(68, 'Wu7692', 'Jacques Kaufman', '1998-03-24', 'Rome', 'Чайковский', '2025-12-16 16:58:48'),
	(69, 'Wu2584', 'Lincoln Burks', '1962-12-25', 'Prague', 'Суздаль', '2025-12-16 16:58:48'),
	(70, 'Wu4956', 'Stacee Rice', '1998-04-19', 'Jakarta', 'Фурманов', '2025-12-16 16:58:48'),
	(71, 'Wu3259', 'Jarrod Roth', '1982-12-07', 'Mumbai', 'Ахтубинск', '2025-12-16 16:58:48'),
	(72, 'Wu0856', 'Hermine Holman', '1966-03-20', 'Stockholm', 'Минусинск', '2025-12-16 16:58:48'),
	(73, 'Wu1973', 'Loyd Calderon', '1969-11-17', 'Tokyo', 'Вышний Волочёк', '2025-12-16 16:58:48'),
	(74, 'Wu1079', 'Ivey Thomas', '1988-10-15', 'Mumbai', 'Ветлуга', '2025-12-16 16:58:48'),
	(75, 'Wu0568', 'Katherin Meyers', '1960-09-24', 'Budapest', 'Удомля', '2025-12-16 16:58:48'),
	(76, 'Wu0635', 'Morton Osborne', '1994-04-06', 'Barcelona', 'Жиздра', '2025-12-16 16:58:48'),
	(77, 'Wu0741', 'Jacinda Young', '1980-01-01', 'Bangkok', 'Сатка', '2025-12-16 16:58:48'),
	(78, 'Wu2158', 'Marna Macias', '1965-05-12', 'Rome', 'Чита', '2025-12-16 16:58:48'),
	(79, 'Wu9681', 'Clair Mills', '1969-12-29', 'Shanghai', 'Осташков', '2025-12-16 16:58:48'),
	(80, 'Wu7762', 'Tad Murray', '1960-06-03', 'Beijing', 'Апшеронск', '2025-12-16 16:58:48');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
