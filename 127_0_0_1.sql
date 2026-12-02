-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Ноя 25 2026 г., 19:07
-- Версия сервера: 5.7.39
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `shop_db`
--
CREATE DATABASE IF NOT EXISTS `shop_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `shop_db`;

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Салаты'),
(2, 'Супы'),
(3, 'Напитки'),
(4, 'Десерты'),
(5, 'Завтраки');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT 'новый',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`item_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 11, 2, '350.00'),
(2, 2, 2, 2, '650.00');

-- --------------------------------------------------------

--
-- Структура таблицы `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `image` varchar(255) DEFAULT 'Group.svg',
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `description`, `image`, `category_id`) VALUES
(1, 'Зеленый салат', '450.00', 'Свежие овощи, авокадо, шпинат и фирменная заправка.', 'Green Saladjpg.jpg', 1),
(2, 'Салат с говядиной', '650.00', 'Нежный ростбиф, свежая зелень, черри и соус.', 'Beef Saladjpg.jpg', 1),
(3, 'Ореховый салат', '500.00', 'Хрустящие овощи, грецкий орех, медовая заправка.', 'Nut Saladjpg.jpg', 1),
(4, 'Тыквенный крем-суп', '350.00', 'Бархатистый суп с тыквой и семечками.', 'tikveny-sup.png', 2),
(5, 'Куриный бульон', '300.00', 'Домашний бульон с лапшой и зеленью.', 'kurinu-bulion.png', 2),
(6, 'Грибной суп', '380.00', 'Ароматный суп из белых грибов.', 'grib-sup.jpg', 2),
(7, 'Апельсиновый сок', '250.00', 'Свежевыжатый сок из спелых апельсинов.', 'apelsin.png', 3),
(8, 'Ягодный смузи', '320.00', 'Малина, черника, банан и натуральный йогурт.', 'yagodny.png', 3),
(9, 'Зеленый чай', '150.00', 'Освежающий чай с жасмином.', 'green chai.png', 3),
(10, 'Чизкейк', '400.00', 'Классический нежный чизкейк с ягодами.', 'chuzkeyk.png', 4),
(11, 'Шоколадный брауни', '350.00', 'Теплый шоколадный пирог с мороженым.', 'b rayni.png', 4),
(12, 'Фруктовая нарезка', '300.00', 'Свежие сезонные фрукты.', 'frukti.jpg', 4),
(13, 'Овсяная каша', '250.00', 'С ягодами и медом.', 'kasha.jpg', 5),
(14, 'Омлет с овощами', '300.00', 'Пышный омлет с томатами и шпинатом.', 'omlet.jpg', 5),
(15, 'Сырники', '350.00', 'Со сметаной и домашним вареньем.', 'sirniki.png', 5);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Индексы таблицы `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
