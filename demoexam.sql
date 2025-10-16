-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: MySQL-5.7
-- Время создания: Май 19 2025 г., 13:58
-- Версия сервера: 5.7.44
-- Версия PHP: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `demoexam`
--

-- --------------------------------------------------------

--
-- Структура таблицы `requests`
--

CREATE TABLE `requests` (
  `id` int(11) NOT NULL,
  `address` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contacts` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `license` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` datetime NOT NULL,
  `service` enum('Лада ГРАНТА седан','Лада ГРАНТА универсал','НИВА-Легенда','НИВА 4x4','УАЗ Патриот','УАЗ Буханка','Москвич') COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment` enum('наличные','банковская карта') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('выполнено','отклонено','одобрено') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'одобрено',
  `admin_message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `requests`
--

INSERT INTO `requests` (`id`, `address`, `contacts`, `license`, `date`, `service`, `payment`, `status`, `admin_message`, `user_id`) VALUES
(1, 'ул.Пушкина', 'почта ivan@gmail.com', '', '2024-09-24 02:26:00', 'Лада ГРАНТА седан', 'наличные', 'одобрено', 'папрапрапрарвр', 2),
(2, 'ул.Ленина', 'телефон 88005553535', '', '2024-09-30 15:30:00', 'НИВА 4x4', 'наличные', 'одобрено', 'одобрено :)', 2),
(3, 'ул.Олегова', '<i>попытка XSS :)</i>', '', '2024-09-30 21:21:00', 'НИВА 4x4', 'наличные', '', 'Улицы Олегова не существует, заявка отклонено!', 4),
(4, 'уилца ленина', 'почта телефон', '06 1234556 02.02.2020', '2025-05-08 13:37:00', 'НИВА 4x4', 'банковская карта', 'выполнено', 'алекс сообщение', 12);

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `login` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `email`, `login`, `password`, `fullname`, `phone`) VALUES
(1, 'moynesam@gmail.com', 'avto2024', 'poehali', 'Admin Adminovich', ''),
(2, 'ivan@gmail.com', 'ivan', '1234', 'Иван Иванович Иванов', '88005553535'),
(4, 'oleg@gmail.com', 'oleg', '1234', 'Олег Олегович Олегов', '88005553535'),
(12, 'alex@mail.ru', 'alex', '12345678', 'алекс алексов', '+7(123)-456-78-89');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `requests`
--
ALTER TABLE `requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `login` (`login`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `requests`
--
ALTER TABLE `requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `requests`
--
ALTER TABLE `requests`
  ADD CONSTRAINT `requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
