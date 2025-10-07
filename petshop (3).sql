-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 07, 2025 lúc 05:22 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `petshop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `blog_posts`
--

CREATE TABLE `blog_posts` (
  `post_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text DEFAULT NULL,
  `author` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_url` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Cây Cảnh'),
(2, 'Phụ Kiện'),
(3, 'Chậu Cây');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `contacts`
--

CREATE TABLE `contacts` (
  `contact_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `contacts`
--

INSERT INTO `contacts` (`contact_id`, `full_name`, `email`, `message`, `created_at`, `status`) VALUES
(2, 'Nguyễn Tiến Dũng', 'dungychiru@gmail.com', 'zxc', '2025-09-26 17:29:57', 'read');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_address` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `customer_email` varchar(100) DEFAULT NULL,
  `vnp_txnref` varchar(255) DEFAULT NULL,
  `vnp_transactionno` varchar(255) DEFAULT NULL,
  `vnp_bankcode` varchar(50) DEFAULT NULL,
  `vnp_paydate` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_date`, `total_amount`, `status`, `customer_name`, `customer_address`, `customer_phone`, `customer_email`, `vnp_txnref`, `vnp_transactionno`, `vnp_bankcode`, `vnp_paydate`) VALUES
(1, 3, '2025-09-11 06:23:32', 1020000.00, 'cancelled', 'Nguyễn Tiến Dũng', 'ngõ 33', '0', '', '68c26ae4cfacc', NULL, NULL, NULL),
(2, 3, '2025-09-11 06:24:15', 1020000.00, 'pending', '', '', '', '', '68c26b0f5dff4', NULL, NULL, NULL),
(3, 3, '2025-09-11 06:25:08', 300000.00, 'pending', '', '', '', '', '68c26b44bc73c', NULL, NULL, NULL),
(4, 4, '2025-09-11 06:43:41', 4259000.00, 'processing', 'Nguyễn Tiến Dũng', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', '', '68c26f9d0e5e6', NULL, NULL, NULL),
(5, 3, '2025-09-13 06:12:43', 3899000.00, 'pending', '', '', '', '', '68c50b5b3db6b', NULL, NULL, NULL),
(6, 3, '2025-09-13 06:12:43', 3899000.00, 'pending', '', '', '', '', '68c50b5b9101d', NULL, NULL, NULL),
(7, 3, '2025-09-13 06:12:53', 3899000.00, 'pending', '', '', '', '', '68c50b650bf7a', NULL, NULL, NULL),
(8, 3, '2025-09-13 06:21:08', 3959000.00, 'delivered', 'Nguyễn Tiến Dũng', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', '', '68c50d545ae69', NULL, NULL, NULL),
(9, 3, '2025-09-13 06:35:20', 3959000.00, 'pending', '', '', '', '', '68c510a8a08c2', NULL, NULL, NULL),
(10, 3, '2025-09-23 06:27:05', 3899000.00, 'pending', '', '', '', '', '68d23db9bdf59', NULL, NULL, NULL),
(11, 3, '2025-09-27 08:17:10', 300000.00, 'pending', '', '', '', '', '68d79d869e780', NULL, NULL, NULL),
(12, 3, '2025-10-01 07:52:16', 900000.00, 'pending', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', '68dcddb02a717', NULL, NULL, NULL),
(13, 3, '2025-10-01 07:54:34', 900000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\r\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', '68dcde3a05bb8', NULL, NULL, NULL),
(14, 3, '2025-10-01 08:08:07', 900000.00, 'pending', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', '68dce167d013b', NULL, NULL, NULL),
(15, 3, '2025-10-01 08:09:48', 900000.00, 'processing', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(16, 3, '2025-10-01 08:12:12', 300000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', '68dce25cc5dd2', NULL, NULL, NULL),
(17, 3, '2025-10-01 08:12:35', 300000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', '17593063552', NULL, NULL, NULL),
(18, 3, '2025-10-01 08:13:53', 300000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', '175930643358', NULL, NULL, NULL),
(19, 3, '2025-10-01 08:15:03', 300000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', '1759306503', NULL, NULL, NULL),
(20, 3, '2025-10-01 08:38:04', 300000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', '1759307884', NULL, NULL, NULL),
(21, 3, '2025-10-01 08:41:57', 60000.00, 'pending', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', '1759308116', NULL, NULL, NULL),
(22, 3, '2025-10-01 08:42:46', 60000.00, 'delivered', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(23, 3, '2025-10-01 08:43:07', 300000.00, 'delivered', 'Duyen', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'quyen305ts@gmail.com', NULL, NULL, NULL, NULL),
(24, 3, '2025-10-01 08:45:44', 3899000.00, 'delivered', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(25, 3, '2025-10-01 08:57:41', 12000.00, 'delivered', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(26, 3, '2025-10-02 02:23:54', 4259000.00, 'pending', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', '1759371834', NULL, NULL, NULL),
(27, 3, '2025-10-02 02:24:37', 4259000.00, 'delivered', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(28, 4, '2025-10-02 02:34:17', 360000.00, 'delivered', 'Quyền ', 'vinsmart sity tay mo nam tu liem han noi\\r\\nso 1 trinh van bo nam tu liem ha noi', '0363602269', 'quyen305ts@gmail.com', NULL, NULL, NULL, NULL),
(29, 4, '2025-10-02 02:45:30', 60000.00, 'delivered', 'anh luon', 'z', '0363602269', '123123321@gmail.com', NULL, NULL, NULL, NULL),
(30, 3, '2025-10-02 06:38:22', 300000.00, 'delivered', 'anh luon', 'rdsrsz', '0363602269', '123123321@gmail.com', NULL, NULL, NULL, NULL),
(31, 3, '2025-10-02 06:41:15', 60000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noiso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', '1759387275', NULL, NULL, NULL),
(32, 3, '2025-10-02 06:42:53', 420000.00, 'processing', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noiso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL),
(33, 3, '2025-10-02 06:42:56', 420000.00, 'pending', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noiso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', '1759387376', NULL, NULL, NULL),
(34, 3, '2025-10-02 08:19:02', 360000.00, 'pending', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'dungychiru@gmail.com', '1759393142', NULL, NULL, NULL),
(35, 3, '2025-10-02 08:20:36', 360000.00, 'delivered', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noiso 1 trinh van bo nam tu liem ha noi', '0363602269', 'dungychiru@gmail.com', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 15, 6, 3, 300000.00),
(2, 22, 8, 1, 60000.00),
(3, 23, 6, 1, 300000.00),
(4, 24, 9, 1, 3899000.00),
(6, 27, 6, 1, 300000.00),
(7, 27, 8, 1, 60000.00),
(8, 27, 9, 1, 3899000.00),
(9, 28, 6, 1, 300000.00),
(10, 28, 8, 1, 60000.00),
(11, 29, 8, 1, 60000.00),
(12, 30, 6, 1, 300000.00),
(13, 32, 8, 7, 60000.00),
(14, 35, 6, 1, 300000.00),
(15, 35, 8, 1, 60000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `product_name`, `description`, `price`, `image_url`, `stock`) VALUES
(6, 1, 'Cây Hoa Đậu Biếc', '231', 300000.00, 'images/68c2686f9a36e_cay-dau-biec-3.jpg', 91),
(8, 2, 'Kéo Cắt Tỉa Cây Cảnh', 'Kéo cắt tỉa cây cảnh giúp bạn cắt tỉa các loại cây cảnh, tỉa tán lá để tạo hình, tỉa chữ cây nghệ thuật, cắt tỉa hàng rào cây, cắt cỏ…giúp bạn tiết kiệm đáng kể thời gian làm vườn. Có chiều dài khoảng 60 cm, nặng 800g, kéo được làm từ thép không gỉ, nhựa, cao su.', 60000.00, 'images/68c2690ad8404_kéo-cat-cay-5.jpg', -12),
(9, 3, 'Chậu composite trồng cây cao cấp Anber SE8889 (Xám mờ)', 'Chậu composite anber được làm từ vật liệu composite frp nên KHÔNG DỄ VỠ – KHÔNG RẠN NỨT – KHÔNG Ố VÀNG – KHÔNG PHAI MÀU – KHÔNG NẶNG như chậu sứ và các loại chậu cây thông thường khác.\r\n\r\nChậu composite anber rất đẹp và sang trọng, nên phù hợp trang trí nội ngoại thất, kiến trúc hiện đại mang phong cách Châu Âu.\r\n\r\n– Mã SP:  SE8889 (Xám mờ)\r\n– Chất liệu: Nhựa composite frp.\r\n– Kích thước: W: Chiều rộng | L: Chiều dài | D: Đường kính | H: Chiều cao\r\n\r\n* Miệng 25.4 x D 50.8 x H 45.7 cm – (3,899,000 VNĐ)\r\n\r\n– Màu sắc: Xám mờ\r\n– Chịu được va đập.\r\n\r\nChậu composite được làm bằng nhựa polyester resin gia cường bằng sợi thủy tinh (fiberglass) với các tính năng nổi trội NHẸ – BỀN – ĐẸP .\r\nChậu composite anber trang trí cảnh quan cao cấp :\r\n\r\n– Biệt thự nhà vườn\r\n\r\n– Căn hộ trung cư cao cấp\r\n\r\n– Khách sạn, nhà hàng, Khu nghỉ dưỡng, Coffee Shop…\r\n\r\n– Nơi công cộng\r\n\r\n– Trang trí nội ngoại thất: Khách sạn, nhà hàng, quán bar, quán cà phê, showroom,…\r\n\r\n– Phòng khách, hồ bơi, phòng ngủ, phòng ăn, lối đi, cổng chính, ban công, hành lang, sân thượng, sân vườn…', 3899000.00, 'images/68c26f405870d_chau_composite_trong_cay_cao_cap_anber_se8889_xam_1.png', -2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('admin','customer') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`, `full_name`, `address`, `phone`, `role`, `created_at`) VALUES
(1, '123', '123', '123@gmail.com', 'Tiến Dũng Nguyễn', 'vinsmart sity tay mo nam tu liem han noiso 1 trinh van bo nam tu liem ha noi', '0363602269', 'customer', '2025-09-06 03:59:50'),
(2, 'customer', '$2y$10$abcdefghijklmnopqrstuvwxzy', 'customer@petshop.com', NULL, NULL, NULL, 'customer', '2025-09-06 03:59:50'),
(3, 'dung', '$2y$10$vqIoR2fya6uURci7TesyV.zEh1ApMxztV6I.j7B/SB76pL699.iHW', 'dungychiru@gmail.com', 'Tiến Dũng Nguyễn', 'số 1 ngõ 33 đường Hùng Vương', '0363602269', 'admin', '2025-09-06 04:00:26'),
(4, 'anh', '$2y$10$2ZN7DYOLnwwY1ZvZmX7Ctu.aNau1dF2TklgioRkhtwBRn8SyF.UdS', 'zxczxc@gmail.com', 'anh luon', 'z', '123123123', 'customer', '2025-09-11 06:38:43'),
(6, 'admin', '$2y$10$By.cjyk0WhWcY4KPJCZ9t.6L6TDVoSVGBBAHHoCY/okZHsg9wv5VO', '123123321@gmail.com', 'anh luon', 'z', '', 'admin', '2025-09-20 07:33:59');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contact_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_orders_users` (`user_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `fk_order_items_orders` (`order_id`),
  ADD KEY `fk_order_items_products` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_products_categories` (`category_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD CONSTRAINT `blog_posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
