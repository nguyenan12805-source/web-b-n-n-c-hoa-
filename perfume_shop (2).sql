-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th12 29, 2026 lúc 08:55 AM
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
-- Cơ sở dữ liệu: `perfume_shop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `recipient_name` varchar(120) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `province` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `ward` varchar(100) DEFAULT NULL,
  `address_line` varchar(255) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `recipient_name`, `phone`, `province`, `district`, `ward`, `address_line`, `is_default`, `created_at`) VALUES
(1, 3, 'Nguyen Minh Anh', '0900000003', 'Ha Noi', 'Cau Giay', 'Dich Vong', 'So 10 ngo 20 Cau Giay', 1, '2026-10-27 18:53:21'),
(2, 4, 'Tran Quoc Bao', '0900000004', 'Ha Noi', 'Dong Da', 'Lang Ha', 'So 25 pho Lang Ha', 1, '2026-10-27 18:53:21'),
(3, 5, 'Le Gia Han', '0900000005', 'Ho Chi Minh', 'Quan 1', 'Ben Nghe', 'So 15 Nguyen Hue', 1, '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `logo_url` varchar(500) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `logo_url`, `country`, `status`, `created_at`) VALUES
(1, 'Chanel', 'chanel', 'Thuong hieu nuoc hoa cao cap', '/images/brands/chanel.svg', 'France', 1, '2026-10-27 18:53:21'),
(2, 'Dior', 'dior', 'Thuong hieu thoi trang va nuoc hoa', '/images/brands/dior.svg', 'France', 1, '2026-10-27 18:53:21'),
(3, 'Versace', 'versace', 'Thuong hieu nuoc hoa phong cach', '/images/brands/versace.svg', 'Italy', 1, '2026-10-27 18:53:21'),
(4, 'Gucci', 'gucci', 'Thuong hieu thoi trang va nuoc hoa', '/images/brands/gucci.svg', 'Italy', 1, '2026-10-27 18:53:21'),
(5, 'Yves Saint Laurent', 'ysl', 'Thuong hieu nuoc hoa cao cap', '/images/brands/ysl.svg', 'France', 1, '2026-10-27 18:53:21'),
(6, 'Tom Ford', 'tom-ford', 'Thương hiệu nước hoa cao cấp của Mỹ nổi bật với phong cách quyến rũ, táo bạo và sang trọng.', '/images/brands/tom-ford.svg', 'USA', 1, '2026-12-21 07:58:14'),
(7, 'Jo Malone London', 'jo-malone-london', 'Nhà chế tác nước hoa Anh Quốc nổi tiếng với mùi hương tinh tế, tự nhiên và dễ phối tầng.', '/images/brands/jo-malone.svg', 'United Kingdom', 1, '2026-12-21 07:58:14'),
(8, 'Giorgio Armani', 'giorgio-armani', 'Biểu tượng thời trang và nước hoa Ý mang vẻ đẹp thanh lịch, hiện đại và tinh tế.', '/images/brands/giorgio-armani.svg', 'Italy', 1, '2026-12-21 07:58:14'),
(9, 'Lancôme', 'lancome', 'Thương hiệu nước hoa và mỹ phẩm trứ danh của Pháp tôn vinh nét nữ tính kiêu sa.', '/images/brands/lancome.svg', 'France', 1, '2026-12-21 07:58:14');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 3, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(2, 4, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(3, 5, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(4, 6, '2026-10-27 19:24:10', '2026-10-27 19:24:10'),
(5, 7, '2026-11-04 15:07:28', '2026-11-04 15:07:28');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `added_at`) VALUES
(1, 1, 1, 1, '2026-10-27 18:53:21'),
(2, 1, 2, 1, '2026-10-27 18:53:21'),
(3, 2, 3, 2, '2026-10-27 18:53:21'),
(4, 3, 6, 1, '2026-10-27 18:53:21'),
(9, 2, 1, 1, '2026-11-22 14:52:35');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `status`, `created_at`) VALUES
(1, 'Nước hoa nam', 'nuoc-hoa-nam', 'Hương thơm lịch lãm, mạnh mẽ và nam tính', 1, '2026-10-27 18:53:21'),
(2, 'Nước hoa nữ', 'nuoc-hoa-nu', 'Mùi hương quyến rũ, thanh lịch và dịu dàng', 1, '2026-10-27 18:53:21'),
(3, 'Nước hoa unisex', 'nuoc-hoa-unisex', 'Cân bằng tinh tế, phù hợp cho mọi giới tính', 1, '2026-10-27 18:53:21'),
(4, 'Nước hoa mini', 'nuoc-hoa-mini', 'Dung tích nhỏ gọn, tiện lợi mang theo và dùng thử', 1, '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chatbot_order_requests`
--

CREATE TABLE `chatbot_order_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `customer_address` varchar(600) NOT NULL,
  `customer_name` varchar(120) NOT NULL,
  `customer_note` varchar(1000) DEFAULT NULL,
  `customer_phone` varchar(25) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('PENDING','CONTACTED','ACCEPTED','REJECTED') NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chatbot_order_requests`
--

INSERT INTO `chatbot_order_requests` (`id`, `created_at`, `customer_address`, `customer_name`, `customer_note`, `customer_phone`, `quantity`, `status`, `unit_price`, `product_id`, `user_id`) VALUES
(1, '2026-11-26 20:13:24.000000', 'ha noi', 'nguyễn Văn An', '', '0389257126', 1, 'PENDING', 3290000.00, 1, NULL),
(3, '2026-12-23 14:06:42.000000', 'hà nội', 'nguyễn Văn An 1', '', '0389257126', 1, 'PENDING', 3290000.00, 1, 6);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chat_session_id` bigint(20) UNSIGNED NOT NULL,
  `sender` enum('USER','ASSISTANT','SYSTEM') NOT NULL,
  `message_text` text NOT NULL,
  `related_product_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`related_product_ids`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `chat_session_id`, `sender`, `message_text`, `related_product_ids`, `created_at`) VALUES
(1, 1, 'USER', 'Toi can nuoc hoa nu de di lam, gia khoang 3 den 4 trieu.', NULL, '2026-10-27 18:53:21'),
(2, 1, 'ASSISTANT', 'Ban co the tham khao Chanel Coco Mademoiselle hoac Gucci Bloom.', '[1, 4]', '2026-10-27 18:53:21'),
(3, 2, 'USER', 'Goi y nuoc hoa nam tuoi mat.', NULL, '2026-10-27 18:53:21'),
(4, 2, 'ASSISTANT', 'Dior Sauvage EDT va YSL Y EDP la hai lua chon dang tham khao.', '[2, 9]', '2026-10-27 18:53:21'),
(5, 3, 'USER', 'Nuoc hoa unisex co mui go nao?', NULL, '2026-10-27 18:53:21'),
(6, 3, 'ASSISTANT', 'Ban co the xem cac san pham unisex thuoc nhom huong go.', '[8, 13]', '2026-10-27 18:53:21'),
(7, 4, 'USER', 'xin chào', NULL, '2026-11-04 15:03:43'),
(8, 4, 'ASSISTANT', 'Xin chào! Tôi là trợ lý tư vấn nước hoa của Perfume House. Tôi có thể giúp bạn:\n• Chọn nước hoa theo độ tuổi, giới tính\n• Tư vấn theo ngân sách\n• Gợi ý theo nhóm hương (hoa, gỗ, tươi mát, phương đông)\n• Tư vấn quà tặng\nBạn muốn tìm hiểu về loại nước hoa nào?\n\n*[Lưu ý: Chatbot AI đầy đủ chưa được kích hoạt. Vui lòng cấu hình OPENAI_API_KEY để trải nghiệm tư vấn thông minh hơn.]*', NULL, '2026-11-04 15:03:43'),
(9, 4, 'USER', 'chọn nước hoa theo độ tuổi', NULL, '2026-11-04 15:04:02'),
(10, 4, 'ASSISTANT', 'Tôi có thể tư vấn nước hoa theo độ tuổi! Bạn đang muốn chọn cho lứa tuổi nào?\n\n• **Trẻ (18-25 tuổi):** Thường phù hợp với nhóm hương tươi mát, hoa nhẹ nhàng\n• **Trưởng thành (26-40 tuổi):** Hương gỗ, phương đông tinh tế\n• **Chín chắn (40+):** Hương trầm ấm, sang trọng, lâu tàn\n\n\n*[Lưu ý: Chatbot AI đầy đủ chưa được kích hoạt. Vui lòng cấu hình OPENAI_API_KEY để trải nghiệm tư vấn thông minh hơn.]*', NULL, '2026-11-04 15:04:02'),
(11, 5, 'USER', 'hương hoa nhài', NULL, '2026-11-20 06:57:30'),
(12, 5, 'ASSISTANT', 'Cảm ơn bạn đã liên hệ! Tôi xin gợi ý một số sản phẩm phổ biến:\n\n🌸 **Chanel Coco Mademoiselle 50ml** (Chanel)\n   💰 Giá: 3,290,000 VND\n   🌿 Nhóm hương: Floral Woody\n   [Xem chi tiết](/products/chanel-coco-mademoiselle-50ml)\n\n🌸 **Gucci Bloom 50ml** (Gucci)\n   💰 Giá: 2,690,000 VND\n   🌿 Nhóm hương: Floral\n   [Xem chi tiết](/products/gucci-bloom-50ml)\n\n🌸 **YSL Libre 50ml** (Yves Saint Laurent)\n   💰 Giá: 3,300,000 VND\n   🌿 Nhóm hương: Floral Aromatic\n   [Xem chi tiết](/products/ysl-libre-50ml)\n\n\nBạn cần thêm thông tin gì không? Tôi có thể tư vấn theo độ tuổi, ngân sách hoặc dịp sử dụng.\n\n*[Lưu ý: Chatbot AI đầy đủ chưa được kích hoạt. Vui lòng cấu hình OPENAI_API_KEY để trải nghiệm tư vấn thông minh hơn.]*', NULL, '2026-11-20 06:57:30'),
(13, 6, 'USER', 'hương hoa quả', NULL, '2026-11-25 06:34:00'),
(14, 6, 'ASSISTANT', 'Cảm ơn bạn đã liên hệ! Tôi xin gợi ý một số sản phẩm phổ biến:\n\n🌸 **Chanel Coco Mademoiselle 50ml** (Chanel)\n   💰 Giá: 3,290,000 VND\n   🌿 Nhóm hương: Floral Woody\n   [Xem chi tiết](/products/chanel-coco-mademoiselle-50ml)\n\n🌸 **Gucci Bloom 50ml** (Gucci)\n   💰 Giá: 2,690,000 VND\n   🌿 Nhóm hương: Floral\n   [Xem chi tiết](/products/gucci-bloom-50ml)\n\n🌸 **YSL Libre 50ml** (Yves Saint Laurent)\n   💰 Giá: 3,300,000 VND\n   🌿 Nhóm hương: Floral Aromatic\n   [Xem chi tiết](/products/ysl-libre-50ml)\n\n\nBạn cần thêm thông tin gì không? Tôi có thể tư vấn theo độ tuổi, ngân sách hoặc dịp sử dụng.\n\n*[Lưu ý: Chatbot AI đầy đủ chưa được kích hoạt. Vui lòng cấu hình OPENAI_API_KEY để trải nghiệm tư vấn thông minh hơn.]*', NULL, '2026-11-25 06:34:00'),
(15, 7, 'USER', 'tôi muốn mua nước hoa', NULL, '2026-11-25 06:46:58'),
(16, 7, 'ASSISTANT', 'Cảm ơn bạn đã liên hệ! Tôi xin gợi ý một số sản phẩm phổ biến:\n\n🌸 **Chanel Coco Mademoiselle 50ml** (Chanel)\n   💰 Giá: 3,290,000 VND\n   🌿 Nhóm hương: Floral Woody\n   [Xem chi tiết](/products/chanel-coco-mademoiselle-50ml)\n\n🌸 **Gucci Bloom 50ml** (Gucci)\n   💰 Giá: 2,690,000 VND\n   🌿 Nhóm hương: Floral\n   [Xem chi tiết](/products/gucci-bloom-50ml)\n\n🌸 **YSL Libre 50ml** (Yves Saint Laurent)\n   💰 Giá: 3,300,000 VND\n   🌿 Nhóm hương: Floral Aromatic\n   [Xem chi tiết](/products/ysl-libre-50ml)\n\n\nBạn cần thêm thông tin gì không? Tôi có thể tư vấn theo độ tuổi, ngân sách hoặc dịp sử dụng.\n\n*[Lưu ý: Chatbot AI đầy đủ chưa được kích hoạt. Vui lòng cấu hình OPENAI_API_KEY để trải nghiệm tư vấn thông minh hơn.]*', NULL, '2026-11-25 06:46:58'),
(17, 8, 'USER', 'xin chào', NULL, '2026-11-26 13:05:28'),
(18, 8, 'ASSISTANT', 'Mình tìm thấy một số sản phẩm trong cửa hàng để bạn tham khảo:\n\n• Chanel Coco Mademoiselle 50ml – 3.290.000 VND. Còn hàng. /products/chanel-coco-mademoiselle-50ml\n• Dior Sauvage Eau de Toilette 100ml – 2.990.000 VND. Còn hàng. /products/dior-sauvage-edt-100ml\n• Versace Dylan Blue 100ml – 2.450.000 VND. Còn hàng. /products/versace-dylan-blue-100ml\n• Chanel Bleu de Chanel EDP 100ml – 3.990.000 VND. Còn hàng. /products/chanel-bleu-de-chanel-edp-100ml\n\nBạn muốn mình lọc theo ngân sách, giới tính hay nhóm hương nào?\n\n[Chế độ dự phòng: chưa cấu hình GROQ_API_KEY]', NULL, '2026-11-26 13:05:28'),
(19, 9, 'USER', 'xin chào', NULL, '2026-11-26 13:08:25'),
(20, 9, 'ASSISTANT', 'Hiện trợ lý AI đang tạm thời bận. Mình vẫn tìm thấy một số sản phẩm trong cửa hàng để bạn tham khảo:\n\n• Chanel Coco Mademoiselle 50ml – 3.290.000 VND. Còn hàng. /products/chanel-coco-mademoiselle-50ml\n• Dior Sauvage Eau de Toilette 100ml – 2.990.000 VND. Còn hàng. /products/dior-sauvage-edt-100ml\n• Versace Dylan Blue 100ml – 2.450.000 VND. Còn hàng. /products/versace-dylan-blue-100ml\n• Chanel Bleu de Chanel EDP 100ml – 3.990.000 VND. Còn hàng. /products/chanel-bleu-de-chanel-edp-100ml\n\nBạn có thể tiếp tục xem sản phẩm hoặc gửi yêu cầu để nhân viên hỗ trợ.', NULL, '2026-11-26 13:08:26'),
(21, 9, 'USER', 'tôi muốn tìm nước hoa nam', NULL, '2026-11-26 13:08:57'),
(22, 9, 'ASSISTANT', 'Hiện trợ lý AI đang tạm thời bận. Mình vẫn tìm thấy một số sản phẩm trong cửa hàng để bạn tham khảo:\n\n• Chanel Coco Mademoiselle 50ml – 3.290.000 VND. Còn hàng. /products/chanel-coco-mademoiselle-50ml\n• Dior Sauvage Eau de Toilette 100ml – 2.990.000 VND. Còn hàng. /products/dior-sauvage-edt-100ml\n• Versace Dylan Blue 100ml – 2.450.000 VND. Còn hàng. /products/versace-dylan-blue-100ml\n• Chanel Bleu de Chanel EDP 100ml – 3.990.000 VND. Còn hàng. /products/chanel-bleu-de-chanel-edp-100ml\n\nBạn có thể tiếp tục xem sản phẩm hoặc gửi yêu cầu để nhân viên hỗ trợ.', NULL, '2026-11-26 13:08:57'),
(23, 10, 'USER', 'xin chào', NULL, '2026-11-26 13:11:42'),
(24, 10, 'ASSISTANT', 'Chào bạn! 👋  \nBạn đang tìm kiếm nước hoa cho mục đích nào? Bạn có ngân sách, giới tính, thương hiệu, dịp sử dụng, dung tích hay nhóm hương nào ưu tiên không? Hãy cho mình biết thêm chi tiết để mình có thể tư vấn phù hợp nhất cho bạn.', NULL, '2026-11-26 13:11:43'),
(25, 10, 'USER', 'tôi muốn tìm nước hoa nam có mùi hương nhẹ nhàng lưu lâu', NULL, '2026-11-26 13:12:14'),
(26, 10, 'ASSISTANT', '🎉 **Dưới đây là 2 lựa chọn nước hoa nam nhẹ nhàng, lưu lâu mà mình nghĩ bạn sẽ thích:**\n\n| ID | Tên sản phẩm | Thương hiệu | Dung tích | Nhóm hương | Nốt hương | Lưu hương | Giá hiện tại | Tồn kho |\n|----|--------------|-------------|-----------|------------|-----------|-----------|--------------|---------|\n| 6 | Chanel Bleu de Chanel EDP 100ml | Chanel | 100 ml | Woody Aromatic | Chanh, bạc hà / Gừng, nhạt hương / Gỗ đàn hương, gỗ tuyết tùng | 9.0 giờ | **3 990 000 VND** | 14 |\n| 8 | Dior Sauvage Elixir 60ml | Dior | 60 ml | Spicy Woody | Quế, bội / Oải hương / Hổ phách, gỗ cam thạch | **12.0 giờ** | **4 290 000 VND** | 7 |\n\n**Tại sao chọn những sản phẩm này?**\n\n- **Chanel Bleu de Chanel** – Hương “woody aromatic” nhẹ nhàng, gỗ đàn hương và bạc hà tạo cảm giác tinh tế, đồng thời có thời gian lưu hương 9 giờ, phù hợp cho cả công việc và những buổi tối nhẹ nhàng.\n- **Dior Sauvage Elixir** – Dù hương “spicy woody” hơi ấm, nhưng vẫn giữ được sự nhẹ nhàng với gỗ cam thạch và quế. Thời gian lưu hương 12 giờ là rất ấn tượng, giúp bạn luôn thơm tho trong cả ngày dài.\n\nBạn muốn biết thêm chi tiết về một trong hai sản phẩm này, hay muốn xem thêm các lựa chọn khác? 🚀', NULL, '2026-11-26 13:12:15'),
(27, 5, 'USER', 'xin chào', NULL, '2026-11-26 13:43:25'),
(28, 5, 'ASSISTANT', 'Chào bạn! 👋  \nBạn đang tìm kiếm nước hoa cho dịp nào hay có ngân sách, thương hiệu, nhóm hương cụ thể không? Hãy cho mình biết thêm chi tiết để mình có thể gợi ý phù hợp nhất nhé!', NULL, '2026-11-26 13:43:27'),
(31, 12, 'USER', 'xin chào', NULL, '2026-12-22 16:14:40'),
(32, 12, 'ASSISTANT', 'Hiện trợ lý AI đang tạm thời bận. Mình vẫn tìm thấy một số sản phẩm trong cửa hàng để bạn tham khảo:\n\n• Tom Ford Oud Wood 50ml – 6.190.000 VND. Còn hàng. /products/tom-ford-oud-wood-50ml\n• Tom Ford Black Orchid 100ml – 4.490.000 VND. Còn hàng. /products/tom-ford-black-orchid-100ml\n• Tom Ford Lost Cherry 50ml – 6.890.000 VND. Còn hàng. /products/tom-ford-lost-cherry-50ml\n• Jo Malone English Pear & Freesia 100ml – 3.590.000 VND. Còn hàng. /products/jo-malone-english-pear-freesia-100ml\n\nBạn có thể tiếp tục xem sản phẩm hoặc gửi yêu cầu để nhân viên hỗ trợ.', NULL, '2026-12-22 16:14:42'),
(33, 5, 'USER', 'tôi muốn tìm hiểu về nước hoa chanel', NULL, '2026-12-22 16:15:24'),
(34, 5, 'ASSISTANT', 'Hiện trợ lý AI đang tạm thời bận. Mình vẫn tìm thấy một số sản phẩm trong cửa hàng để bạn tham khảo:\n\n• Tom Ford Oud Wood 50ml – 6.190.000 VND. Còn hàng. /products/tom-ford-oud-wood-50ml\n• Tom Ford Black Orchid 100ml – 4.490.000 VND. Còn hàng. /products/tom-ford-black-orchid-100ml\n• Tom Ford Lost Cherry 50ml – 6.890.000 VND. Còn hàng. /products/tom-ford-lost-cherry-50ml\n• Jo Malone English Pear & Freesia 100ml – 3.590.000 VND. Còn hàng. /products/jo-malone-english-pear-freesia-100ml\n\nBạn có thể tiếp tục xem sản phẩm hoặc gửi yêu cầu để nhân viên hỗ trợ.', NULL, '2026-12-22 16:15:24'),
(35, 13, 'USER', 'toi muon tim hieu ve nuoc hoa chanel', NULL, '2026-12-22 16:59:35'),
(36, 13, 'ASSISTANT', '## 🎉 Giới thiệu về Chanel – thương hiệu nước hoa đẳng cấp\n\nChanel là một trong những thương hiệu thời trang và nước hoa hàng đầu thế giới, được sáng lập bởi **Coco Chanel** tại Paris, Pháp. Được biết đến với phong cách thanh lịch, tinh tế và sự kết hợp hài hòa giữa truyền thống và hiện đại, Chanel luôn mang đến những hương thơm độc đáo, sang trọng và lâu bền.  \n\n> **Nguồn tham khảo**: https://vi.wikipedia.org/wiki/Chanel  \n\n---\n\n## 🔍 Các dòng nước hoa Chanel hiện có tại cửa hàng\n\n| ID | Tên sản phẩm | Giá hiện tại | Dung tích | Đối tượng | Nhóm hương | Nốt hương chính | Lưu hương | Tồn kho | Link |\n|----|--------------|--------------|-----------|-----------|------------|-----------------|-----------|---------|------|\n| 1  | **Chanel Coco Mademoiselle 50ml** | 3 290 000 VND | 50 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8 h | 14 | [/products/chanel-coco-mademoiselle-50ml](https://example.com/products/chanel-coco-mademoiselle-50ml) |\n| 6  | **Chanel Bleu de Chanel EDP 100ml** | 3 990 000 VND | 100 ml | MEN | Woody Aromatic | Chanh vàng, Bưởi, Bạc hà, Tiêu hồng / Gừng, Nhục đậu khấu, Hoa nhài / Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm | 9 h | 14 | [/products/chanel-bleu-de-chanel-edp-100ml](https://example.com/products/chanel-bleu-de-chanel-edp-100ml) |\n| 56 | **Chanel N°5 Eau de Parfum 100ml** | 4 590 000 VND | 100 ml | WOMEN | Floral Aldehyde | Aldehyde, Ngọc lan tây, Hoa cam neroli / Hoa nhài Grasse, Hoa hồng, Diên vĩ / Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương | 9 h | 10 | [/products/chanel-no5-edp-100ml](https://example.com/products/chanel-no5-edp-100ml) |\n| 7  | **Chanel Chance Eau Tendre 100ml** | 3 900 000 VND | 100 ml | WOMEN | Floral Fruity | Bưởi, Quả mộc qua / Hoa nhài, Hoa lục bình, Hoa hồng / Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng | 6 h | 8 | [/products/chanel-chance-eau-tendre-100ml](https://example.com/products/chanel-chance-eau-tendre-100ml) |\n| 16 | **Chanel Coco Mademoiselle Mini 5ml** | 450 000 VND | 5 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8 h | 30 | [/products/chanel-coco-mademoiselle-mini-5ml](https://example.com/products/chanel-coco-mademoiselle-mini-5ml) |\n\n> *Lưu ý*: Tất cả các sản phẩm đều đang trong trạng thái **ACTIVE** và có sẵn trong kho.\n\n---\n\n## 📌 Lời', NULL, '2026-12-22 16:59:39'),
(37, 5, 'USER', 'tôi muốn tìm hiểu về nước hoa chanel', NULL, '2026-12-22 17:02:21'),
(38, 5, 'ASSISTANT', '## 🌟 Nước hoa Chanel – Hành trình sang trọng từ Paris\n\nChanel, thương hiệu thời trang và nước hoa nổi tiếng của Pháp, được sáng lập bởi **Coco Chanel** (1883‑1971). Từ những năm 1920, Chanel đã khẳng định vị thế của mình với những thiết kế đơn giản nhưng tinh tế, đồng thời mở rộng sang lĩnh vực nước hoa với những hương thơm đặc trưng, luôn gợi nhớ tới phong cách “vàng” của thương hiệu.\n\n> **Điểm nổi bật của Chanel trong ngành nước hoa**  \n> - **Sự kết hợp tinh tế** giữa các nốt hương truyền thống (hoa, gỗ, hổ phách) và những thành phần hiện đại.  \n> - **Độ bền lâu**: hầu hết các sản phẩm Chanel có độ lưu hương từ 6–9 giờ.  \n> - **Thiết kế sang trọng**: bao bì thường mang phong cách tối giản, tinh tế, phản chiếu tinh thần “Chic” của thương hiệu.\n\n---\n\n## 📦 Sản phẩm Chanel đang có trong kho\n\n| ID | Tên | Giá hiện tại | Dung tích | Đối tượng | Nhóm hương | Nốt hương chính | Lưu hương | Tồn kho | Link |\n|---|---|---|---|---|---|---|---|---|---|\n| **1** | Chanel Coco Mademoiselle 50ml | **3,290,000 VND** | 50 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8.0 giờ | 14 | [/products/chanel-coco-mademoiselle-50ml](#) |\n| **6** | Chanel Bleu de Chanel EDP 100ml | **3,990,000 VND** | 100 ml | MEN | Woody Aromatic | Chanh vàng, Bưởi, Bạc hà, Tiêu hồng / Gừng, Nhục đậu khấu, Hoa nhài / Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm | 9.0 giờ | 14 | [/products/chanel-bleu-de-chanel-edp-100ml](#) |\n| **7** | Chanel Chance Eau Tendre 100ml | **3,900,000 VND** | 100 ml | WOMEN | Floral Fruity | Bưởi, Quả mộc qua / Hoa nhài, Hoa lục bình, Hoa hồng / Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng | 6.0 giờ | 8 | [/products/chanel-chance-eau-tendre-100ml](#) |\n| **56** | Chanel N°5 Eau de Parfum 100ml | **4,590,000 VND** | 100 ml | WOMEN | Floral Aldehyde | Aldehyde, Ngọc lan tây, Hoa cam neroli / Hoa nhài Grasse, Hoa hồng, Diên vĩ / Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương | 9.0 giờ | 10 | [/products/chanel-no5-edp-100ml](#) |\n| **16** | Chanel Coco Mademoiselle Mini 5ml | **450,000 VND** |', NULL, '2026-12-22 17:02:26'),
(39, 5, 'USER', 'tôi muốn tìm hiểu về nước hoa chanel', NULL, '2026-12-22 17:12:50'),
(40, 5, 'ASSISTANT', '### 🌸 Nước hoa Chanel – “Chic” từ Paris\n\n**Chanel** là thương hiệu thời trang và nước hoa nổi tiếng của Pháp, được sáng lập bởi **Coco Chanel**. Từ những năm 1920, Chanel đã khẳng định vị thế của mình với những thiết kế tinh tế và những hương thơm đặc trưng, luôn gợi nhớ tới phong cách “vàng” của thương hiệu.\n\n> **Điểm mạnh của Chanel trong nước hoa**  \n> - **Sự kết hợp tinh tế** giữa các nốt hương truyền thống (hoa, gỗ, hổ phách) và những thành phần hiện đại.  \n> - **Độ bền lâu**: hầu hết các sản phẩm Chanel có độ lưu hương từ 6–9 giờ.  \n> - **Thiết kế sang trọng**: bao bì thường mang phong cách tối giản, tinh tế, phản chiếu tinh thần “Chic” của thương hiệu.\n\n---\n\n## 📦 Sản phẩm Chanel hiện có trong kho\n\n| ID | Tên sản phẩm | Giá hiện tại | Dung tích | Đối tượng | Nhóm hương | Nốt hương chính | Lưu hương | Tồn kho | Link |\n|---|---|---|---|---|---|---|---|---|---|\n| **1** | Chanel Coco Mademoiselle 50ml | **3,290,000 VND** | 50 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8.0 giờ | 14 | [/products/chanel-coco-mademoiselle-50ml](#) |\n| **6** | Chanel Bleu de Chanel EDP 100ml | **3,990,000 VND** | 100 ml | MEN | Woody Aromatic | Chanh vàng, Bưởi, Bạc hà, Tiêu hồng / Gừng, Nhục đậu khấu, Hoa nhài / Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm | 9.0 giờ | 14 | [/products/chanel-bleu-de-chanel-edp-100ml](#) |\n| **7** | Chanel Chance Eau Tendre 100ml | **3,900,000 VND** | 100 ml | WOMEN | Floral Fruity | Bưởi, Quả mộc qua / Hoa nhài, Hoa lục bình, Hoa hồng / Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng | 6.0 giờ | 8 | [/products/chanel-chance-eau-tendre-100ml](#) |\n| **56** | Chanel N°5 Eau de Parfum 100ml | **4,590,000 VND** | 100 ml | WOMEN | Floral Aldehyde | Aldehyde, Ngọc lan tây, Hoa cam neroli / Hoa nhài Grasse, Hoa hồng, Diên vĩ / Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương | 9.0 giờ | 10 | [/products/chanel-no5-edp-100ml](#) |\n| **16** | Chanel Coco Mademoiselle Mini 5ml | **450,000 VND** | 5 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8.0 giờ | 30 | [/products/chanel-coco-mademoiselle-mini-5ml](#) |\n\n> **Lưu ý**: Tất cả các sản phẩm trên đều đang **ACTIVE** và có **tồn kho**. Bạn có thể nhấp vào liên kết để xem chi tiết hoặc thêm vào giỏ hàng.\n\n---\n\n### 🎯 Lời khuyên nhanh\n\n| Đối tượng | Ngân sách | Gợi ý sản phẩm |\n|---', NULL, '2026-12-22 17:12:55'),
(41, 5, 'USER', 'tôi muốn tìm hiểu về chanel', NULL, '2026-12-22 17:32:28'),
(42, 5, 'ASSISTANT', '📌 Thông tin tổng quan (tra cứu trực tuyến):\nNguồn Wikipedia (VI - Chanel): Chanel là tên thông dụng của một hãng thời trang Pháp, đóng tại thủ đô Paris được Coco Chanel sáng lập. Theo Forbes, công ty Chanel thuộc sở hữu của Alain Wertheimer và Gerard Wertheimer, cả hai là cháu của đối tác ban đầu (1924) của Chanel Pierre Wertheimer.\nTham khảo: https://vi.wikipedia.org/wiki/Chanel\n\n✨ Sản phẩm phù hợp đang có tại Perfume House:\n\n• Chanel Coco Mademoiselle 50ml (EDP) – 3.290.000 VND | Còn 14 chai\n  Nhóm hương: Floral Woody (Hoa cỏ Gỗ)\n  Nốt hương: Cam ngọt, Cam bergamot, Bưởi → Hoa hồng, Hoa nhài, Quả vải → Hổ phách, Hoắc hương, Đậu tonka, Vani | Lưu hương: ~8.0 giờ\n  Xem chi tiết: /products/chanel-coco-mademoiselle-50ml\n• Chanel Bleu de Chanel EDP 100ml (EDP) – 3.990.000 VND | Còn 14 chai\n  Nhóm hương: Woody Aromatic (Gỗ Thơm)\n  Nốt hương: Chanh vàng, Bưởi, Bạc hà, Tiêu hồng → Gừng, Nhục đậu khấu, Hoa nhài → Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm | Lưu hương: ~9.0 giờ\n  Xem chi tiết: /products/chanel-bleu-de-chanel-edp-100ml\n• Chanel N°5 Eau de Parfum 100ml (EDP) – 4.590.000 VND | Còn 10 chai\n  Nhóm hương: Floral Aldehyde (Hoa cỏ Cổ điển)\n  Nốt hương: Aldehyde, Ngọc lan tây, Hoa cam neroli → Hoa nhài Grasse, Hoa hồng, Diên vĩ → Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương | Lưu hương: ~9.0 giờ\n  Xem chi tiết: /products/chanel-no5-edp-100ml\n• Chanel Chance Eau Tendre 100ml (EDT) – 3.900.000 VND | Còn 8 chai\n  Nhóm hương: Floral Fruity (Hoa cỏ Trái cây)\n  Nốt hương: Bưởi, Quả mộc qua → Hoa nhài, Hoa lục bình, Hoa hồng → Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng | Lưu hương: ~6.0 giờ\n  Xem chi tiết: /products/chanel-chance-eau-tendre-100ml\n• Chanel Coco Mademoiselle Mini 5ml (EDP) – 450.000 VND | Còn 30 chai\n  Nhóm hương: Floral Woody (Hoa cỏ Gỗ)\n  Nốt hương: Cam ngọt, Cam bergamot, Bưởi → Hoa hồng, Hoa nhài, Quả vải → Hổ phách, Hoắc hương, Đậu tonka, Vani | Lưu hương: ~8.0 giờ\n  Xem chi tiết: /products/chanel-coco-mademoiselle-mini-5ml\n\n💡 Gợi ý chọn nhanh: Bạn có thể bấm nút \"Yêu cầu mua\" bên dưới sản phẩm (cần đăng nhập) hoặc cho mình biết thêm ngân sách & dịp sử dụng để mình lọc sát hơn nhé.\n\n[Mình đã tra cứu thông tin trực tiếp từ web và cơ sở dữ liệu cửa hàng để tư vấn cho bạn.]', NULL, '2026-12-22 17:32:28'),
(43, 5, 'USER', 'tôi mốn tìm nước hoa chanel', NULL, '2026-12-23 07:05:18'),
(44, 5, 'ASSISTANT', '🎉 Bạn đang tìm “vàng” của Chanel? Dưới đây là những lựa chọn đang có trong kho tại Perfume House, cùng với thông tin chi tiết để bạn dễ quyết định nhé!\n\n| ID | Tên sản phẩm | Giá hiện tại | Dung tích | Đối tượng | Nhóm hương | Nốt hương chính | Lưu hương | Tồn kho | Link |\n|---|---|---|---|---|---|---|---|---|---|\n| **1** | Chanel Coco Mademoiselle 50ml (EDP) | **3 290 000 VND** | 50 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8.0 giờ | 14 | [/products/chanel-coco-mademoiselle-50ml](#) |\n| **6** | Chanel Bleu de Chanel EDP 100ml | **3 990 000 VND** | 100 ml | MEN | Woody Aromatic | Chanh vàng, Bưởi, Bạc hà, Tiêu hồng / Gừng, Nhục đậu khấu, Hoa nhài / Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm | 9.0 giờ | 14 | [/products/chanel-bleu-de-chanel-edp-100ml](#) |\n| **7** | Chanel Chance Eau Tendre 100ml (EDT) | **3 900 000 VND** | 100 ml | WOMEN | Floral Fruity | Bưởi, Quả mộc qua / Hoa nhài, Hoa lục bình, Hoa hồng / Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng | 6.0 giờ | 8 | [/products/chanel-chance-eau-tendre-100ml](#) |\n| **16** | Chanel Coco Mademoiselle Mini 5ml (EDP) | **450 000 VND** | 5 ml | WOMEN | Floral Woody | Cam ngọt, Cam bergamot, Bưởi / Hoa hồng, Hoa nhài, Quả vải / Hổ phách, Hoắc hương, Đậu tonka, Vani | 8.0 giờ | 30 | [/products/chanel-coco-mademoiselle-mini-5ml](#) |\n| **56** | Chanel N°5 Eau de Parfum 100ml (EDP) | **4 590 000 VND** | 100 ml | WOMEN | Floral Aldehyde | Aldehyde, Ngọc lan tây, Hoa cam neroli / Hoa nhài Grasse, Hoa hồng, Diên vĩ / Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương | 9.0 giờ | 10 | [/products/chanel-no5-edp-100ml](#) |\n\n---\n\n### 🎯 Lời khuyên nhanh\n\n| Đối tượng | Ngân sách | Gợi ý sản phẩm |\n|---|---|---|\n| **Phái đẹp** | 3 000 k – 4 000 k | Chanel Coco Mademoiselle 50ml (hương hoa gỗ, lưu hương 8h) |\n| **Phái đẹp** | 4 000 k – 5 000 k | Chanel N°5 Eau de Parfum (hương cổ điển, lưu hương 9h) |\n| **Phái mạnh** | 3 000 k – 4 000 k | Chanel Bleu de Chanel EDP (hương gỗ thơm,', NULL, '2026-12-23 07:05:27'),
(45, 5, 'USER', 'tôi muốn mua nước hoa chanel', NULL, '2026-12-23 07:06:21'),
(46, 5, 'ASSISTANT', '🎉 Bạn đã chọn “Chanel” – thương hiệu luôn “vàng” và sang trọng!  \nDưới đây là các sản phẩm đang có trong kho cùng với link để bạn có thể đặt mua ngay:\n\n| ID | Tên | Giá | Dung tích | Link |\n|---|---|---|---|---|\n| **1** | Chanel Coco Mademoiselle 50ml (EDP) | 3 290 000 VND | 50 ml | [/products/chanel-coco-mademoiselle-50ml](#) |\n| **6** | Chanel Bleu de Chanel EDP 100ml | 3 990 000 VND | 100 ml | [/products/chanel-bleu-de-chanel-edp-100ml](#) |\n| **7** | Chanel Chance Eau Tendre 100ml (EDT) | 3 900 000 VND | 100 ml | [/products/chanel-chance-eau-tendre-100ml](#) |\n| **16** | Chanel Coco Mademoiselle Mini 5ml (EDP) | 450 000 VND | 5 ml | [/products/chanel-coco-mademoiselle-mini-5ml](#) |\n| **56** | Chanel N°5 Eau de Parfum 100ml (EDP) | 4 590 000 VND | 100 ml | [/products/chanel-no5-edp-100ml](#) |\n\n---\n\n### 👉 Cách đặt mua\n1. **Chọn sản phẩm**: Nhấp vào link của sản phẩm bạn muốn.  \n2. **Thêm vào giỏ hàng**: Khi đã vào trang chi tiết, chọn số lượng và bấm “Thêm vào giỏ”.  \n3. **Thanh toán**: Khi đã hoàn tất giỏ hàng, bạn có thể tiến hành thanh toán qua các phương thức đã được hỗ trợ tại cửa hàng (tại website hoặc tại cửa hàng).  \n\nNếu bạn cần hỗ trợ thêm (ví dụ: muốn so sánh hương, khuyến mãi, hoặc cần tư vấn về cách chọn hương phù hợp với dịp), cứ cho mình biết nhé!', NULL, '2026-12-23 07:06:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chat_sessions`
--

CREATE TABLE `chat_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `session_key` varchar(128) DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `consent_to_store` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_message_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chat_sessions`
--

INSERT INTO `chat_sessions` (`id`, `user_id`, `session_key`, `title`, `consent_to_store`, `created_at`, `last_message_at`) VALUES
(1, 3, 'demo-chat-001', 'Tu van nuoc hoa nu', 1, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(2, 4, 'demo-chat-002', 'Tim nuoc hoa nam', 1, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(3, NULL, 'demo-chat-guest', 'Hoi dap khach vang lai', 0, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(4, 6, NULL, NULL, 0, '2026-11-04 15:03:43', NULL),
(5, 6, NULL, NULL, 0, '2026-11-20 06:57:30', '2026-12-23 07:06:23'),
(6, 3, NULL, NULL, 0, '2026-11-25 06:34:00', NULL),
(7, 3, NULL, NULL, 0, '2026-11-25 06:46:58', NULL),
(8, NULL, '47292c60-4d87-4228-a73f-77a788706a7d', NULL, 0, '2026-11-26 13:05:28', '2026-11-26 13:05:28'),
(9, NULL, '8c14f84b-0ae3-4907-917e-f9756f46a8c2', NULL, 0, '2026-11-26 13:08:25', '2026-11-26 13:08:57'),
(10, NULL, 'fdc4faac-1e39-41e2-94c2-6fc2408b5de7', NULL, 0, '2026-11-26 13:11:42', '2026-11-26 13:12:15'),
(12, NULL, '105d5a2a-abc4-4b39-9b7b-a943a7345fbf', NULL, 0, '2026-12-22 16:14:40', '2026-12-22 16:14:42'),
(13, NULL, '5b40e9da-fc4f-49cd-880d-2041c5be328c', NULL, 0, '2026-12-22 16:59:35', '2026-12-22 16:59:39');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('PERCENT','FIXED') NOT NULL,
  `discount_value` decimal(12,2) NOT NULL,
  `minimum_order_value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `maximum_discount` decimal(12,2) DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `usage_limit` int(10) UNSIGNED DEFAULT NULL,
  `used_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `description`, `discount_type`, `discount_value`, `minimum_order_value`, `maximum_discount`, `starts_at`, `expires_at`, `usage_limit`, `used_count`, `status`, `created_at`) VALUES
(1, 'WELCOME10', 'Giam 10 phan tram cho don du dieu kien', 'PERCENT', 10.00, 500000.00, 300000.00, NULL, NULL, NULL, 0, 1, '2026-10-27 18:53:21'),
(5, 'FREESHIP30', 'Giảm 30.000đ phí vận chuyển cho đơn từ 300.000đ', 'FIXED', 30000.00, 300000.00, NULL, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 500, 0, 1, '2026-12-21 07:58:15'),
(6, 'PERFUME100K', 'Giảm ngay 100.000đ cho đơn từ 1.500.000đ', 'FIXED', 100000.00, 1500000.00, NULL, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 300, 0, 1, '2026-12-21 07:58:15'),
(7, 'LUXURY250K', 'Giảm 250.000đ cho đơn hàng cao cấp từ 3.500.000đ', 'FIXED', 250000.00, 3500000.00, NULL, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 200, 0, 1, '2026-12-21 07:58:15'),
(8, 'VIP500K', 'Ưu đãi VIP giảm 500.000đ cho đơn từ 6.000.000đ', 'FIXED', 500000.00, 6000000.00, NULL, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 100, 0, 1, '2026-12-21 07:58:15'),
(9, 'SALE15', 'Giảm 15% (tối đa 500.000đ) cho đơn từ 2.000.000đ', 'PERCENT', 15.00, 2000000.00, 500000.00, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 250, 0, 1, '2026-12-21 07:58:15'),
(10, 'SUMMER20', 'Ưu đãi mùa hè giảm 20% (tối đa 600.000đ) cho đơn từ 2.500.000đ', 'PERCENT', 20.00, 2500000.00, 600000.00, '2026-12-21 14:58:15', '2027-06-21 14:58:15', 150, 0, 1, '2026-12-21 07:58:15'),
(11, 'NEWMEMBER5', 'Giảm 5% (tối đa 150.000đ) không giới hạn đơn tối thiểu', 'PERCENT', 5.00, 0.00, 150000.00, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 1000, 0, 1, '2026-12-21 07:58:15'),
(12, 'MINI50K', 'Giảm 50.000đ khi mua nước hoa mini đơn từ 450.000đ', 'FIXED', 50000.00, 450000.00, NULL, '2026-12-21 14:58:15', '2027-12-21 14:58:15', 400, 0, 1, '2026-12-21 07:58:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `fragrance_notes`
--

CREATE TABLE `fragrance_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `note_type` enum('TOP','MIDDLE','BASE','FAMILY') NOT NULL DEFAULT 'FAMILY',
  `description` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `fragrance_notes`
--

INSERT INTO `fragrance_notes` (`id`, `name`, `note_type`, `description`) VALUES
(1, 'Citrus', 'FAMILY', 'Huong cam chanh tuoi mat'),
(2, 'Woody', 'FAMILY', 'Huong go am ap'),
(3, 'Floral', 'FAMILY', 'Huong hoa'),
(4, 'Fresh', 'FAMILY', 'Huong tuoi mat'),
(5, 'Vanilla', 'BASE', 'Huong vani ngot am'),
(6, 'Musk', 'BASE', 'Huong xuc xac sach va mem'),
(7, 'Bergamot', 'TOP', 'Huong cam bergamot tuoi mat'),
(8, 'Rose', 'MIDDLE', 'Huong hoa hong'),
(9, 'Jasmine', 'MIDDLE', 'Huong hoa nhai'),
(10, 'Patchouli', 'BASE', 'Huong go dat am'),
(11, 'Pepper', 'TOP', 'Huong tieu cay am'),
(12, 'Coffee', 'MIDDLE', 'Huong ca phe am'),
(13, 'Apple', 'TOP', 'Huong tao tuoi'),
(14, 'Amber', 'BASE', 'Huong ho phach am ap');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_code` varchar(40) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `address_id` bigint(20) UNSIGNED DEFAULT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `recipient_name` varchar(120) NOT NULL,
  `recipient_phone` varchar(25) NOT NULL,
  `shipping_address` varchar(600) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL,
  `payment_method` enum('COD','BANK_TRANSFER','QR','ONLINE') NOT NULL DEFAULT 'COD',
  `order_status` enum('PENDING','CONFIRMED','PROCESSING','SHIPPING','COMPLETED','CANCELLED','RETURNED') NOT NULL DEFAULT 'PENDING',
  `customer_note` varchar(1000) DEFAULT NULL,
  `placed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `current_location` varchar(255) DEFAULT NULL,
  `estimated_delivery` varchar(100) DEFAULT NULL,
  `shipping_carrier` varchar(100) DEFAULT NULL,
  `tracking_code` varchar(80) DEFAULT NULL,
  `tracking_note` varchar(500) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `user_id`, `address_id`, `coupon_id`, `recipient_name`, `recipient_phone`, `shipping_address`, `subtotal`, `discount_amount`, `shipping_fee`, `total_amount`, `payment_method`, `order_status`, `customer_note`, `placed_at`, `updated_at`, `current_location`, `estimated_delivery`, `shipping_carrier`, `tracking_code`, `tracking_note`) VALUES
(1, 'PS-DEMO-0001', 3, 1, 1, 'Nguyen Minh Anh', '0900000003', 'So 10 ngo 20 Cau Giay, Dich Vong, Cau Giay, Ha Noi', 3290000.00, 300000.00, 30000.00, 3020000.00, 'QR', 'COMPLETED', 'Giao gio hanh chinh', '2026-10-27 18:53:21', '2026-11-25 06:45:26', 'Ð? giao hàng thành công t?i Qu?n 1, TP.HCM', 'Ð? giao', 'Giao Hàng Nhanh (GHN)', 'GHN20260001', 'Đơn hàng đã được giao thành công đến tay khách hàng.'),
(2, 'PS-DEMO-0002', 4, 2, NULL, 'Tran Quoc Bao', '0900000004', 'So 25 pho Lang Ha, Lang Ha, Dong Da, Ha Noi', 5980000.00, 0.00, 30000.00, 6010000.00, 'COD', 'SHIPPING', 'Goi dien truoc khi giao', '2026-10-27 18:53:21', '2026-11-22 14:52:35', 'Bưu cục Quận Cầu Giấy, Hà Nội', '24/11/2026', 'Viettel Post', 'VTP20260002', 'Đơn hàng đã đến bưu cục phát, shipper sắp liên hệ giao.'),
(3, 'PS-DEMO-0003', 5, 3, NULL, 'Le Gia Han', '0900000005', 'So 15 Nguyen Hue, Ben Nghe, Quan 1, Ho Chi Minh', 3590000.00, 0.00, 0.00, 3590000.00, 'BANK_TRANSFER', 'PENDING', 'Don hang demo cho kiem thu', '2026-10-27 18:53:21', '2026-11-22 14:49:37', 'C?a hàng Perfume House (Ch? xác nh?n)', NULL, NULL, NULL, 'Ðõn hàng m?i t?o, ðang ch? qu?n tr? viên xác nh?n.'),
(4, 'ORD-F1CF6A15', 6, NULL, NULL, 'Quản trị viên', '0900000000', 'trịnh văn bô', 6890000.00, 0.00, 0.00, 6890000.00, 'COD', 'CONFIRMED', '', '2026-11-22 13:35:05', '2026-11-22 13:40:01', NULL, NULL, NULL, NULL, NULL),
(5, 'ORD-546F689F', 6, NULL, NULL, 'Quản trị viên', '0900000000', 'wa, dgd, haha, Hà Nội', 3290000.00, 0.00, 0.00, 3290000.00, 'COD', 'CONFIRMED', '', '2026-11-25 06:43:18', '2026-11-25 06:45:08', 'Kho Perfume House TP.HCM (Đã xác nhận đơn)', NULL, NULL, NULL, 'Quản trị viên đã xác nhận đơn hàng.'),
(10, 'ORD-9BEEB0D8', 6, NULL, NULL, 'nguyễn Văn An 1', '0389257126', 'hà nội', 3290000.00, 0.00, 0.00, 3290000.00, 'COD', 'PENDING', '[AI Chatbot] Đơn hàng đặt qua trợ lý AI.', '2026-12-23 07:06:42', '2026-12-23 07:06:42', 'Cửa hàng Perfume House (Chờ tiếp nhận)', NULL, NULL, NULL, 'Đơn hàng được tạo từ yêu cầu mua qua AI Chatbot, đang chờ cửa hàng xác nhận.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(200) NOT NULL,
  `sku` varchar(80) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `line_total` decimal(12,2) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `sku`, `unit_price`, `quantity`, `line_total`) VALUES
(1, 1, 1, 'Chanel Coco Mademoiselle 50ml', 'CH-CM-50', 3290000.00, 1, 3290000.00),
(2, 2, 2, 'Dior Sauvage Eau de Toilette 100ml', 'DI-SV-100', 2990000.00, 2, 5980000.00),
(3, 3, 15, 'YSL Black Opium 90ml', 'YSL-BO-90', 3590000.00, 1, 3590000.00),
(4, 4, 2, 'Dior Sauvage Eau de Toilette 100ml', 'DI-SV-100', 2990000.00, 1, 2990000.00),
(5, 4, 7, 'Chanel Chance Eau Tendre 100ml', 'CH-CHT-100', 3900000.00, 1, 3900000.00),
(6, 5, 1, 'Chanel Coco Mademoiselle 50ml', 'CH-CM-50', 3290000.00, 1, 3290000.00),
(11, 10, 1, 'Chanel Coco Mademoiselle 50ml', 'CH-CM-50', 3290000.00, 1, 3290000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_tracking`
--

CREATE TABLE `order_tracking` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` enum('PENDING','CONFIRMED','PROCESSING','SHIPPING','COMPLETED','CANCELLED','RETURNED') NOT NULL,
  `updated_by` varchar(100) DEFAULT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_tracking`
--

INSERT INTO `order_tracking` (`id`, `created_at`, `description`, `location`, `status`, `updated_by`, `order_id`) VALUES
(1, '2026-11-22 21:52:35.000000', 'Đơn hàng đã đến bưu cục phát, shipper sắp liên hệ giao.', 'Bưu cục Quận Cầu Giấy, Hà Nội', 'SHIPPING', 'admin', 2),
(2, '2026-11-25 13:43:18.000000', 'Đơn hàng đã được đặt thành công và đang chờ xác nhận.', 'Cửa hàng Perfume House', 'PENDING', 'admin', 5),
(3, '2026-11-25 13:45:08.000000', 'Quản trị viên đã xác nhận đơn hàng.', 'Kho Perfume House TP.HCM (Đã xác nhận đơn)', 'CONFIRMED', 'admin', 5),
(4, '2026-11-25 13:45:26.000000', 'Đơn hàng đã được giao thành công đến tay khách hàng.', 'Ð? giao hàng thành công t?i Qu?n 1, TP.HCM', 'COMPLETED', 'admin', 1),
(12, '2026-12-23 14:06:42.000000', 'Đơn hàng đã được tạo tự động từ yêu cầu mua qua AI Chatbot và đang chờ xác nhận.', 'Cửa hàng Perfume House', 'PENDING', 'admin', 10);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(80) DEFAULT NULL,
  `transaction_code` varchar(150) DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` enum('COD','BANK_TRANSFER','QR','ONLINE') NOT NULL,
  `payment_status` enum('PENDING','PAID','FAILED','REFUNDED') NOT NULL DEFAULT 'PENDING',
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `provider`, `transaction_code`, `amount`, `payment_method`, `payment_status`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'VNPAY_DEMO', 'DEMO-TXN-0001', 3020000.00, 'QR', 'PAID', '2026-10-28 01:53:21', '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(2, 2, NULL, NULL, 6010000.00, 'COD', 'PENDING', NULL, '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(3, 3, 'BANK_DEMO', 'DEMO-TXN-0003', 3590000.00, 'BANK_TRANSFER', 'PENDING', NULL, '2026-10-27 18:53:21', '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `sku` varchar(80) NOT NULL,
  `description` text DEFAULT NULL,
  `concentration` enum('PARFUM','EDP','EDT','EDC','BODY_MIST','OTHER') DEFAULT 'EDP',
  `target_group` enum('MEN','WOMEN','UNISEX','KIDS','ALL') NOT NULL DEFAULT 'UNISEX',
  `volume_ml` decimal(7,2) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `stock_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `image_url` varchar(500) DEFAULT NULL,
  `top_notes` varchar(500) DEFAULT NULL,
  `middle_notes` varchar(500) DEFAULT NULL,
  `base_notes` varchar(500) DEFAULT NULL,
  `scent_family` varchar(100) DEFAULT NULL,
  `longevity_hours` decimal(4,1) DEFAULT NULL,
  `sillage` enum('LIGHT','MODERATE','STRONG','VERY_STRONG') DEFAULT NULL,
  `suitable_occasions` varchar(500) DEFAULT NULL,
  `minimum_recommended_age` int(11) DEFAULT NULL,
  `maximum_recommended_age` int(11) DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('ACTIVE','INACTIVE','OUT_OF_STOCK') NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `brand_id`, `category_id`, `name`, `slug`, `sku`, `description`, `concentration`, `target_group`, `volume_ml`, `price`, `sale_price`, `stock_quantity`, `image_url`, `top_notes`, `middle_notes`, `base_notes`, `scent_family`, `longevity_hours`, `sillage`, `suitable_occasions`, `minimum_recommended_age`, `maximum_recommended_age`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'Chanel Coco Mademoiselle 50ml', 'chanel-coco-mademoiselle-50ml', 'CH-CM-50', 'Phong cách & mùi hương: Chanel Coco Mademoiselle là biểu tượng của sự thanh lịch, tự tin và nữ tính hiện đại thuộc nhóm hương Hoa cỏ Gỗ (Floral Woody). Mùi hương mở đầu tươi sáng, rạng rỡ rồi chuyển dần sang nét ngọt ngào, kiêu sa của hoa hồng và hoa nhài, khép lại bằng lớp nền ấm áp, quyến rũ khó phai.\n\nTầng hương chi tiết:\n• Hương đầu: Cam ngọt, cam bergamot, quả bưởi tươi mát tạo cảm giác sảng khoái ngay từ những phút đầu.\n• Hương giữa: Hoa hồng Thổ Nhĩ Kỳ, hoa nhài thanh khiết và quả vải ngọt dịu tôn lên nét nữ tính sang trọng.\n• Hương cuối: Hoắc hương (patchouli), đậu tonka, vani và hổ phách ấm nồng mang lại chiều sâu và độ lưu hương bền bỉ khoảng 8 giờ.\n\nHương liệu chính: Tinh dầu cam quýt Địa Trung Hải, chiết xuất hoa hồng & hoa nhài, nhựa hổ phách, hoắc hương và đậu tonka.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–45 tuổi yêu thích phong cách tinh tế, trưởng thành nhưng vẫn trẻ trung. Phù hợp đi làm công sở, hẹn hò lãng mạn, gặp gỡ đối tác và dự tiệc tối.\n\nXuất xứ: Pháp (Thương hiệu Chanel).', 'EDP', 'WOMEN', 50.00, 3500000.00, 3290000.00, 13, '/images/products/chanel-coco-mademoiselle.svg', 'Cam ngọt, Cam bergamot, Bưởi', 'Hoa hồng, Hoa nhài, Quả vải', 'Hổ phách, Hoắc hương, Đậu tonka, Vani', 'Floral Woody (Hoa cỏ Gỗ)', 8.0, 'STRONG', 'Đi làm, hẹn hò, dự tiệc', 22, 45, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-23 07:06:42'),
(2, 2, 1, 'Dior Sauvage Eau de Toilette 100ml', 'dior-sauvage-edt-100ml', 'DI-SV-100', 'Phong cách & mùi hương: Dior Sauvage EDT mang tinh thần phóng khoáng, mạnh mẽ và nam tính hiện đại thuộc nhóm hương Tươi mát Gỗ (Fresh Woody). Mùi hương sạch sẽ, sắc nét và tràn đầy năng lượng, dễ dùng quanh năm.\n\nTầng hương chi tiết:\n• Hương đầu: Cam bergamot Calabria mọng nước kết hợp tiêu đen cay nhẹ tạo cảm giác tươi bừng, bứt phá.\n• Hương giữa: Tiêu Tứ Xuyên, hoa oải hương (lavender), tiêu hồng và cỏ hương bài mang lại chiều sâu nam tính.\n• Hương cuối: Ambroxan đặc trưng cùng gỗ tuyết tùng và nhựa labdanum tạo vệt hương mạnh mẽ, bền bỉ khoảng 7 giờ.\n\nHương liệu chính: Cam bergamot vùng Calabria, tiêu đen, hoa oải hương, phân tử hương ambroxan và gỗ tuyết tùng.\n\nPhù hợp với ai: Dành cho nam giới từ 18–40 tuổi theo đuổi phong cách năng động, gọn gàng và cuốn hút. Phù hợp dùng hằng ngày, đi học, đi làm, gặp gỡ bạn bè hoặc dạo phố.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'EDT', 'MEN', 100.00, 3200000.00, 2990000.00, 19, '/images/products/dior-sauvage-edt.svg', 'Cam bergamot, Tiêu đen', 'Tiêu Tứ Xuyên, Hoa oải hương, Cỏ hương bài', 'Ambroxan, Gỗ tuyết tùng, Nhựa labdanum', 'Fresh Woody (Tươi mát Gỗ)', 7.0, 'STRONG', 'Hằng ngày, đi làm, gặp gỡ bạn bè', 18, 40, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(3, 3, 1, 'Versace Dylan Blue 100ml', 'versace-dylan-blue-100ml', 'VE-DB-100', 'Phong cách & mùi hương: Versace Dylan Blue là dòng nước hoa nam hiện đại, trẻ trung và lịch lãm thuộc nhóm hương Thơm Tươi mát (Fresh Aromatic). Hương thơm cân bằng giữa sự mát lạnh của cam chanh biển cả và nét ấm áp nam tính của gỗ, xạ hương.\n\nTầng hương chi tiết:\n• Hương đầu: Cam bergamot Calabria, quả bưởi, lá sung và hương nước tươi mát đầy sảng khoái.\n• Hương giữa: Tiêu đen, lá hoa tím (violet), gỗ cói papyrus và hoắc hương tạo chiều sâu cá tính.\n• Hương cuối: Xạ hương, hổ phách khoáng, đậu tonka và hương trầm giúp mùi hương bám lâu khoảng 7 giờ.\n\nHương liệu chính: Cam bergamot, bưởi tươi, tiêu đen, lá hoa tím, xạ hương, hổ phách và hoắc hương.\n\nPhù hợp với ai: Dành cho nam giới từ 18–35 tuổi yêu thích phong cách hiện đại, dễ gần nhưng vẫn nổi bật. Rất phù hợp dùng hằng ngày, đi học, đi làm văn phòng hoặc đi chơi.\n\nXuất xứ: Ý (Thương hiệu Versace).', 'EDT', 'MEN', 100.00, 2450000.00, NULL, 12, '/images/products/versace-dylan-blue.svg', 'Cam bergamot, Bưởi, Hương nước, Lá sung', 'Tiêu đen, Lá hoa tím, Hoắc hương', 'Xạ hương, Hổ phách, Đậu tonka, Hương trầm', 'Fresh Aromatic (Thơm Tươi mát)', 7.0, 'MODERATE', 'Hằng ngày, đi học, đi làm', 18, 35, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(4, 4, 2, 'Gucci Bloom 50ml', 'gucci-bloom-50ml', 'GU-BL-50', 'Phong cách & mùi hương: Gucci Bloom gợi liên tưởng đến một khu vườn hoa trắng nở rộ đầy sức sống, thuộc nhóm hương Hoa cỏ (Floral). Mùi hương dịu dàng, tự nhiên và giàu chất thơ, tôn vinh vẻ đẹp thuần khiết của người phụ nữ.\n\nTầng hương chi tiết:\n• Hương đầu: Hoa cam và nụ hoa nhài thanh khiết mở ra cảm giác nhẹ nhàng, trong trẻo.\n• Hương giữa: Hoa huệ trắng (tuberose) nồng nàn hòa quyện hoa nhài Sambac và hoa kim ngân quý.\n• Hương cuối: Gỗ đàn hương nhẹ và rễ diên vĩ (orris) tạo lớp nền mềm mại, lưu hương khoảng 6 giờ.\n\nHương liệu chính: Chiết xuất hoa huệ trắng tự nhiên, nụ hoa nhài, hoa sử quân tử (Rangoon Creeper), gỗ đàn hương và rễ diên vĩ.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–40 tuổi yêu nét đẹp nữ tính, dịu dàng và tinh tế. Phù hợp sử dụng hằng ngày, đi làm, dạo phố hoặc hẹn hò ban ngày.\n\nXuất xứ: Ý (Thương hiệu Gucci).', 'EDP', 'WOMEN', 50.00, 2850000.00, 2690000.00, 10, '/images/products/gucci-bloom.svg', 'Hoa cam, Nụ hoa nhài', 'Hoa huệ trắng, Hoa nhài Sambac, Hoa kim ngân', 'Gỗ đàn hương, Rễ diên vĩ', 'Floral (Hoa cỏ)', 6.0, 'MODERATE', 'Hằng ngày, đi làm, hẹn hò ban ngày', 18, 40, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(5, 5, 3, 'YSL Libre 50ml', 'ysl-libre-50ml', 'YSL-LI-50', 'Phong cách & mùi hương: YSL Libre tôn vinh tinh thần tự do, bản lĩnh và quyến rũ thuộc nhóm hương Hoa cỏ Thơm (Floral Aromatic). Sự kết hợp táo bạo giữa hoa oải hương mang hơi hướng nam tính và hoa cam nữ tính tạo nên dấu ấn rất riêng.\n\nTầng hương chi tiết:\n• Hương đầu: Hoa oải hương Pháp, quýt hồng, quả lý chua đen và tinh dầu lá cam mở đầu sắc sảo.\n• Hương giữa: Hoa cam Maroc và hoa nhài Sambac bung tỏa nét gợi cảm, sang trọng.\n• Hương cuối: Vani Madagascar, xạ hương, gỗ tuyết tùng và long diên hương lưu hương bền bỉ khoảng 8 giờ.\n\nHương liệu chính: Hoa oải hương Pháp, hoa cam Maroc, hoa nhài Sambac, vani Madagascar và xạ hương.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–45 tuổi có cá tính độc lập, hiện đại và tự tin. Phù hợp đi làm, họp hành quan trọng, hẹn hò buổi tối và dự tiệc sang trọng.\n\nXuất xứ: Pháp (Thương hiệu Yves Saint Laurent).', 'EDP', 'WOMEN', 50.00, 3300000.00, NULL, 8, '/images/products/ysl-libre.svg', 'Hoa oải hương, Quýt hồng, Lý chua đen', 'Hoa cam Maroc, Hoa nhài Sambac', 'Vani Madagascar, Xạ hương, Gỗ tuyết tùng, Long diên hương', 'Floral Aromatic (Hoa cỏ Thơm)', 8.0, 'STRONG', 'Đi làm, dự tiệc, hẹn hò buổi tối', 22, 45, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(6, 1, 2, 'Chanel Bleu de Chanel EDP 100ml', 'chanel-bleu-de-chanel-edp-100ml', 'CH-BDC-100', 'Phong cách & mùi hương: Chanel Bleu de Chanel EDP là chuẩn mực của sự lịch lãm, bản lĩnh và sang trọng thuộc nhóm hương Gỗ Thơm (Woody Aromatic). Mùi hương tròn trịa, sâu lắng và cực kỳ dễ gây thiện cảm trong mọi môi trường.\n\nTầng hương chi tiết:\n• Hương đầu: Chanh vàng, bưởi tươi, bạc hà và tiêu hồng tạo mở đầu sảng khoái, sạch sẽ.\n• Hương giữa: Gừng ấm, nhục đậu khấu, hoa nhài và hương Iso E Super đem lại sự tinh tế đầy chiều sâu.\n• Hương cuối: Gỗ đàn hương New Caledonia, gỗ tuyết tùng, cỏ hương bài, hổ phách và hương trầm lưu hương lâu khoảng 9 giờ.\n\nHương liệu chính: Chanh vàng, bạc hà, gừng, nhục đậu khấu, gỗ đàn hương, gỗ tuyết tùng và hương trầm.\n\nPhù hợp với ai: Dành cho nam giới từ 22–50 tuổi theo đuổi phong thái điềm đạm, thành đạt và lịch sự. Rất thích hợp đi làm, gặp đối tác, dự sự kiện hoặc tiệc tối.\n\nXuất xứ: Pháp (Thương hiệu Chanel).', 'EDP', 'MEN', 100.00, 4200000.00, 3990000.00, 14, '/images/products/chanel-bleu-de-chanel.svg', 'Chanh vàng, Bưởi, Bạc hà, Tiêu hồng', 'Gừng, Nhục đậu khấu, Hoa nhài', 'Gỗ đàn hương, Gỗ tuyết tùng, Hổ phách, Hương trầm', 'Woody Aromatic (Gỗ Thơm)', 9.0, 'STRONG', 'Đi làm, gặp gỡ đối tác, dự tiệc', 22, 50, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(7, 1, 2, 'Chanel Chance Eau Tendre 100ml', 'chanel-chance-eau-tendre-100ml', 'CH-CHT-100', 'Phong cách & mùi hương: Chanel Chance Eau Tendre mang đến cảm giác tươi trẻ, ngọt dịu và đầy lạc quan thuộc nhóm hương Hoa cỏ Trái cây (Floral Fruity). Mùi hương trong veo, mềm mại như làn gió xuân.\n\nTầng hương chi tiết:\n• Hương đầu: Quả bưởi và quả mộc qua tươi mát, chua ngọt nhẹ nhàng đầy sức sống.\n• Hương giữa: Hoa nhài tinh khiết hòa quyện cùng hoa lục bình (hyacinth) thanh thoát.\n• Hương cuối: Xạ hương trắng, hoa diên vĩ, gỗ tuyết tùng và hổ phách tạo dư vị êm dịu, lưu hương khoảng 6 giờ.\n\nHương liệu chính: Chiết xuất bưởi, quả mộc qua, hoa nhài, hoa lục bình, xạ hương trắng và gỗ tuyết tùng.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–40 tuổi yêu thích mùi hương nhẹ nhàng, dễ thương và dễ dùng. Phù hợp đi học, đi làm hằng ngày, dạo phố hoặc hẹn hò ban ngày.\n\nXuất xứ: Pháp (Thương hiệu Chanel).', 'EDT', 'WOMEN', 100.00, 3900000.00, NULL, 8, '/images/products/chanel-chance-eau-tendre.svg', 'Bưởi, Quả mộc qua', 'Hoa nhài, Hoa lục bình, Hoa hồng', 'Xạ hương trắng, Diên vĩ, Gỗ tuyết tùng', 'Floral Fruity (Hoa cỏ Trái cây)', 6.0, 'MODERATE', 'Hằng ngày, đi học, hẹn hò', 18, 40, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(8, 2, 1, 'Dior Sauvage Elixir 60ml', 'dior-sauvage-elixir-60ml', 'DI-SV-EL-60', 'Phong cách & mùi hương: Dior Sauvage Elixir là phiên bản đậm đặc (Parfum/Elixir) đầy quyền lực, cay ấm và cực kỳ sang trọng thuộc nhóm hương Gỗ Cay nồng (Spicy Woody). Mùi hương có độ tỏa mạnh và bám da rất ấn tượng.\n\nTầng hương chi tiết:\n• Hương đầu: Quế, nhục đậu khấu, bạch đậu khấu và bưởi tươi tạo mở đầu nồng ấm, bùng nổ.\n• Hương giữa: Hoa oải hương (lavender) được tinh lọc đặc biệt tạo sự mượt mà, sâu lắng.\n• Hương cuối: Cam thảo, gỗ đàn hương, hổ phách, hoắc hương và cỏ hương bài Haiti lưu hương vượt trội lên đến 12 giờ.\n\nHương liệu chính: Quế, bạch đậu khấu, nhục đậu khấu, hoa oải hương cô đặc, gỗ đàn hương, hoắc hương và hổ phách.\n\nPhù hợp với ai: Dành cho nam giới trưởng thành từ 25–55 tuổi thích mùi hương mạnh mẽ, khác biệt và đẳng cấp. Lý tưởng cho buổi tối, dự tiệc, sự kiện quan trọng hoặc thời tiết mát/lạnh.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'PARFUM', 'MEN', 60.00, 4500000.00, 4290000.00, 7, '/images/products/dior-sauvage-elixir.svg', 'Quế, Nhục đậu khấu, Bạch đậu khấu, Bưởi', 'Hoa oải hương', 'Cam thảo, Gỗ đàn hương, Hổ phách, Hoắc hương', 'Spicy Woody (Gỗ Cay nồng)', 12.0, 'VERY_STRONG', 'Buổi tối, dự tiệc, mùa lạnh', 25, 55, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(9, 2, 2, 'Dior J adore EDP 100ml', 'dior-jadore-edp-100ml', 'DI-JAD-100', 'Phong cách & mùi hương: Dior J\'adore EDP là bản giao hưởng của những loài hoa quý, tôn vinh vẻ đẹp nữ tính, sang trọng và quý phái thuộc nhóm hương Hoa cỏ (Floral). Mùi hương mềm mại, rực rỡ và đầy sức hút.\n\nTầng hương chi tiết:\n• Hương đầu: Hoa ngọc lan tây (ylang-ylang), lê, đào và cam bergamot mở ra nét ngọt ngào tươi sáng.\n• Hương giữa: Hoa nhài Sambac, hoa hồng Damask, hoa lan nam phi và hoa huệ trắng hòa quyện đầy quyến rũ.\n• Hương cuối: Xạ hương, vani, gỗ tuyết tùng và mâm xôi đen giúp hương thơm bền bỉ khoảng 8 giờ.\n\nHương liệu chính: Tinh dầu ngọc lan tây, hoa hồng Damask, hoa nhài Sambac, hoa huệ trắng, xạ hương và vani.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–50 tuổi yêu vẻ đẹp kiêu sa, thanh lịch và nữ tính. Phù hợp dự sự kiện, đám cưới, hẹn hò lãng mạn và các buổi tiệc sang trọng.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'EDP', 'WOMEN', 100.00, 4100000.00, 3890000.00, 11, '/images/products/dior-jadore.svg', 'Ngọc lan tây, Quả lê, Cam bergamot, Đào', 'Hoa nhài Sambac, Hoa hồng Damask, Hoa huệ', 'Xạ hương, Vani, Gỗ tuyết tùng', 'Floral (Hoa cỏ)', 8.0, 'STRONG', 'Sự kiện, hẹn hò, dự tiệc', 22, 50, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(10, 3, 1, 'Versace Eros EDT 100ml', 'versace-eros-edt-100ml', 'VE-ER-100', 'Phong cách & mùi hương: Versace Eros EDT mang năng lượng bùng nổ, ngọt ấm và đầy lôi cuốn thuộc nhóm hương Ngọt Tươi mát (Fresh Sweet). Mùi hương nổi bật, dễ nhận diện và đặc biệt thu hút trong không gian tiệc tùng.\n\nTầng hương chi tiết:\n• Hương đầu: Bạc hà mát lạnh, táo xanh giòn ngọt và chanh vàng Ý tạo ấn tượng sảng khoái tức thì.\n• Hương giữa: Đậu tonka, phân tử ambroxan và hoa phong lữ mang nét ngọt ấm nam tính.\n• Hương cuối: Vani Madagascar, gỗ tuyết tùng Virginia, cỏ hương bài và rêu sồi lưu hương khoảng 7 giờ.\n\nHương liệu chính: Bạc hà, táo xanh, chanh vàng Ý, đậu tonka, hoa phong lữ, vani Madagascar và gỗ tuyết tùng.\n\nPhù hợp với ai: Dành cho nam giới từ 18–40 tuổi trẻ trung, tự tin và thích trở thành tâm điểm. Rất phù hợp khi đi chơi, hẹn hò buổi tối, tiệc tùng hoặc thời tiết mát.\n\nXuất xứ: Ý (Thương hiệu Versace).', 'EDT', 'MEN', 100.00, 2600000.00, 2390000.00, 18, '/images/products/versace-eros.svg', 'Bạc hà, Táo xanh, Chanh vàng', 'Đậu tonka, Ambroxan, Hoa phong lữ', 'Vani Madagascar, Gỗ tuyết tùng, Cỏ hương bài', 'Fresh Sweet (Ngọt Tươi mát)', 7.0, 'STRONG', 'Đi chơi, hẹn hò, tiệc tối', 18, 40, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(11, 3, 2, 'Versace Bright Crystal 90ml', 'versace-bright-crystal-90ml', 'VE-BC-90', 'Phong cách & mùi hương: Versace Bright Crystal mang nét đẹp trong trẻo, nhẹ nhàng và đầy nữ tính thuộc nhóm hương Hoa cỏ Trái cây (Floral Fruity). Hương thơm mát dịu, dễ chịu, phù hợp cả trong thời tiết nóng.\n\nTầng hương chi tiết:\n• Hương đầu: Quả yuzu tươi mát, quả lựu mọng nước và hương băng đá trong lành.\n• Hương giữa: Hoa sen, hoa mẫu đơn và hoa mộc lan mang lại nét dịu dàng, thanh khiết.\n• Hương cuối: Xạ hương, gỗ gụ (mahogany) và hổ phách nhẹ giúp lưu hương tự nhiên khoảng 5 giờ.\n\nHương liệu chính: Quả yuzu, lựu đỏ, hoa sen, hoa mẫu đơn, hoa mộc lan, xạ hương và gỗ gụ.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–38 tuổi yêu phong cách thanh thuần, nhẹ nhàng và dễ sử dụng. Phù hợp đi học, đi làm hằng ngày, dạo phố hoặc mùa hè.\n\nXuất xứ: Ý (Thương hiệu Versace).', 'EDT', 'WOMEN', 90.00, 2100000.00, NULL, 13, '/images/products/versace-bright-crystal.svg', 'Quả yuzu, Quả lựu, Hương nước mát', 'Hoa sen, Hoa mẫu đơn, Hoa mộc lan', 'Xạ hương, Gỗ gụ, Hổ phách', 'Floral Fruity (Hoa cỏ Trái cây)', 5.0, 'MODERATE', 'Hằng ngày, đi học, mùa hè', 18, 38, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(12, 4, 2, 'Gucci Guilty Pour Femme 90ml', 'gucci-guilty-pour-femme-90ml', 'GU-GPF-90', 'Phong cách & mùi hương: Gucci Guilty Pour Femme mang tinh thần hiện đại, quyến rũ và có chiều sâu thuộc nhóm hương Hoa cỏ Hổ phách (Floral Amber). Mùi hương ấm áp, cá tính và đầy tự tin.\n\nTầng hương chi tiết:\n• Hương đầu: Tiêu hồng cay nhẹ, quýt mandora và cam bergamot tạo mở đầu sắc nét, sống động.\n• Hương giữa: Hoa tử đinh hương (lilac), hoa hồng, hoa phong lữ và hoa violet nở rộ ngọt ngào.\n• Hương cuối: Hoắc hương (patchouli) và hổ phách ấm nồng lưu hương bền bỉ khoảng 7 giờ.\n\nHương liệu chính: Tiêu hồng, quýt mandora, hoa tử đinh hương, hoa hồng, hoắc hương và nhựa hổ phách.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–45 tuổi theo đuổi phong cách quyến rũ, tự do và cá tính. Rất hợp cho buổi tối, hẹn hò, tiệc nhẹ hoặc những ngày se lạnh.\n\nXuất xứ: Ý (Thương hiệu Gucci).', 'EDP', 'WOMEN', 90.00, 3500000.00, 3290000.00, 6, '/images/products/gucci-guilty-pour-femme.svg', 'Tiêu hồng, Quýt mandora, Cam bergamot', 'Hoa tử đinh hương, Hoa hồng, Hoa violet', 'Hổ phách, Hoắc hương', 'Floral Amber (Hoa cỏ Hổ phách)', 7.0, 'STRONG', 'Hẹn hò, buổi tối, tiệc nhẹ', 22, 45, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(13, 4, 3, 'Gucci Memoire d une Odeur 60ml', 'gucci-memoire-odeur-60ml', 'GU-MDO-60', 'Phong cách & mùi hương: Gucci Mémoire d\'une Odeur là mùi hương unisex độc đáo thuộc nhóm Thảo mộc Gỗ (Herbal Woody). Thay vì ngọt nồng, chai nước hoa mang nét thư thái, hoài niệm và gần gũi với thiên nhiên.\n\nTầng hương chi tiết:\n• Hương đầu: Hoa cúc La Mã (Roman chamomile) và hạnh nhân đắng mang cảm giác dịu êm, tinh tế.\n• Hương giữa: Hoa nhài san hô Ấn Độ và xạ hương nhẹ tạo nên nét mềm mại rất riêng.\n• Hương cuối: Gỗ đàn hương, gỗ tuyết tùng và vani dịu nhẹ lưu hương khoảng 6 giờ.\n\nHương liệu chính: Hoa cúc La Mã, hạnh nhân đắng, hoa nhài san hô Ấn Độ, gỗ đàn hương, tuyết tùng và vani.\n\nPhù hợp với ai: Phù hợp cho cả nam và nữ (Unisex) từ 20–50 tuổi yêu thích phong cách tối giản, nghệ thuật và yên bình. Thích hợp dùng hằng ngày, đọc sách, làm việc hoặc thư giãn.\n\nXuất xứ: Ý (Thương hiệu Gucci).', 'EDP', 'UNISEX', 60.00, 2800000.00, NULL, 5, '/images/products/gucci-memoire.svg', 'Hoa cúc La Mã, Hạnh nhân đắng', 'Hoa nhài san hô Ấn Độ, Xạ hương', 'Gỗ đàn hương, Gỗ tuyết tùng, Vani', 'Herbal Woody (Thảo mộc Gỗ)', 6.0, 'MODERATE', 'Hằng ngày, làm việc, thư giãn', 20, 50, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(14, 5, 1, 'YSL Y Eau de Parfum 100ml', 'ysl-y-edp-100ml', 'YSL-Y-100', 'Phong cách & mùi hương: YSL Y Eau de Parfum là dòng nước hoa nam hiện đại, chỉn chu và tràn đầy năng lượng thuộc nhóm hương Tươi mát Gỗ (Fresh Woody). Hương thơm vừa trẻ trung, sạch sẽ lại vừa có chiều sâu ngọt ấm cuốn hút.\n\nTầng hương chi tiết:\n• Hương đầu: Táo xanh, gừng và cam bergamot tạo mở đầu bừng sáng, năng động.\n• Hương giữa: Cây xô thơm (sage), quả bách xù và hoa phong lữ mang nét nam tính sắc sảo.\n• Hương cuối: Gỗ hổ phách (amberwood), đậu tonka, gỗ tuyết tùng, cỏ hương bài và hương trầm lưu hương khoảng 8 giờ.\n\nHương liệu chính: Táo xanh, gừng, cam bergamot, xô thơm, quả bách xù, gỗ tuyết tùng và đậu tonka.\n\nPhù hợp với ai: Dành cho nam giới từ 20–45 tuổi theo đuổi phong cách hiện đại, năng động và thành đạt. Cực kỳ đa dụng cho đi làm, gặp khách hàng, gặp bạn bè và hẹn hò.\n\nXuất xứ: Pháp (Thương hiệu Yves Saint Laurent).', 'EDP', 'MEN', 100.00, 3500000.00, 3290000.00, 16, '/images/products/ysl-y-edp.svg', 'Táo xanh, Gừng, Cam bergamot', 'Xô thơm, Quả bách xù, Hoa phong lữ', 'Gỗ tuyết tùng, Đậu tonka, Cỏ hương bài, Gỗ hổ phách', 'Fresh Woody (Tươi mát Gỗ)', 8.0, 'STRONG', 'Đi làm, gặp bạn bè, hẹn hò', 20, 45, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(15, 5, 2, 'YSL Black Opium 90ml', 'ysl-black-opium-90ml', 'YSL-BO-90', 'Phong cách & mùi hương: YSL Black Opium là biểu tượng của sự gợi cảm, táo bạo và gây nghiện thuộc nhóm hương Ngọt Ẩm thực (Sweet Gourmand). Sự hòa quyện giữa cà phê rang và vani ngọt ấm tạo sức hút đặc biệt về đêm.\n\nTầng hương chi tiết:\n• Hương đầu: Quả lê, tiêu hồng và hoa cam mở đầu ngọt ngào pha chút cay nhẹ cuốn hút.\n• Hương giữa: Cà phê rang đậm đà hòa quyện hoa nhài, hạnh nhân đắng và cam thảo.\n• Hương cuối: Vani, hoắc hương, gỗ tuyết tùng và gỗ cashmere lưu hương bền bỉ khoảng 8 giờ.\n\nHương liệu chính: Hạt cà phê rang, vani ngọt, hoa cam, hoa nhài, tiêu hồng, hoắc hương và gỗ tuyết tùng.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–45 tuổi yêu phong cách quyến rũ, bí ẩn và nổi bật. Lý tưởng cho buổi tối, hẹn hò, đi tiệc hoặc thời tiết mát/lạnh.\n\nXuất xứ: Pháp (Thương hiệu Yves Saint Laurent).', 'EDP', 'WOMEN', 90.00, 3800000.00, 3590000.00, 8, '/images/products/ysl-black-opium.svg', 'Quả lê, Tiêu hồng, Hoa cam', 'Cà phê, Hoa nhài, Hạnh nhân đắng', 'Vani, Hoắc hương, Gỗ tuyết tùng, Gỗ cashmere', 'Sweet Gourmand (Ngọt Ẩm thực)', 8.0, 'STRONG', 'Buổi tối, hẹn hò, dự tiệc', 22, 45, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(16, 1, 4, 'Chanel Coco Mademoiselle Mini 5ml', 'chanel-coco-mademoiselle-mini-5ml', 'CH-CM-5', 'Phong cách & mùi hương: Phiên bản mini 5ml giữ nguyên mùi hương sang trọng, nữ tính hiện đại của Chanel Coco Mademoiselle EDP thuộc nhóm hương Hoa cỏ Gỗ (Floral Woody). Thiết kế nhỏ gọn rất tiện bỏ túi hoặc dùng thử trước khi mua chai lớn.\n\nTầng hương chi tiết:\n• Hương đầu: Cam ngọt, cam bergamot và bưởi tươi mát rạng rỡ.\n• Hương giữa: Hoa hồng, hoa nhài và quả vải mang nét mềm mại, quý phái.\n• Hương cuối: Hổ phách, hoắc hương, đậu tonka và vani ấm áp, lưu hương khoảng 8 giờ.\n\nHương liệu chính: Tinh dầu cam quýt, hoa hồng, hoa nhài, hoắc hương, hổ phách và đậu tonka.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–50 tuổi muốn trải nghiệm dòng nước hoa kinh điển của Chanel hoặc cần chai nhỏ tiện mang theo khi đi du lịch, công tác, dự tiệc.\n\nXuất xứ: Pháp (Thương hiệu Chanel).', 'EDP', 'WOMEN', 5.00, 450000.00, NULL, 30, '/images/products/chanel-coco-mademoiselle-mini.svg', 'Cam ngọt, Cam bergamot, Bưởi', 'Hoa hồng, Hoa nhài, Quả vải', 'Hổ phách, Hoắc hương, Đậu tonka, Vani', 'Floral Woody (Hoa cỏ Gỗ)', 8.0, 'MODERATE', 'Du lịch, dùng thử, bỏ túi hằng ngày', 18, 50, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(17, 2, 4, 'Dior Sauvage Mini 10ml', 'dior-sauvage-mini-10ml', 'DI-SV-10', 'Phong cách & mùi hương: Phiên bản mini 10ml tiện lợi mang trọn nét tươi mát, nam tính và phóng khoáng của Dior Sauvage EDT thuộc nhóm hương Tươi mát Gỗ (Fresh Woody). Thích hợp để dùng thử hoặc mang theo mọi lúc mọi nơi.\n\nTầng hương chi tiết:\n• Hương đầu: Cam bergamot Calabria tươi sáng kết hợp tiêu đen cay nhẹ.\n• Hương giữa: Tiêu Tứ Xuyên, hoa oải hương (lavender) và cỏ hương bài đầy nam tính.\n• Hương cuối: Ambroxan và gỗ tuyết tùng cho độ bám hương tốt khoảng 7 giờ.\n\nHương liệu chính: Cam bergamot vùng Calabria, tiêu đen, hoa oải hương, ambroxan và gỗ tuyết tùng.\n\nPhù hợp với ai: Dành cho nam giới từ 18–50 tuổi cần một chai nước hoa nhỏ gọn để đi du lịch, công tác hoặc trải nghiệm mùi hương trước khi chọn bản fullsize 100ml.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'EDT', 'MEN', 10.00, 650000.00, NULL, 24, '/images/products/dior-sauvage-mini.svg', 'Cam bergamot, Tiêu đen', 'Tiêu Tứ Xuyên, Hoa oải hương, Cỏ hương bài', 'Ambroxan, Gỗ tuyết tùng, Nhựa labdanum', 'Fresh Woody (Tươi mát Gỗ)', 7.0, 'MODERATE', 'Du lịch, dùng thử, công tác', 18, 50, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(18, 3, 3, 'Versace Eros Flame 100ml', 'versace-eros-flame-100ml', 'VE-EF-100', 'Phong cách & mùi hương: Versace Eros Flame nồng độ EDP mang năng lượng rực lửa, đối lập đầy cuốn hút giữa cam chanh tươi sáng, tiêu cay nồng và gỗ vani ấm áp, thuộc nhóm hương Gỗ Cay nồng (Spicy Woody).\n\nTầng hương chi tiết:\n• Hương đầu: Quýt Ý, chanh vàng, cam đắng và tiêu đen Madagascar hòa cùng hương thảo.\n• Hương giữa: Hoa hồng, hoa phong lữ và gỗ tiêu tạo nét cay ấm sang trọng.\n• Hương cuối: Vani, đậu tonka, gỗ tuyết tùng Texas, gỗ đàn hương và hoắc hương lưu hương khoảng 8 giờ.\n\nHương liệu chính: Cam quýt Ý, tiêu đen Madagascar, hương thảo, hoa hồng, vani, đậu tonka và gỗ tuyết tùng.\n\nPhù hợp với ai: Phù hợp cho người dùng từ 20–48 tuổi (thiết kế unisex trong cửa hàng) yêu thích mùi hương nồng ấm, mạnh mẽ và nổi bật. Tuyệt vời cho buổi tối, mùa mát và các buổi hẹn hò.\n\nXuất xứ: Ý (Thương hiệu Versace).', 'EDP', 'UNISEX', 100.00, 2900000.00, NULL, 4, '/images/products/versace-eros-flame.svg', 'Chanh vàng, Quýt Ý, Tiêu đen, Hương thảo', 'Hoa hồng, Hoa phong lữ, Gỗ tiêu', 'Vani, Đậu tonka, Gỗ tuyết tùng, Gỗ đàn hương', 'Spicy Woody (Gỗ Cay nồng)', 8.0, 'STRONG', 'Buổi tối, mùa mát, hẹn hò', 20, 48, 0, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(19, 4, 1, 'Gucci Guilty Pour Homme 90ml', 'gucci-guilty-pour-homme-90ml', 'GU-GPH-90', 'Phong cách & mùi hương: Gucci Guilty Pour Homme EDT là lựa chọn lịch lãm, hiện đại và dễ dùng thuộc nhóm hương Gỗ Thơm (Woody Aromatic). Mùi hương tinh tế, sạch sẽ, không quá gắt nên rất phù hợp sử dụng thường xuyên.\n\nTầng hương chi tiết:\n• Hương đầu: Chanh vàng Amalfi và hoa oải hương (lavender) mang cảm giác thanh lịch, sảng khoái.\n• Hương giữa: Hoa cam châu Phi tươi sáng giúp mùi hương mềm mại và cuốn hút hơn.\n• Hương cuối: Gỗ tuyết tùng Virginia, hoắc hương (patchouli) và vani nhẹ lưu hương khoảng 6 giờ.\n\nHương liệu chính: Chanh vàng Amalfi, hoa oải hương, hoa cam, gỗ tuyết tùng Virginia, hoắc hương và vani.\n\nPhù hợp với ai: Dành cho nam giới từ 20–45 tuổi yêu thích sự chỉn chu, nam tính nhưng vẫn nhẹ nhàng và tinh tế. Phù hợp dùng hằng ngày, đi làm văn phòng và gặp gỡ bạn bè.\n\nXuất xứ: Ý (Thương hiệu Gucci).', 'EDT', 'MEN', 90.00, 2700000.00, NULL, 0, '/images/products/gucci-guilty-pour-homme.svg', 'Chanh vàng Amalfi, Hoa oải hương', 'Hoa cam châu Phi', 'Gỗ tuyết tùng, Hoắc hương, Vani', 'Woody Aromatic (Gỗ Thơm)', 6.0, 'MODERATE', 'Hằng ngày, đi làm, gặp gỡ', 20, 45, 0, 'OUT_OF_STOCK', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(20, 5, 3, 'YSL Tuxedo 75ml', 'ysl-tuxedo-75ml', 'YSL-TUX-75', 'Phong cách & mùi hương: YSL Tuxedo thuộc dòng nước hoa cao cấp Le Vestiaire des Parfums, mang vẻ đẹp sang trọng, bí ẩn và đầy quyền lực thuộc nhóm hương Chypre Gỗ (Chypre Woody). Mùi hương đậm chất thời trang cao cấp và rất đẳng cấp.\n\nTầng hương chi tiết:\n• Hương đầu: Tiêu đen, lá violet và hạt rau mùi (coriander) tạo mở đầu sắc sảo, thanh lịch.\n• Hương giữa: Hoa hồng, hoa linh lan (lily of the valley) và tiêu đen hòa quyện mềm mại mà đầy cá tính.\n• Hương cuối: Hoắc hương (patchouli), long diên hương (ambergris) và vani Bourbon lưu hương ấn tượng khoảng 10 giờ.\n\nHương liệu chính: Hoắc hương tinh tuyển, long diên hương, tiêu đen, lá violet, hạt rau mùi, hoa hồng và vani Bourbon.\n\nPhù hợp với ai: Dành cho cả nam và nữ (Unisex) từ 25–55 tuổi yêu thích mùi hương cao cấp, khác biệt và tinh tế. Lý tưởng cho sự kiện quan trọng, tiệc tối sang trọng và thời tiết mát/lạnh.\n\nXuất xứ: Pháp (Thương hiệu Yves Saint Laurent).', 'PARFUM', 'UNISEX', 75.00, 6200000.00, NULL, 3, '/images/products/ysl-tuxedo.svg', 'Tiêu đen, Lá violet, Hạt rau mùi', 'Hoa hồng, Hoa linh lan, Gia vị', 'Hoắc hương, Long diên hương, Hổ phách, Vani Bourbon', 'Chypre Woody (Chypre Gỗ)', 10.0, 'VERY_STRONG', 'Sự kiện, tiệc tối, mùa lạnh', 25, 55, 1, 'ACTIVE', '2026-10-27 18:53:21', '2026-12-20 10:43:06'),
(41, 6, 3, 'Tom Ford Oud Wood 50ml', 'tom-ford-oud-wood-50ml', 'TF-OW-50', 'Phong cách & mùi hương: Tom Ford Oud Wood là kiệt tác gỗ trầm hương tinh tế, trầm ấm và sang trọng bậc nhất thuộc nhóm hương Gỗ Phương Đông (Oriental Woody).\n\nTầng hương chi tiết:\n• Hương đầu: Gỗ cẩm lai, bạch đậu khấu và tiêu Tứ Xuyên tạo nét mở đầu ấm áp, bí ẩn.\n• Hương giữa: Trầm hương (oud) quý hiếm hòa quyện gỗ đàn hương và cỏ hương bài mềm mại.\n• Hương cuối: Đậu tonka, vani và hổ phách tạo dư vị êm mượt, lưu hương khoảng 9 giờ.\n\nHương liệu chính: Gỗ trầm hương, gỗ cẩm lai, bạch đậu khấu, gỗ đàn hương, đậu tonka và hổ phách.\n\nPhù hợp với ai: Dành cho cả nam và nữ (Unisex) từ 25–55 tuổi yêu thích phong cách đẳng cấp, chững chạc và tinh tế. Rất phù hợp dự tiệc tối, gặp đối tác và mùa thu đông.\n\nXuất xứ: Mỹ (Thương hiệu Tom Ford).', 'EDP', 'UNISEX', 50.00, 6500000.00, 6190000.00, 10, '/images/products/tom-ford-oud-wood.svg', 'Gỗ cẩm lai, Bạch đậu khấu, Tiêu Tứ Xuyên', 'Trầm hương (Oud), Gỗ đàn hương, Cỏ hương bài', 'Đậu tonka, Vani, Hổ phách', 'Oriental Woody (Gỗ Phương Đông)', 9.0, 'STRONG', 'Buổi tối, gặp đối tác, mùa thu đông', 25, 55, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(42, 6, 3, 'Tom Ford Black Orchid 100ml', 'tom-ford-black-orchid-100ml', 'TF-BO-100', 'Phong cách & mùi hương: Tom Ford Black Orchid đậm đà, gợi cảm và đầy mê hoặc thuộc nhóm hương Hoa cỏ Hổ phách (Amber Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Nấm truffle đen, nho đen, ngọc lan tây và cam bergamot.\n• Hương giữa: Hoa phong lan đen, gia vị ấm, hoa sen và trái cây chín mọng.\n• Hương cuối: Sô cô la đen, hoắc hương, vani, trầm hương và gỗ đàn hương lưu hương khoảng 10 giờ.\n\nHương liệu chính: Hoa phong lan đen, nấm truffle, sô cô la đen, hoắc hương, trầm hương và vani.\n\nPhù hợp với ai: Phù hợp nam và nữ (Unisex) từ 25–50 tuổi cá tính mạnh, thích nổi bật trong tiệc tối, sự kiện đặc biệt và mùa lạnh.\n\nXuất xứ: Mỹ (Thương hiệu Tom Ford).', 'EDP', 'UNISEX', 100.00, 4800000.00, 4490000.00, 7, '/images/products/tom-ford-black-orchid.svg', 'Nấm truffle đen, Nho đen, Ngọc lan tây', 'Phong lan đen, Gia vị ấm, Hoa sen', 'Sô cô la đen, Hoắc hương, Vani, Trầm hương', 'Amber Floral (Hoa cỏ Hổ phách)', 10.0, 'VERY_STRONG', 'Tiệc tối, sự kiện, mùa lạnh', 25, 50, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(43, 6, 3, 'Tom Ford Lost Cherry 50ml', 'tom-ford-lost-cherry-50ml', 'TF-LC-50', 'Phong cách & mùi hương: Tom Ford Lost Cherry ngọt ngào quyến rũ, sang trọng và gây thương nhớ thuộc nhóm hương Ngọt Phương Đông (Oriental Gourmand).\n\nTầng hương chi tiết:\n• Hương đầu: Anh đào đen, rượu mùi anh đào và hạnh nhân đắng.\n• Hương giữa: Anh đào chua, mận chín, hoa hồng Thổ Nhĩ Kỳ và hoa nhài Sambac.\n• Hương cuối: Đậu tonka, nhựa Peru, gỗ đàn hương, quế và gỗ tuyết tùng lưu hương khoảng 8 giờ.\n\nHương liệu chính: Quả anh đào đen, hạnh nhân đắng, hoa hồng Thổ Nhĩ Kỳ, đậu tonka và gỗ đàn hương.\n\nPhù hợp với ai: Phù hợp unisex (thiên nữ nhẹ) từ 22–45 tuổi thích mùi ngọt sang, hẹn hò lãng mạn và dự tiệc tối.\n\nXuất xứ: Mỹ (Thương hiệu Tom Ford).', 'EDP', 'UNISEX', 50.00, 7200000.00, 6890000.00, 6, '/images/products/tom-ford-lost-cherry.svg', 'Anh đào đen, Rượu anh đào, Hạnh nhân đắng', 'Anh đào chua, Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài', 'Đậu tonka, Gỗ đàn hương, Quế, Tuyết tùng', 'Oriental Gourmand (Ngọt Phương Đông)', 8.0, 'STRONG', 'Hẹn hò, tiệc tối, mùa mát', 22, 45, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(44, 6, 1, 'Tom Ford Ombré Leather 100ml', 'tom-ford-ombre-leather-100ml', 'TF-OL-100', 'Phong cách & mùi hương: Tom Ford Ombré Leather mạnh mẽ, nam tính và đầy phóng khoáng thuộc nhóm hương Da thuộc (Leather).\n\nTầng hương chi tiết:\n• Hương đầu: Bạch đậu khấu cay ấm tạo ấn tượng sâu sắc ngay lần xịt đầu.\n• Hương giữa: Da thuộc đen cao cấp hòa quyện hoa nhài Sambac tinh tế.\n• Hương cuối: Hổ phách, rêu sồi và hoắc hương mang lại chiều sâu, lưu hương khoảng 10 giờ.\n\nHương liệu chính: Bạch đậu khấu, da thuộc đen, hoa nhài Sambac, hổ phách và hoắc hương.\n\nPhù hợp với ai: Dành cho nam giới (và nữ cá tính) từ 24–50 tuổi theo phong cách lịch lãm, bụi bặm sang trọng. Hợp đi chơi tối, mùa thu đông.\n\nXuất xứ: Mỹ (Thương hiệu Tom Ford).', 'EDP', 'MEN', 100.00, 4400000.00, NULL, 9, '/images/products/tom-ford-ombre-leather.svg', 'Bạch đậu khấu', 'Da thuộc đen, Hoa nhài Sambac', 'Hổ phách, Rêu sồi, Hoắc hương', 'Leather (Da thuộc)', 10.0, 'STRONG', 'Buổi tối, mùa lạnh, sự kiện', 24, 50, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(45, 7, 2, 'Jo Malone English Pear & Freesia 100ml', 'jo-malone-english-pear-freesia-100ml', 'JM-EPF-100', 'Phong cách & mùi hương: Jo Malone English Pear & Freesia thanh thoát, tinh khôi và ngọt dịu tự nhiên thuộc nhóm hương Hoa cỏ Trái cây (Floral Fruity).\n\nTầng hương chi tiết:\n• Hương đầu: Quả lê chín mọng nước và dưa lưới tươi mát.\n• Hương giữa: Hoa lan Nam Phi (freesia) trắng và hoa hồng thanh khiết.\n• Hương cuối: Xạ hương, hoắc hương, đại hoàng và hổ phách nhẹ lưu hương khoảng 5 giờ.\n\nHương liệu chính: Lê King William, hoa lan Nam Phi, hoa hồng trắng, xạ hương và hoắc hương.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–45 tuổi yêu thích vẻ đẹp nhẹ nhàng, trang nhã. Rất hợp đi làm, đi học, dạo phố và mùa xuân hè.\n\nXuất xứ: Anh Quốc (Thương hiệu Jo Malone London).', 'EDC', 'WOMEN', 100.00, 3800000.00, 3590000.00, 15, '/images/products/jo-malone-english-pear.svg', 'Quả lê chín, Dưa lưới', 'Hoa lan Nam Phi, Hoa hồng trắng', 'Xạ hương, Hoắc hương, Hổ phách', 'Floral Fruity (Hoa cỏ Trái cây)', 5.0, 'MODERATE', 'Hằng ngày, đi làm, dạo phố', 18, 45, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(46, 7, 3, 'Jo Malone Wood Sage & Sea Salt 100ml', 'jo-malone-wood-sage-sea-salt-100ml', 'JM-WSS-100', 'Phong cách & mùi hương: Jo Malone Wood Sage & Sea Salt mang hơi thở gió biển mát lành, tối giản và thư thái thuộc nhóm hương Thảo mộc Biển (Aromatic Aquatic).\n\nTầng hương chi tiết:\n• Hương đầu: Muối biển khoáng chất và hạt vông vang (ambrette).\n• Hương giữa: Cây xô thơm (sage) thanh mát pha chút thảo mộc.\n• Hương cuối: Bưởi nhẹ và tảo biển tạo dư vị sạch sẽ, lưu hương khoảng 5 giờ.\n\nHương liệu chính: Muối biển, cây xô thơm, hạt ambrette, bưởi tươi và hương gỗ khoáng.\n\nPhù hợp với ai: Phù hợp cả nam và nữ (Unisex) từ 18–50 tuổi thích phong cách tối giản, sạch sẽ, không ngọt gắt. Tuyệt vời dùng hằng ngày và mùa hè.\n\nXuất xứ: Anh Quốc (Thương hiệu Jo Malone London).', 'EDC', 'UNISEX', 100.00, 3900000.00, NULL, 12, '/images/products/jo-malone-wood-sage.svg', 'Muối biển, Hạt ambrette', 'Cây xô thơm (Sage)', 'Gỗ khoáng, Bưởi tươi, Tảo biển', 'Aromatic Aquatic (Thảo mộc Biển)', 5.0, 'LIGHT', 'Hằng ngày, mùa hè, du lịch', 18, 50, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(47, 7, 2, 'Jo Malone Peony & Blush Suede 50ml', 'jo-malone-peony-blush-suede-50ml', 'JM-PBS-50', 'Phong cách & mùi hương: Jo Malone Peony & Blush Suede mềm mại, tiểu thư và lãng mạn thuộc nhóm hương Hoa cỏ (Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Táo đỏ giòn ngọt đầy tươi tắn.\n• Hương giữa: Hoa mẫu đơn nở rộ, hoa hồng, hoa nhài và cẩm chướng.\n• Hương cuối: Da lộn (suede) mịn màng mang lại sự sang trọng, lưu hương khoảng 6 giờ.\n\nHương liệu chính: Táo đỏ, hoa mẫu đơn, hoa hồng, hoa nhài và da lộn mềm.\n\nPhù hợp với ai: Dành cho phái nữ từ 20–42 tuổi yêu nét đẹp duyên dáng, ngọt nhẹ và tinh tế. Phù hợp đi làm, dự tiệc nhẹ, hẹn hò ban ngày.\n\nXuất xứ: Anh Quốc (Thương hiệu Jo Malone London).', 'EDC', 'WOMEN', 50.00, 2650000.00, 2490000.00, 11, '/images/products/jo-malone-peony-blush.svg', 'Táo đỏ', 'Hoa mẫu đơn, Hoa hồng, Hoa nhài', 'Da lộn (Suede)', 'Floral (Hoa cỏ)', 6.0, 'MODERATE', 'Hẹn hò, tiệc nhẹ, đi làm', 20, 42, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(48, 7, 4, 'Jo Malone English Pear Mini 9ml', 'jo-malone-english-pear-mini-9ml', 'JM-EPF-9', 'Phong cách & mùi hương: Phiên bản mini 9ml tiện lợi mang trọn nét thanh khiết, dịu dàng của English Pear & Freesia, rất thích hợp bỏ túi hoặc làm quà tặng.\n\nTầng hương chi tiết:\n• Hương đầu: Quả lê chín mọng nước tươi mát.\n• Hương giữa: Hoa lan Nam Phi trắng thanh thoát.\n• Hương cuối: Xạ hương và hoắc hương nhẹ nhàng, lưu hương khoảng 5 giờ.\n\nHương liệu chính: Lê King William, hoa lan Nam Phi, xạ hương và hoắc hương.\n\nPhù hợp với ai: Phái nữ từ 18–50 tuổi muốn dùng thử mùi hương Anh Quốc trước khi mua chai lớn hoặc mang theo khi du lịch, công tác.\n\nXuất xứ: Anh Quốc (Thương hiệu Jo Malone London).', 'EDC', 'WOMEN', 9.00, 590000.00, NULL, 25, '/images/products/jo-malone-mini-set.svg', 'Quả lê chín', 'Hoa lan Nam Phi, Hoa hồng trắng', 'Xạ hương, Hoắc hương', 'Floral Fruity (Hoa cỏ Trái cây)', 5.0, 'LIGHT', 'Du lịch, dùng thử, bỏ túi', 18, 50, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(49, 8, 1, 'Armani Acqua di Giò Profondo 100ml', 'armani-acqua-di-gio-profondo-100ml', 'GA-ADGP-100', 'Phong cách & mùi hương: Acqua di Giò Profondo tươi mát sâu lắng, nam tính và lịch lãm thuộc nhóm hương Thơm Biển (Aromatic Aquatic).\n\nTầng hương chi tiết:\n• Hương đầu: Hương biển, cam bergamot và quýt xanh sảng khoái.\n• Hương giữa: Hương thảo, cây bách, hoa oải hương và nhựa nhũ hương.\n• Hương cuối: Hổ phách khoáng, hoắc hương và xạ hương lưu hương khoảng 8 giờ.\n\nHương liệu chính: Hương biển khoáng, cam bergamot, quýt xanh, hương thảo, oải hương và hoắc hương.\n\nPhù hợp với ai: Dành cho nam giới từ 20–45 tuổi năng động, gọn gàng và lịch sự. Cực kỳ hợp đi làm, dạo phố, du lịch biển và mùa hè.\n\nXuất xứ: Ý (Thương hiệu Giorgio Armani).', 'EDP', 'MEN', 100.00, 3450000.00, 3190000.00, 14, '/images/products/armani-acqua-di-gio.svg', 'Hương biển, Cam bergamot, Quýt xanh', 'Hương thảo, Cây bách, Hoa oải hương', 'Hổ phách khoáng, Hoắc hương, Xạ hương', 'Aromatic Aquatic (Thơm Biển)', 8.0, 'MODERATE', 'Hằng ngày, đi làm, mùa hè', 20, 45, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(50, 8, 2, 'Armani Sì Passione EDP 100ml', 'armani-si-passione-edp-100ml', 'GA-SP-100', 'Phong cách & mùi hương: Armani Sì Passione rực rỡ, quyến rũ và tràn đầy đam mê thuộc nhóm hương Hoa cỏ Trái cây (Floral Fruity).\n\nTầng hương chi tiết:\n• Hương đầu: Quả lê, lý chua đen, tiêu hồng và bưởi ngọt ngào sắc nét.\n• Hương giữa: Quả dứa, hoa hồng, hoa nhài và hoa vòi voi.\n• Hương cuối: Vani, gỗ tuyết tùng, gỗ hổ phách và hoắc hương lưu hương khoảng 7 giờ.\n\nHương liệu chính: Lý chua đen, quả lê, tiêu hồng, hoa hồng, hoa nhài, vani và tuyết tùng.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–45 tuổi tự tin, quyến rũ và yêu thích sự nổi bật. Rất hợp hẹn hò, tiệc tối và sự kiện.\n\nXuất xứ: Ý (Thương hiệu Giorgio Armani).', 'EDP', 'WOMEN', 100.00, 3600000.00, 3390000.00, 10, '/images/products/armani-si-passione.svg', 'Lý chua đen, Quả lê, Tiêu hồng', 'Hoa hồng, Hoa nhài, Quả dứa', 'Vani, Gỗ tuyết tùng, Hoắc hương', 'Floral Fruity (Hoa cỏ Trái cây)', 7.0, 'STRONG', 'Hẹn hò, dự tiệc, buổi tối', 22, 45, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(51, 8, 1, 'Armani Stronger With You Intensely 100ml', 'armani-stronger-with-you-intensely-100ml', 'GA-SWYI-100', 'Phong cách & mùi hương: Stronger With You Intensely ngọt ấm, lãng mạn và rất cuốn hút thuộc nhóm hương Ngọt Phương Đông (Oriental Fougere).\n\nTầng hương chi tiết:\n• Hương đầu: Tiêu hồng, quả bách xù và hoa violet.\n• Hương giữa: Kẹo bơ cứng (toffee), quế, hoa oải hương và cây xô thơm.\n• Hương cuối: Vani, đậu tonka, hổ phách và da lộn lưu hương bền bỉ khoảng 10 giờ.\n\nHương liệu chính: Kẹo bơ cứng toffee, quế, vani, đậu tonka, hổ phách và tiêu hồng.\n\nPhù hợp với ai: Dành cho nam giới từ 18–38 tuổi trẻ trung, ấm áp và quyến rũ. Rất lý tưởng cho hẹn hò buổi tối và mùa mát/lạnh.\n\nXuất xứ: Ý (Thương hiệu Giorgio Armani).', 'EDP', 'MEN', 100.00, 3250000.00, 2990000.00, 16, '/images/products/armani-stronger-with-you.svg', 'Tiêu hồng, Quả bách xù, Hoa violet', 'Kẹo bơ cứng (Toffee), Quế, Hoa oải hương', 'Vani, Đậu tonka, Hổ phách, Da lộn', 'Oriental Fougere (Ngọt Phương Đông)', 10.0, 'STRONG', 'Hẹn hò, buổi tối, mùa lạnh', 18, 38, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(52, 8, 2, 'Armani My Way EDP 90ml', 'armani-my-way-edp-90ml', 'GA-MW-90', 'Phong cách & mùi hương: Armani My Way tươi sáng, nữ tính và hiện đại thuộc nhóm hương Hoa trắng (White Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Hoa cam Ai Cập và cam bergamot Calabria trong trẻo.\n• Hương giữa: Hoa huệ trắng Ấn Độ và hoa nhài Sambac bung tỏa ngọt ngào.\n• Hương cuối: Vani Madagascar, xạ hương trắng và gỗ tuyết tùng lưu hương khoảng 8 giờ.\n\nHương liệu chính: Hoa cam, hoa huệ trắng, hoa nhài Sambac, vani Madagascar và xạ hương trắng.\n\nPhù hợp với ai: Dành cho phái nữ từ 20–40 tuổi yêu phong cách rạng rỡ, thân thiện và thanh lịch. Phù hợp đi làm, đi chơi và hẹn hò.\n\nXuất xứ: Ý (Thương hiệu Giorgio Armani).', 'EDP', 'WOMEN', 90.00, 3400000.00, NULL, 12, '/images/products/armani-my-way.svg', 'Hoa cam Ai Cập, Cam bergamot', 'Hoa huệ trắng, Hoa nhài Sambac', 'Vani Madagascar, Xạ hương trắng, Tuyết tùng', 'White Floral (Hoa trắng)', 8.0, 'MODERATE', 'Đi làm, đi chơi, hẹn hò', 20, 40, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(53, 9, 2, 'Lancôme La Vie Est Belle 75ml', 'lancome-la-vie-est-belle-75ml', 'LC-LVEB-75', 'Phong cách & mùi hương: Lancôme La Vie Est Belle là biểu tượng của sự ngọt ngào, hạnh phúc và quyến rũ kiểu Pháp thuộc nhóm hương Hoa cỏ Ngọt (Floral Fruity Gourmand).\n\nTầng hương chi tiết:\n• Hương đầu: Lý chua đen và quả lê mọng ngọt rạng rỡ.\n• Hương giữa: Hoa diên vĩ (iris), hoa nhài và hoa cam thanh lịch.\n• Hương cuối: Kẹo praline, vani, hoắc hương và đậu tonka lưu hương rất lâu khoảng 10 giờ.\n\nHương liệu chính: Hoa diên vĩ Pháp, kẹo praline, vani, lý chua đen, quả lê và hoắc hương.\n\nPhù hợp với ai: Dành cho phái nữ từ 22–48 tuổi thích mùi hương ngọt ấm, nữ tính và nổi bật. Rất hợp đi tiệc, hẹn hò và mùa mát.\n\nXuất xứ: Pháp (Thương hiệu Lancôme).', 'EDP', 'WOMEN', 75.00, 3200000.00, 2890000.00, 14, '/images/products/lancome-la-vie-est-belle.svg', 'Lý chua đen, Quả lê', 'Hoa diên vĩ (Iris), Hoa nhài, Hoa cam', 'Kẹo praline, Vani, Hoắc hương, Đậu tonka', 'Floral Fruity Gourmand (Hoa cỏ Ngọt)', 10.0, 'STRONG', 'Dự tiệc, hẹn hò, mùa mát', 22, 48, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(54, 9, 2, 'Lancôme Idôle EDP 75ml', 'lancome-idole-edp-75ml', 'LC-ID-75', 'Phong cách & mùi hương: Lancôme Idôle mang vẻ đẹp hiện đại, thanh lịch và trong trẻo thuộc nhóm hương Hoa hồng Sạch (Chypre Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Quả lê tươi, cam bergamot và tiêu hồng nhẹ.\n• Hương giữa: Bộ đôi hoa hồng Thổ Nhĩ Kỳ & hoa hồng Pháp cùng hoa nhài.\n• Hương cuối: Xạ hương trắng, vani, hoắc hương và tuyết tùng lưu hương khoảng 7 giờ.\n\nHương liệu chính: Hoa hồng tinh lọc, hoa nhài, quả lê, xạ hương trắng và vani nhẹ.\n\nPhù hợp với ai: Dành cho phái nữ từ 20–40 tuổi theo phong cách hiện đại, tự tin và thanh thoát. Tuyệt vời đi làm, gặp gỡ khách hàng và hẹn hò.\n\nXuất xứ: Pháp (Thương hiệu Lancôme).', 'EDP', 'WOMEN', 75.00, 3150000.00, NULL, 11, '/images/products/lancome-idole.svg', 'Quả lê, Cam bergamot, Tiêu hồng', 'Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài', 'Xạ hương trắng, Vani, Tuyết tùng', 'Chypre Floral (Hoa hồng Sạch)', 7.0, 'MODERATE', 'Đi làm, gặp gỡ, hẹn hò', 20, 40, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(55, 9, 2, 'Lancôme Trésor Midnight Rose 75ml', 'lancome-tresor-midnight-rose-75ml', 'LC-TMR-75', 'Phong cách & mùi hương: Trésor Midnight Rose bí ẩn, ngọt ngào và lãng mạn thuộc nhóm hương Hoa hồng Quả mọng (Floral Woody Musk).\n\nTầng hương chi tiết:\n• Hương đầu: Quả mâm xôi (raspberry) và hoa hồng quyến rũ.\n• Hương giữa: Nụ lý chua đen, tiêu hồng, hoa mẫu đơn và hoa nhài.\n• Hương cuối: Vani, xạ hương và gỗ tuyết tùng Virginia lưu hương khoảng 8 giờ.\n\nHương liệu chính: Mâm xôi, hoa hồng, lý chua đen, tiêu hồng, vani và xạ hương.\n\nPhù hợp với ai: Dành cho phái nữ từ 20–42 tuổi thích mùi ngọt quyến rũ, sâu lắng cho buổi tối và hẹn hò.\n\nXuất xứ: Pháp (Thương hiệu Lancôme).', 'EDP', 'WOMEN', 75.00, 2950000.00, 2690000.00, 9, '/images/products/lancome-tresor.svg', 'Quả mâm xôi, Hoa hồng', 'Lý chua đen, Tiêu hồng, Hoa mẫu đơn', 'Vani, Xạ hương, Gỗ tuyết tùng', 'Floral Woody Musk (Hoa gỗ Xạ hương)', 8.0, 'STRONG', 'Buổi tối, hẹn hò, tiệc nhẹ', 20, 42, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(56, 1, 2, 'Chanel N°5 Eau de Parfum 100ml', 'chanel-no5-edp-100ml', 'CH-N5-100', 'Phong cách & mùi hương: Chanel N°5 là huyền thoại vượt thời gian của làng nước hoa thế giới, mang vẻ đẹp quý phái, cổ điển và sang trọng thuộc nhóm hương Hoa cỏ Aldehyde.\n\nTầng hương chi tiết:\n• Hương đầu: Hương aldehyde lấp lánh, ngọc lan tây, hoa cam neroli và cam bergamot.\n• Hương giữa: Hoa diên vĩ, hoa nhài Grasse và hoa hồng tháng Năm.\n• Hương cuối: Gỗ đàn hương, vani, cỏ hương bài và xạ hương lưu hương khoảng 9 giờ.\n\nHương liệu chính: Aldehyde, hoa nhài Grasse, hoa hồng tháng Năm, ngọc lan tây, gỗ đàn hương và vani.\n\nPhù hợp với ai: Dành cho phái nữ từ 28–60 tuổi yêu thích phong cách quý phái, cổ điển và trang trọng. Hợp dự tiệc lớn, sự kiện, gặp đối tác.\n\nXuất xứ: Pháp (Thương hiệu Chanel).', 'EDP', 'WOMEN', 100.00, 4800000.00, 4590000.00, 10, '/images/products/chanel-n5-edp.svg', 'Aldehyde, Ngọc lan tây, Hoa cam neroli', 'Hoa nhài Grasse, Hoa hồng, Diên vĩ', 'Gỗ đàn hương, Vani, Cỏ hương bài, Xạ hương', 'Floral Aldehyde (Hoa cỏ Cổ điển)', 9.0, 'STRONG', 'Sự kiện, tiệc lớn, trang trọng', 28, 60, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(57, 2, 1, 'Dior Homme Intense EDP 100ml', 'dior-homme-intense-edp-100ml', 'DI-HI-100', 'Phong cách & mùi hương: Dior Homme Intense lịch lãm, sâu lắng và đậm chất quý ông thuộc nhóm hương Gỗ Hoa Diên Vĩ (Woody Floral Musk).\n\nTầng hương chi tiết:\n• Hương đầu: Hoa oải hương (lavender) thanh lịch và dịu êm.\n• Hương giữa: Hoa diên vĩ (iris), hạt vông vang (ambrette) và quả lê ngọt nhẹ.\n• Hương cuối: Gỗ tuyết tùng Virginia và cỏ hương bài lưu hương bền bỉ khoảng 10 giờ.\n\nHương liệu chính: Hoa diên vĩ Ý, hoa oải hương, hạt ambrette, gỗ tuyết tùng và cỏ hương bài.\n\nPhù hợp với ai: Dành cho nam giới trưởng thành từ 25–52 tuổi theo phong cách chỉn chu, tinh tế và quyến rũ. Rất hợp đi tiệc tối, hẹn hò, mùa thu đông.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'EDP', 'MEN', 100.00, 3900000.00, 3690000.00, 12, '/images/products/dior-homme-intense.svg', 'Hoa oải hương', 'Hoa diên vĩ, Hạt ambrette, Quả lê', 'Gỗ tuyết tùng, Cỏ hương bài', 'Woody Floral Musk (Gỗ Diên vĩ)', 10.0, 'STRONG', 'Buổi tối, hẹn hò, mùa lạnh', 25, 52, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(58, 2, 2, 'Miss Dior Blooming Bouquet 100ml', 'miss-dior-blooming-bouquet-100ml', 'DI-MDBB-100', 'Phong cách & mùi hương: Miss Dior Blooming Bouquet như bó hoa xuân tươi trẻ, dịu dàng và nữ tính thuộc nhóm hương Hoa cỏ (Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Quýt hồng Sicilia và đậu ngọt thanh mát.\n• Hương giữa: Hoa mẫu đơn hồng và hoa hồng Damask mềm mại.\n• Hương cuối: Xạ hương trắng sạch sẽ, êm dịu lưu hương khoảng 5 giờ.\n\nHương liệu chính: Hoa mẫu đơn, hoa hồng Damask, quýt Sicilia và xạ hương trắng.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–35 tuổi yêu vẻ đẹp trong trẻo, đáng yêu. Phù hợp đi học, đi làm, dạo phố và hẹn hò ban ngày.\n\nXuất xứ: Pháp (Thương hiệu Dior).', 'EDT', 'WOMEN', 100.00, 3650000.00, 3390000.00, 15, '/images/products/dior-miss-dior.svg', 'Quýt hồng Sicilia, Đậu ngọt', 'Hoa mẫu đơn hồng, Hoa hồng Damask', 'Xạ hương trắng', 'Floral (Hoa cỏ)', 5.0, 'MODERATE', 'Hằng ngày, đi học, hẹn hò', 18, 35, 1, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(59, 3, 1, 'Versace Pour Homme EDT 100ml', 'versace-pour-homme-edt-100ml', 'VE-PH-100', 'Phong cách & mùi hương: Versace Pour Homme tươi mát, sạch sẽ và cực kỳ dễ dùng thuộc nhóm hương Thơm Dương Xỉ (Aromatic Fougere).\n\nTầng hương chi tiết:\n• Hương đầu: Chanh vàng, hoa cam neroli, cam bergamot và hoa hồng tháng Năm.\n• Hương giữa: Hoa lục bình, cây xô thơm, gỗ tuyết tùng và hoa phong lữ.\n• Hương cuối: Đậu tonka, xạ hương và hổ phách nhẹ lưu hương khoảng 6 giờ.\n\nHương liệu chính: Chanh vàng, cam bergamot, hoa cam neroli, xô thơm, tuyết tùng và xạ hương.\n\nPhù hợp với ai: Dành cho nam giới từ 18–45 tuổi thích mùi sạch sẽ, lịch sự và giá hợp lý. Tuyệt vời dùng hằng ngày, đi học, đi làm và mùa hè.\n\nXuất xứ: Ý (Thương hiệu Versace).', 'EDT', 'MEN', 100.00, 1950000.00, 1790000.00, 20, '/images/products/versace-pour-homme.svg', 'Chanh vàng, Neroli, Cam bergamot', 'Xô thơm, Gỗ tuyết tùng, Hoa phong lữ', 'Đậu tonka, Xạ hương, Hổ phách', 'Aromatic Fougere (Thơm Dương Xỉ)', 6.0, 'MODERATE', 'Hằng ngày, đi làm, mùa hè', 18, 45, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15'),
(60, 4, 2, 'Gucci Flora Gorgeous Gardenia 50ml', 'gucci-flora-gorgeous-gardenia-50ml', 'GU-FGG-50', 'Phong cách & mùi hương: Gucci Flora Gorgeous Gardenia ngọt ngào, tươi vui và rạng rỡ thuộc nhóm hương Hoa cỏ Ngọt (Floral).\n\nTầng hương chi tiết:\n• Hương đầu: Hoa lê, quả mọng đỏ và quýt Ý mọng nước.\n• Hương giữa: Hoa dành dành trắng (gardenia), hoa nhài và hoa sứ.\n• Hương cuối: Đường nâu ngọt ấm và hoắc hương lưu hương khoảng 7 giờ.\n\nHương liệu chính: Hoa dành dành trắng, hoa lê, quả mọng đỏ, hoa nhài, đường nâu và hoắc hương.\n\nPhù hợp với ai: Dành cho phái nữ từ 18–35 tuổi yêu thích phong cách trẻ trung, ngọt ngào và nữ tính. Phù hợp đi chơi, hẹn hò và mùa xuân hè.\n\nXuất xứ: Ý (Thương hiệu Gucci).', 'EDP', 'WOMEN', 50.00, 2900000.00, 2690000.00, 13, '/images/products/gucci-flora-gorgeous.svg', 'Hoa lê, Quả mọng đỏ, Quýt Ý', 'Hoa dành dành trắng, Hoa nhài, Hoa sứ', 'Đường nâu, Hoắc hương', 'Floral (Hoa cỏ)', 7.0, 'MODERATE', 'Đi chơi, hẹn hò, mùa xuân hè', 18, 35, 0, 'ACTIVE', '2026-12-21 07:58:15', '2026-12-21 07:58:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_fragrance_notes`
--

CREATE TABLE `product_fragrance_notes` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `fragrance_note_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_fragrance_notes`
--

INSERT INTO `product_fragrance_notes` (`product_id`, `fragrance_note_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 4),
(3, 1),
(3, 2),
(3, 4),
(4, 3),
(5, 3),
(5, 5),
(5, 6);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `alt_text`, `sort_order`, `is_primary`, `created_at`) VALUES
(1, 1, '/images/products/chanel-coco-mademoiselle.jpg', 'Chanel Coco Mademoiselle 50ml', 1, 1, '2026-10-27 18:53:21'),
(2, 2, '/images/products/dior-sauvage-edt.jpg', 'Dior Sauvage Eau de Toilette 100ml', 1, 1, '2026-10-27 18:53:21'),
(3, 3, '/images/products/versace-dylan-blue.jpg', 'Versace Dylan Blue 100ml', 1, 1, '2026-10-27 18:53:21'),
(4, 4, '/images/products/gucci-bloom.jpg', 'Gucci Bloom 50ml', 1, 1, '2026-10-27 18:53:21'),
(5, 5, '/images/products/ysl-libre.jpg', 'YSL Libre 50ml', 1, 1, '2026-10-27 18:53:21'),
(6, 6, '/images/products/chanel-bleu-de-chanel.jpg', 'Chanel Bleu de Chanel EDP 100ml', 1, 1, '2026-10-27 18:53:21'),
(7, 7, '/images/products/chanel-chance-eau-tendre.jpg', 'Chanel Chance Eau Tendre 100ml', 1, 1, '2026-10-27 18:53:21'),
(8, 8, '/images/products/dior-sauvage-elixir.jpg', 'Dior Sauvage Elixir 60ml', 1, 1, '2026-10-27 18:53:21'),
(9, 9, '/images/products/dior-jadore.jpg', 'Dior J adore EDP 100ml', 1, 1, '2026-10-27 18:53:21'),
(10, 10, '/images/products/versace-eros.jpg', 'Versace Eros EDT 100ml', 1, 1, '2026-10-27 18:53:21'),
(11, 11, '/images/products/versace-bright-crystal.jpg', 'Versace Bright Crystal 90ml', 1, 1, '2026-10-27 18:53:21'),
(12, 12, '/images/products/gucci-guilty-pour-femme.jpg', 'Gucci Guilty Pour Femme 90ml', 1, 1, '2026-10-27 18:53:21'),
(13, 13, '/images/products/gucci-memoire.jpg', 'Gucci Memoire d une Odeur 60ml', 1, 1, '2026-10-27 18:53:21'),
(14, 14, '/images/products/ysl-y-edp.jpg', 'YSL Y Eau de Parfum 100ml', 1, 1, '2026-10-27 18:53:21'),
(15, 15, '/images/products/ysl-black-opium.jpg', 'YSL Black Opium 90ml', 1, 1, '2026-10-27 18:53:21'),
(16, 16, '/images/products/chanel-coco-mademoiselle-mini.jpg', 'Chanel Coco Mademoiselle Mini 5ml', 1, 1, '2026-10-27 18:53:21'),
(17, 17, '/images/products/dior-sauvage-mini.jpg', 'Dior Sauvage Mini 10ml', 1, 1, '2026-10-27 18:53:21'),
(18, 18, '/images/products/versace-eros-flame.jpg', 'Versace Eros Flame 100ml', 1, 1, '2026-10-27 18:53:21'),
(19, 19, '/images/products/gucci-guilty-pour-homme.jpg', 'Gucci Guilty Pour Homme 90ml', 1, 1, '2026-10-27 18:53:21'),
(20, 20, '/images/products/ysl-tuxedo.jpg', 'YSL Tuxedo 75ml', 1, 1, '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `recommendation_logs`
--

CREATE TABLE `recommendation_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `source` enum('HOME','PRODUCT_DETAIL','CART','SEARCH','CHATBOT','ACCOUNT') NOT NULL,
  `score` decimal(10,4) NOT NULL DEFAULT 0.0000,
  `reason` varchar(500) DEFAULT NULL,
  `was_clicked` tinyint(1) NOT NULL DEFAULT 0,
  `was_added_to_cart` tinyint(1) NOT NULL DEFAULT 0,
  `was_purchased` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `recommendation_logs`
--

INSERT INTO `recommendation_logs` (`id`, `user_id`, `product_id`, `source`, `score`, `reason`, `was_clicked`, `was_added_to_cart`, `was_purchased`, `created_at`) VALUES
(1, 3, 1, 'HOME', 0.9500, 'Cung thuong hieu Chanel va nhom huong hoa go', 1, 1, 1, '2026-10-27 18:53:21'),
(2, 3, 4, 'PRODUCT_DETAIL', 0.8200, 'Nhom huong hoa phu hop lich su xem', 1, 0, 0, '2026-10-27 18:53:21'),
(3, 4, 2, 'CART', 0.9100, 'San pham da duoc them vao gio hang', 1, 1, 1, '2026-10-27 18:53:21'),
(4, 5, 15, 'CHATBOT', 0.8800, 'Goi y theo mui huong ngot am', 1, 1, 1, '2026-10-27 18:53:21'),
(5, NULL, 13, 'HOME', 0.6500, 'Goi y phu hop khach vang lai', 0, 0, 0, '2026-10-27 18:53:21'),
(6, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(7, 3, 16, 'HOME', 6.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:26:46'),
(8, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(9, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(10, 3, 6, 'HOME', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(11, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-20 07:26:46'),
(12, 3, 7, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(13, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-20 07:26:46'),
(14, 3, 16, 'PRODUCT_DETAIL', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:26:46'),
(15, 3, 3, 'PRODUCT_DETAIL', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(16, 3, 6, 'PRODUCT_DETAIL', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(17, 3, 7, 'PRODUCT_DETAIL', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(18, 3, 16, 'ACCOUNT', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:26:46'),
(19, 3, 3, 'ACCOUNT', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(20, 3, 6, 'ACCOUNT', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(21, 3, 7, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(22, 3, 11, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(23, 3, 18, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(24, 3, 16, 'CART', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:26:46'),
(25, 3, 3, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:26:46'),
(26, 3, 6, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(27, 3, 7, 'CART', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:26:46'),
(28, 6, 16, 'HOME', 38.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:33'),
(29, 6, 17, 'HOME', 33.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:33'),
(30, 6, 6, 'HOME', 23.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:27:33'),
(31, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:33'),
(32, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:33'),
(33, 6, 11, 'HOME', 14.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:33'),
(34, 6, 9, 'HOME', 13.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-20 07:27:33'),
(35, 6, 18, 'HOME', 6.5000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:33'),
(36, 6, 16, 'PRODUCT_DETAIL', 38.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:37'),
(37, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:37'),
(38, 6, 6, 'PRODUCT_DETAIL', 23.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:27:37'),
(39, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:37'),
(40, 6, 16, 'PRODUCT_DETAIL', 38.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:38'),
(41, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:38'),
(42, 6, 6, 'PRODUCT_DETAIL', 23.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:27:38'),
(43, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:38'),
(44, 6, 16, 'PRODUCT_DETAIL', 40.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:40'),
(45, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:40'),
(46, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:40'),
(47, 6, 5, 'PRODUCT_DETAIL', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:40'),
(48, 6, 16, 'PRODUCT_DETAIL', 43.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:52'),
(49, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:27:52'),
(50, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:52'),
(51, 6, 5, 'PRODUCT_DETAIL', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:27:52'),
(52, 6, 16, 'CART', 43.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:13'),
(53, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:13'),
(54, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:13'),
(55, 6, 5, 'CART', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:13'),
(56, 6, 16, 'CART', 43.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:18'),
(57, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:18'),
(58, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:18'),
(59, 6, 5, 'CART', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:18'),
(60, 6, 16, 'CART', 43.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:19'),
(61, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:19'),
(62, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:19'),
(63, 6, 5, 'CART', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:19'),
(64, 6, 16, 'HOME', 43.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:57'),
(65, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:57'),
(66, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:57'),
(67, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:57'),
(68, 6, 11, 'HOME', 16.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:57'),
(69, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-20 07:28:57'),
(70, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:57'),
(71, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-20 07:28:57'),
(72, 6, 16, 'PRODUCT_DETAIL', 47.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(73, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(74, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(75, 6, 5, 'PRODUCT_DETAIL', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(76, 6, 16, 'ACCOUNT', 47.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(77, 6, 17, 'ACCOUNT', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(78, 6, 15, 'ACCOUNT', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(79, 6, 5, 'ACCOUNT', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(80, 6, 11, 'ACCOUNT', 16.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(81, 6, 9, 'ACCOUNT', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-20 07:28:58'),
(82, 6, 16, 'CART', 47.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(83, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:28:58'),
(84, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(85, 6, 5, 'CART', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:28:58'),
(86, 6, 16, 'HOME', 47.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:30:57'),
(87, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:30:57'),
(88, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:30:57'),
(89, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:30:57'),
(90, 6, 11, 'HOME', 16.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-20 07:30:57'),
(91, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-20 07:30:57'),
(92, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:30:57'),
(93, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-20 07:30:57'),
(94, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:31:18'),
(95, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(96, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:31:18'),
(97, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:31:18'),
(98, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(99, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(100, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-20 07:31:18'),
(101, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-20 07:31:18'),
(102, 3, 16, 'ACCOUNT', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:31:18'),
(103, 3, 3, 'ACCOUNT', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(104, 3, 6, 'ACCOUNT', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:31:18'),
(105, 3, 7, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-20 07:31:18'),
(106, 3, 11, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(107, 3, 18, 'ACCOUNT', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-20 07:31:18'),
(108, 6, 16, 'PRODUCT_DETAIL', 48.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:39:30'),
(109, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-20 07:39:30'),
(110, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-20 07:39:30'),
(111, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-20 07:39:30'),
(112, 6, 16, 'HOME', 48.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:48'),
(113, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:48'),
(114, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:48'),
(115, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:28:48'),
(116, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:28:48'),
(117, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-21 14:28:48'),
(118, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:48'),
(119, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:28:48'),
(120, 6, 16, 'CART', 48.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:53'),
(121, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:53'),
(122, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:28:53'),
(123, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:28:53'),
(124, 6, 16, 'PRODUCT_DETAIL', 52.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:19'),
(125, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:19'),
(126, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:19'),
(127, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:30:19'),
(128, 6, 16, 'PRODUCT_DETAIL', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:28'),
(129, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:29'),
(130, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:30:29'),
(131, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:30:29'),
(132, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:34:38'),
(133, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:34:38'),
(134, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:34:38'),
(135, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:34:38'),
(136, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:34:38'),
(137, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-21 14:34:38'),
(138, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:34:38'),
(139, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:34:38'),
(140, 6, 16, 'ACCOUNT', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:35:45'),
(141, 6, 17, 'ACCOUNT', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:35:45'),
(142, 6, 11, 'ACCOUNT', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:35:45'),
(143, 6, 15, 'ACCOUNT', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:35:45'),
(144, 6, 5, 'ACCOUNT', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:35:45'),
(145, 6, 9, 'ACCOUNT', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-21 14:35:45'),
(146, 6, 18, 'ACCOUNT', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:35:45'),
(147, 6, 4, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:35:45'),
(148, 6, 12, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:35:45'),
(149, 6, 13, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:35:45'),
(150, 6, 1, 'ACCOUNT', 0.0000, 'Sản phẩm nổi bật', 0, 0, 0, '2026-11-21 14:35:45'),
(151, 6, 2, 'ACCOUNT', 0.0000, 'Sản phẩm nổi bật', 0, 0, 0, '2026-11-21 14:35:45'),
(152, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:39:06'),
(153, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:39:06'),
(154, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:39:06'),
(155, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:39:06'),
(156, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:39:06'),
(157, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-21 14:39:06'),
(158, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:39:06'),
(159, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-21 14:39:06'),
(160, 6, 16, 'CART', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:51:37'),
(161, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-21 14:51:37'),
(162, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-21 14:51:37'),
(163, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-21 14:51:37'),
(164, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:21'),
(165, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:21'),
(166, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:21'),
(167, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:21:21'),
(168, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:21:21'),
(169, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-22 13:21:21'),
(170, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:21'),
(171, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:21:21'),
(172, 6, 16, 'CART', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:24'),
(173, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:24'),
(174, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-22 13:21:24'),
(175, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:21:24'),
(176, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:42:34'),
(177, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:42:34'),
(178, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-22 13:42:34'),
(179, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:42:34'),
(180, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:42:34'),
(181, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-22 13:42:34'),
(182, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:42:34'),
(183, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:42:34'),
(184, 6, 16, 'ACCOUNT', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:43:47'),
(185, 6, 17, 'ACCOUNT', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:43:47'),
(186, 6, 11, 'ACCOUNT', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-22 13:43:48'),
(187, 6, 15, 'ACCOUNT', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:43:48'),
(188, 6, 5, 'ACCOUNT', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:43:48'),
(189, 6, 9, 'ACCOUNT', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-22 13:43:48'),
(190, 6, 18, 'ACCOUNT', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:43:48'),
(191, 6, 4, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:43:48'),
(192, 6, 12, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:43:48'),
(193, 6, 13, 'ACCOUNT', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:43:48'),
(194, 6, 1, 'ACCOUNT', 0.0000, 'Sản phẩm nổi bật', 0, 0, 0, '2026-11-22 13:43:48'),
(195, 6, 2, 'ACCOUNT', 0.0000, 'Sản phẩm nổi bật', 0, 0, 0, '2026-11-22 13:43:48'),
(196, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:44:26'),
(197, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:44:26'),
(198, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-22 13:44:26'),
(199, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:44:26'),
(200, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-22 13:44:26'),
(201, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-22 13:44:26'),
(202, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-22 13:44:26'),
(203, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-22 13:44:26'),
(204, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:30'),
(205, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:30:30'),
(206, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:30:30'),
(207, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:30:30'),
(208, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:30:30'),
(209, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:30:30'),
(210, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:30'),
(211, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:30:30'),
(212, 3, 16, 'CART', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:39'),
(213, 3, 3, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:30:39'),
(214, 3, 6, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:30:39'),
(215, 3, 7, 'CART', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:30:39'),
(216, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:54'),
(217, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:54'),
(218, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:54'),
(219, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:30:54'),
(220, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:30:54'),
(221, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:30:54'),
(222, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:30:54'),
(223, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:30:54'),
(224, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:15'),
(225, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:15'),
(226, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:15'),
(227, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:31:15'),
(228, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:31:15'),
(229, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:31:15'),
(230, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:15'),
(231, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:31:15'),
(232, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:30'),
(233, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:31:30'),
(234, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:31:30'),
(235, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:31:30'),
(236, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:31:30'),
(237, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:31:30'),
(238, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:30'),
(239, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:31:30'),
(240, 3, 16, 'CART', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:31:34'),
(241, 3, 3, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:31:34'),
(242, 3, 6, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:31:34'),
(243, 3, 7, 'CART', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:31:34'),
(244, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:32:20'),
(245, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:32:20'),
(246, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:32:20'),
(247, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:32:20'),
(248, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:32:20'),
(249, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:32:20'),
(250, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:32:20'),
(251, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:32:20'),
(252, 3, 16, 'CART', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:32:22'),
(253, 3, 3, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:32:22'),
(254, 3, 6, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:32:22'),
(255, 3, 7, 'CART', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:32:22'),
(256, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:36:10'),
(257, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:36:10'),
(258, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:36:10'),
(259, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:36:10'),
(260, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:36:10'),
(261, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:36:10'),
(262, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:36:10'),
(263, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:36:10'),
(264, 3, 16, 'CART', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:37:37'),
(265, 3, 3, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:37:37'),
(266, 3, 6, 'CART', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:37:37'),
(267, 3, 7, 'CART', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:37:37'),
(268, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:37:39'),
(269, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:37:39'),
(270, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:37:39'),
(271, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:37:39'),
(272, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:37:39'),
(273, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:37:39'),
(274, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:37:39'),
(275, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:37:39'),
(276, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:38:35'),
(277, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:38:35'),
(278, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:38:35'),
(279, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:38:35'),
(280, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:38:35'),
(281, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:38:35'),
(282, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:38:35'),
(283, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:38:35'),
(284, 6, 16, 'HOME', 66.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:39:30'),
(285, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:39:30'),
(286, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:39:30'),
(287, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:39:30'),
(288, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:39:30'),
(289, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:39:30'),
(290, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:39:30'),
(291, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:39:30'),
(292, 6, 16, 'PRODUCT_DETAIL', 69.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:40:01'),
(293, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:40:01'),
(294, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:40:01'),
(295, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:40:01'),
(296, 6, 16, 'PRODUCT_DETAIL', 73.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:29'),
(297, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:29'),
(298, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:29'),
(299, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:42:29'),
(300, 6, 16, 'CART', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:31'),
(301, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:31'),
(302, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:42:31'),
(303, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:42:31'),
(304, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:13'),
(305, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:44:13'),
(306, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:44:13'),
(307, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:44:13'),
(308, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:44:13'),
(309, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:44:13'),
(310, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:13'),
(311, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:44:13'),
(312, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:45'),
(313, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:45'),
(314, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:45'),
(315, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:44:45'),
(316, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:44:45'),
(317, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:44:45'),
(318, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:44:45'),
(319, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:44:45'),
(320, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:45:41'),
(321, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:45:41'),
(322, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-25 06:45:41'),
(323, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:45:41'),
(324, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-25 06:45:41'),
(325, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-25 06:45:41'),
(326, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:45:41'),
(327, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-25 06:45:41'),
(328, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-25 06:46:02'),
(329, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:46:02'),
(330, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:46:02'),
(331, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-11-25 06:46:02'),
(332, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:46:02'),
(333, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-11-25 06:46:02'),
(334, 3, 9, 'HOME', 5.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-25 06:46:02'),
(335, 3, 12, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-25 06:46:02'),
(336, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:13:33'),
(337, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:13:33'),
(338, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:13:33'),
(339, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:13:33'),
(340, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:13:33'),
(341, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:13:33'),
(342, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:13:33'),
(343, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:13:33'),
(344, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:18:49'),
(345, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:18:49'),
(346, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:18:49'),
(347, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:18:49'),
(348, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:18:49'),
(349, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:18:49'),
(350, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:18:49'),
(351, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:18:49'),
(352, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:19:04'),
(353, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:19:04'),
(354, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:19:04'),
(355, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:19:04'),
(356, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:19:04'),
(357, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:19:04'),
(358, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:19:04'),
(359, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:19:04'),
(360, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:20:41'),
(361, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:20:41'),
(362, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:20:41'),
(363, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:20:41'),
(364, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:20:41'),
(365, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:20:41'),
(366, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:20:41'),
(367, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:20:41'),
(368, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:21:54'),
(369, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:21:54'),
(370, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:21:54'),
(371, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:21:54'),
(372, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:21:54'),
(373, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:21:54'),
(374, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:21:54'),
(375, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:21:54'),
(376, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:27'),
(377, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:27'),
(378, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:27'),
(379, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:27'),
(380, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:27'),
(381, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:24:27'),
(382, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:27'),
(383, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:24:27'),
(384, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:31'),
(385, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:31'),
(386, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:31'),
(387, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:31'),
(388, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:31'),
(389, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:24:31'),
(390, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:31'),
(391, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:24:31'),
(392, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:33'),
(393, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:33'),
(394, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:33'),
(395, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:33'),
(396, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:33'),
(397, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:24:33'),
(398, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:33'),
(399, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:24:33'),
(400, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:49'),
(401, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:49'),
(402, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:49'),
(403, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:49'),
(404, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:24:49'),
(405, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:24:49'),
(406, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:24:49'),
(407, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:24:49'),
(408, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:29:33'),
(409, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:29:33'),
(410, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:29:33'),
(411, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:29:33');
INSERT INTO `recommendation_logs` (`id`, `user_id`, `product_id`, `source`, `score`, `reason`, `was_clicked`, `was_added_to_cart`, `was_purchased`, `created_at`) VALUES
(412, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:29:33'),
(413, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:29:33'),
(414, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:29:33'),
(415, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:29:33'),
(416, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:32:39'),
(417, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:32:39'),
(418, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:32:39'),
(419, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:32:39'),
(420, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:32:39'),
(421, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:32:39'),
(422, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:32:39'),
(423, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:32:39'),
(424, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:37:53'),
(425, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:37:53'),
(426, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:37:53'),
(427, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:37:53'),
(428, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:37:53'),
(429, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:37:53'),
(430, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:37:53'),
(431, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:37:53'),
(432, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:03'),
(433, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:03'),
(434, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:03'),
(435, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:03'),
(436, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:03'),
(437, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:38:03'),
(438, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:03'),
(439, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:38:03'),
(440, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:55'),
(441, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:55'),
(442, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:55'),
(443, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:55'),
(444, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:55'),
(445, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:38:55'),
(446, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:55'),
(447, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:38:55'),
(448, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:56'),
(449, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:56'),
(450, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:56'),
(451, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:56'),
(452, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:56'),
(453, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:38:56'),
(454, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:56'),
(455, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:38:56'),
(456, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(457, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(458, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(459, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:57'),
(460, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:57'),
(461, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:38:57'),
(462, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(463, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:38:57'),
(464, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(465, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(466, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(467, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:57'),
(468, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:38:57'),
(469, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:38:57'),
(470, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:38:57'),
(471, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:38:57'),
(472, 6, 16, 'CART', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:02'),
(473, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:02'),
(474, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:02'),
(475, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:39:02'),
(476, 6, 16, 'CART', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:49'),
(477, 6, 17, 'CART', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:49'),
(478, 6, 11, 'CART', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:39:49'),
(479, 6, 15, 'CART', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:39:49'),
(480, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:16'),
(481, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:16'),
(482, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:16'),
(483, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:40:16'),
(484, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:40:16'),
(485, 6, 9, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Dior', 0, 0, 0, '2026-11-26 13:40:16'),
(486, 6, 18, 'HOME', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Spicy Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:16'),
(487, 6, 4, 'HOME', 3.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-11-26 13:40:16'),
(488, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:21'),
(489, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:21'),
(490, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:21'),
(491, 6, 15, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:40:21'),
(492, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:30'),
(493, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:30'),
(494, 6, 9, 'PRODUCT_DETAIL', 25.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:30'),
(495, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:40:30'),
(496, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:42:56'),
(497, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:42:56'),
(498, 6, 9, 'HOME', 31.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-26 13:42:56'),
(499, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:42:56'),
(500, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:42:56'),
(501, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:42:56'),
(502, 6, 12, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-26 13:42:56'),
(503, 6, 13, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-26 13:42:56'),
(504, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:43:13'),
(505, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody bạn yêu thích', 0, 0, 0, '2026-11-26 13:43:13'),
(506, 6, 9, 'HOME', 31.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral bạn yêu thích', 0, 0, 0, '2026-11-26 13:43:13'),
(507, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity bạn yêu thích', 0, 0, 0, '2026-11-26 13:43:13'),
(508, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:43:13'),
(509, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-11-26 13:43:13'),
(510, 6, 12, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-26 13:43:13'),
(511, 6, 13, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-11-26 13:43:13'),
(512, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:44:56'),
(513, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:44:56'),
(514, 6, 9, 'HOME', 31.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:44:56'),
(515, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-20 10:44:56'),
(516, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-20 10:44:56'),
(517, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-20 10:44:56'),
(518, 6, 12, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-20 10:44:56'),
(519, 6, 13, 'HOME', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-20 10:44:56'),
(520, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:14'),
(521, 6, 17, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:14'),
(522, 6, 9, 'PRODUCT_DETAIL', 33.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:14'),
(523, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:14'),
(524, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:55'),
(525, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:55'),
(526, 6, 9, 'HOME', 33.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:55'),
(527, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-20 10:45:55'),
(528, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-20 10:45:55'),
(529, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-20 10:45:55'),
(530, 6, 12, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-20 10:45:55'),
(531, 6, 13, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-20 10:45:55'),
(532, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(533, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(534, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(535, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(536, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(537, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(538, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(539, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:36'),
(540, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(541, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(542, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(543, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(544, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(545, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(546, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(547, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:38'),
(548, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(549, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(550, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(551, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(552, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(553, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(554, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(555, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:39'),
(556, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(557, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(558, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(559, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(560, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(561, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(562, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(563, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(564, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(565, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(566, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(567, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(568, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(569, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(570, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(571, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(572, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(573, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(574, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(575, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:41'),
(576, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(577, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(578, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(579, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(580, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(581, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(582, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(583, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(584, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(585, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(586, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(587, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(588, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(589, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(590, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(591, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(592, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(593, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:37:42'),
(594, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(595, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(596, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(597, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(598, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(599, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:12'),
(600, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(601, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(602, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(603, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(604, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(605, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:38:42'),
(606, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(607, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(608, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(609, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(610, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(611, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:39:13'),
(612, NULL, 16, 'PRODUCT_DETAIL', 6.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:44'),
(613, NULL, 6, 'PRODUCT_DETAIL', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:44'),
(614, NULL, 7, 'PRODUCT_DETAIL', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:44'),
(616, NULL, 16, 'PRODUCT_DETAIL', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:44'),
(617, NULL, 6, 'PRODUCT_DETAIL', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:44'),
(618, NULL, 7, 'PRODUCT_DETAIL', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:44'),
(620, NULL, 16, 'PRODUCT_DETAIL', 9.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:44'),
(621, NULL, 6, 'PRODUCT_DETAIL', 8.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(622, NULL, 7, 'PRODUCT_DETAIL', 7.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(624, NULL, 16, 'PRODUCT_DETAIL', 11.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:45'),
(625, NULL, 6, 'PRODUCT_DETAIL', 10.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(626, NULL, 7, 'PRODUCT_DETAIL', 9.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(628, NULL, 16, 'PRODUCT_DETAIL', 12.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:45'),
(629, NULL, 6, 'PRODUCT_DETAIL', 11.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(630, NULL, 7, 'PRODUCT_DETAIL', 10.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(632, NULL, 16, 'CART', 12.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:45'),
(633, NULL, 6, 'CART', 11.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(634, NULL, 7, 'CART', 10.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(636, NULL, 16, 'PRODUCT_DETAIL', 14.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:45'),
(637, NULL, 6, 'PRODUCT_DETAIL', 13.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(638, NULL, 7, 'PRODUCT_DETAIL', 12.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(640, NULL, 16, 'PRODUCT_DETAIL', 15.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:45'),
(641, NULL, 6, 'PRODUCT_DETAIL', 14.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(642, NULL, 7, 'PRODUCT_DETAIL', 13.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:45'),
(644, NULL, 16, 'PRODUCT_DETAIL', 17.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:46'),
(645, NULL, 6, 'PRODUCT_DETAIL', 16.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(646, NULL, 7, 'PRODUCT_DETAIL', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(648, NULL, 16, 'PRODUCT_DETAIL', 18.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:46'),
(649, NULL, 6, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(650, NULL, 7, 'PRODUCT_DETAIL', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(652, NULL, 16, 'PRODUCT_DETAIL', 20.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:46'),
(653, NULL, 6, 'PRODUCT_DETAIL', 19.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(654, NULL, 7, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(656, NULL, 16, 'PRODUCT_DETAIL', 21.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:46'),
(657, NULL, 6, 'PRODUCT_DETAIL', 20.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(658, NULL, 7, 'PRODUCT_DETAIL', 19.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:46'),
(660, NULL, 16, 'PRODUCT_DETAIL', 23.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:47'),
(661, NULL, 6, 'PRODUCT_DETAIL', 22.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(662, NULL, 7, 'PRODUCT_DETAIL', 21.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(664, NULL, 16, 'CART', 29.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:47'),
(665, NULL, 6, 'CART', 28.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(666, NULL, 7, 'CART', 27.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(668, NULL, 16, 'CART', 29.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:47'),
(669, NULL, 6, 'CART', 28.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(670, NULL, 7, 'CART', 27.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(672, NULL, 16, 'PRODUCT_DETAIL', 30.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:47'),
(673, NULL, 6, 'PRODUCT_DETAIL', 29.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(674, NULL, 7, 'PRODUCT_DETAIL', 28.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(676, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:47'),
(677, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(678, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:47'),
(680, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:48'),
(681, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(682, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(684, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:48'),
(685, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(686, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(688, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:48'),
(689, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(690, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(692, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:48'),
(693, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(694, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(696, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:48'),
(697, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(698, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:48'),
(700, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:49'),
(701, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(702, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(704, NULL, 16, 'PRODUCT_DETAIL', 38.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:49'),
(705, NULL, 6, 'PRODUCT_DETAIL', 37.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(706, NULL, 7, 'PRODUCT_DETAIL', 36.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(708, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:49'),
(709, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(710, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(712, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:49'),
(713, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(714, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:49'),
(716, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:50'),
(717, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(718, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(720, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:50'),
(721, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(722, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(724, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:50'),
(725, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(726, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(728, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:39:50'),
(729, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(730, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:39:50'),
(732, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:40:21'),
(733, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(734, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(736, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:40:21'),
(737, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(738, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(740, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:40:21'),
(741, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(742, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:21'),
(744, NULL, 16, 'HOME', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:40:22'),
(745, NULL, 6, 'HOME', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:22'),
(746, NULL, 7, 'HOME', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:22'),
(749, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:40:22'),
(750, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:40:22'),
(751, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:40:22'),
(752, NULL, 16, 'CART', 44.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:40:22'),
(753, NULL, 6, 'CART', 43.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:22'),
(754, NULL, 7, 'CART', 42.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:40:22'),
(756, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(757, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(758, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(759, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(760, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(761, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(762, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(763, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:38'),
(764, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(765, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(766, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(767, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(768, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(769, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(770, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(771, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:40'),
(772, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(773, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(774, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(775, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(776, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(777, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(778, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(779, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:41'),
(780, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(781, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(782, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(783, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(784, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(785, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(786, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(787, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(788, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(789, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(790, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(791, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(792, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(793, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:42'),
(794, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(795, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(796, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(797, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(798, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(799, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(800, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(801, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(802, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(803, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(804, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(805, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(806, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(807, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(808, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(809, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(810, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(811, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(812, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(813, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(814, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(815, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(816, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(817, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:43'),
(818, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(819, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(820, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(821, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(822, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(823, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(824, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(825, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(826, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(827, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(828, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(829, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(830, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(831, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(832, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(833, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(834, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(835, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(836, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(837, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(838, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(839, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(840, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(841, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(842, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(843, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(844, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(845, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(846, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(847, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(848, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(849, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(850, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(851, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(852, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(853, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:44'),
(854, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(855, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(856, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(857, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(858, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(859, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:41:45'),
(860, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(861, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(862, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(863, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(864, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(865, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(866, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(867, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:20'),
(868, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22');
INSERT INTO `recommendation_logs` (`id`, `user_id`, `product_id`, `source`, `score`, `reason`, `was_clicked`, `was_added_to_cart`, `was_purchased`, `created_at`) VALUES
(869, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(870, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(871, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(872, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(873, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(874, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(875, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:22'),
(876, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(877, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(878, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(879, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(880, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(881, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(882, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(883, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:23'),
(884, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(885, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(886, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(887, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(888, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(889, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(890, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(891, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:24'),
(892, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(893, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(894, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(895, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(896, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(897, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(898, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(899, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(900, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(901, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(902, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(903, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(904, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(905, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(906, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(907, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(908, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(909, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(910, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(911, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(912, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(913, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(914, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(915, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(916, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(917, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(918, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(919, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(920, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(921, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:25'),
(922, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(923, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(924, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(925, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(926, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(927, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(928, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(929, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(930, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(931, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(932, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(933, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(934, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(935, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(936, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(937, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(938, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(939, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(940, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(941, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(942, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(943, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(944, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(945, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:26'),
(946, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(947, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(948, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(949, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(950, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(951, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(952, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(953, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(954, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(955, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(956, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(957, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:27'),
(958, NULL, 1, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(959, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(960, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(961, NULL, 6, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(962, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(963, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(964, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(965, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(966, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(967, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(968, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(969, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(970, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(971, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:28'),
(972, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(973, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(974, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(975, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(976, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(977, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(978, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(979, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:29'),
(980, NULL, 16, 'PRODUCT_DETAIL', 6.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:31'),
(981, NULL, 6, 'PRODUCT_DETAIL', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:31'),
(984, NULL, 16, 'PRODUCT_DETAIL', 8.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:31'),
(985, NULL, 6, 'PRODUCT_DETAIL', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:31'),
(988, NULL, 16, 'PRODUCT_DETAIL', 9.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:31'),
(989, NULL, 6, 'PRODUCT_DETAIL', 8.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:31'),
(992, NULL, 16, 'PRODUCT_DETAIL', 11.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:32'),
(993, NULL, 6, 'PRODUCT_DETAIL', 10.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(995, NULL, 7, 'PRODUCT_DETAIL', 9.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(996, NULL, 16, 'PRODUCT_DETAIL', 12.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:32'),
(997, NULL, 6, 'PRODUCT_DETAIL', 11.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(999, NULL, 7, 'PRODUCT_DETAIL', 10.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1000, NULL, 16, 'CART', 12.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:32'),
(1001, NULL, 6, 'CART', 11.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1003, NULL, 7, 'CART', 10.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1004, NULL, 16, 'PRODUCT_DETAIL', 14.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:32'),
(1005, NULL, 6, 'PRODUCT_DETAIL', 13.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1007, NULL, 7, 'PRODUCT_DETAIL', 12.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1008, NULL, 16, 'PRODUCT_DETAIL', 15.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:32'),
(1009, NULL, 6, 'PRODUCT_DETAIL', 14.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1011, NULL, 7, 'PRODUCT_DETAIL', 13.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:32'),
(1012, NULL, 16, 'PRODUCT_DETAIL', 17.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:33'),
(1013, NULL, 6, 'PRODUCT_DETAIL', 16.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1015, NULL, 7, 'PRODUCT_DETAIL', 15.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1016, NULL, 16, 'PRODUCT_DETAIL', 18.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:33'),
(1017, NULL, 6, 'PRODUCT_DETAIL', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1019, NULL, 7, 'PRODUCT_DETAIL', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1020, NULL, 16, 'PRODUCT_DETAIL', 20.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:33'),
(1021, NULL, 6, 'PRODUCT_DETAIL', 19.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1023, NULL, 7, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1024, NULL, 16, 'PRODUCT_DETAIL', 21.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:33'),
(1025, NULL, 6, 'PRODUCT_DETAIL', 20.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1027, NULL, 7, 'PRODUCT_DETAIL', 19.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:33'),
(1028, NULL, 16, 'HOME', 21.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:34'),
(1029, NULL, 6, 'HOME', 20.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:34'),
(1031, NULL, 7, 'HOME', 19.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:34'),
(1032, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:34'),
(1033, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:34'),
(1034, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:34'),
(1035, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:43:34'),
(1036, NULL, 16, 'PRODUCT_DETAIL', 23.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:34'),
(1037, NULL, 6, 'PRODUCT_DETAIL', 22.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:34'),
(1039, NULL, 7, 'PRODUCT_DETAIL', 21.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:34'),
(1040, NULL, 16, 'CART', 29.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:34'),
(1041, NULL, 6, 'CART', 28.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:34'),
(1043, NULL, 7, 'CART', 27.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1044, NULL, 16, 'CART', 29.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1045, NULL, 6, 'CART', 28.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1047, NULL, 7, 'CART', 27.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1048, NULL, 16, 'PRODUCT_DETAIL', 30.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1049, NULL, 6, 'PRODUCT_DETAIL', 29.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1051, NULL, 7, 'PRODUCT_DETAIL', 28.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1052, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1053, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1055, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1056, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1057, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1059, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1060, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1061, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1063, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1064, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1065, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1067, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1068, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:35'),
(1069, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1071, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:35'),
(1072, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1073, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1075, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1076, NULL, 16, 'CART', 36.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1077, NULL, 6, 'CART', 35.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1079, NULL, 7, 'CART', 34.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1080, NULL, 16, 'CART', 50.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1081, NULL, 6, 'CART', 41.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1083, NULL, 7, 'CART', 40.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1084, NULL, 16, 'CART', 50.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1085, NULL, 6, 'CART', 41.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1087, NULL, 7, 'CART', 40.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1088, NULL, 16, 'CART', 50.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1089, NULL, 6, 'CART', 41.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1091, NULL, 7, 'CART', 40.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1092, NULL, 16, 'CART', 50.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:36'),
(1093, NULL, 6, 'CART', 41.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1095, NULL, 7, 'CART', 40.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:36'),
(1096, NULL, 16, 'CART', 56.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:43:38'),
(1097, NULL, 6, 'CART', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:38'),
(1099, NULL, 7, 'CART', 46.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:43:38'),
(1100, NULL, 16, 'CART', 56.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:08'),
(1101, NULL, 6, 'CART', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:08'),
(1103, NULL, 7, 'CART', 46.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:08'),
(1104, NULL, 16, 'CART', 56.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:08'),
(1105, NULL, 6, 'CART', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:08'),
(1107, NULL, 7, 'CART', 46.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:08'),
(1108, NULL, 16, 'HOME', 62.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:10'),
(1109, NULL, 6, 'HOME', 53.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:10'),
(1111, NULL, 7, 'HOME', 52.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:10'),
(1112, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1113, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1114, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1115, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1116, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1117, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1118, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1119, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1120, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1121, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1122, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1123, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:10'),
(1124, NULL, 16, 'HOME', 68.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:13'),
(1125, NULL, 6, 'HOME', 59.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:13'),
(1127, NULL, 7, 'HOME', 58.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:13'),
(1129, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:13'),
(1130, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:13'),
(1131, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:13'),
(1132, NULL, 16, 'PRODUCT_DETAIL', 70.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:13'),
(1133, NULL, 6, 'PRODUCT_DETAIL', 61.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:13'),
(1135, NULL, 7, 'PRODUCT_DETAIL', 60.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:13'),
(1136, NULL, 16, 'PRODUCT_DETAIL', 71.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:14'),
(1137, NULL, 6, 'PRODUCT_DETAIL', 62.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:14'),
(1139, NULL, 7, 'PRODUCT_DETAIL', 61.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:14'),
(1140, NULL, 16, 'PRODUCT_DETAIL', 73.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:14'),
(1141, NULL, 6, 'PRODUCT_DETAIL', 64.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:14'),
(1143, NULL, 7, 'PRODUCT_DETAIL', 63.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:14'),
(1144, NULL, 1, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1145, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1146, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1147, NULL, 6, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1148, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1149, NULL, 10, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1150, NULL, 14, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1151, NULL, 15, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:15'),
(1152, NULL, 1, 'PRODUCT_DETAIL', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1153, NULL, 6, 'PRODUCT_DETAIL', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1156, NULL, 1, 'HOME', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1157, NULL, 6, 'HOME', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1161, NULL, 7, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1163, NULL, 16, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:16'),
(1164, NULL, 16, 'HOME', 73.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:18'),
(1165, NULL, 6, 'HOME', 64.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:18'),
(1167, NULL, 7, 'HOME', 63.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:18'),
(1169, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1170, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1171, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1172, NULL, 16, 'HOME', 73.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:18'),
(1173, NULL, 6, 'HOME', 64.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:18'),
(1175, NULL, 7, 'HOME', 63.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:18'),
(1177, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1178, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1179, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:18'),
(1180, NULL, 16, 'PRODUCT_DETAIL', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:19'),
(1181, NULL, 6, 'PRODUCT_DETAIL', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:19'),
(1183, NULL, 7, 'PRODUCT_DETAIL', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:19'),
(1184, NULL, 16, 'ACCOUNT', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:20'),
(1185, NULL, 6, 'ACCOUNT', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1187, NULL, 7, 'ACCOUNT', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1189, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1190, NULL, 3, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1191, NULL, 8, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1192, NULL, 10, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1193, NULL, 14, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1194, NULL, 15, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1195, NULL, 20, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1196, NULL, 16, 'ACCOUNT', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:20'),
(1197, NULL, 6, 'ACCOUNT', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1199, NULL, 7, 'ACCOUNT', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1201, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1202, NULL, 16, 'ACCOUNT', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:20'),
(1203, NULL, 6, 'ACCOUNT', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1205, NULL, 7, 'ACCOUNT', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1207, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1208, NULL, 16, 'ACCOUNT', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:20'),
(1209, NULL, 6, 'ACCOUNT', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1211, NULL, 7, 'ACCOUNT', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:20'),
(1213, NULL, 2, 'ACCOUNT', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:20'),
(1214, NULL, 16, 'HOME', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:21'),
(1215, NULL, 6, 'HOME', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:21'),
(1217, NULL, 7, 'HOME', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:21'),
(1219, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:21'),
(1220, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:21'),
(1221, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:21'),
(1222, NULL, 16, 'HOME', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:22'),
(1223, NULL, 6, 'HOME', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:22'),
(1225, NULL, 7, 'HOME', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:22'),
(1227, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:22'),
(1228, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:22'),
(1229, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:22'),
(1230, NULL, 1, 'HOME', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:23'),
(1231, NULL, 6, 'HOME', 5.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:23'),
(1235, NULL, 7, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:23'),
(1237, NULL, 16, 'HOME', 4.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:23'),
(1238, NULL, 16, 'HOME', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:25'),
(1239, NULL, 6, 'HOME', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1241, NULL, 7, 'HOME', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1243, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1244, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1245, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1246, NULL, 16, 'HOME', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:25'),
(1247, NULL, 6, 'HOME', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1249, NULL, 7, 'HOME', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1251, NULL, 2, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1252, NULL, 3, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1253, NULL, 8, 'HOME', 4.0000, 'Được gợi ý vì phù hợp với độ tuổi của bạn', 0, 0, 0, '2026-12-21 07:44:25'),
(1254, NULL, 16, 'CART', 76.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:44:25'),
(1255, NULL, 6, 'CART', 65.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1257, NULL, 7, 'CART', 64.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:44:25'),
(1258, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:34'),
(1259, 6, 17, 'HOME', 37.0000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:34'),
(1260, 6, 9, 'HOME', 33.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:34'),
(1261, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:34'),
(1262, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-21 07:47:34'),
(1263, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-21 07:47:34'),
(1264, 6, 12, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-21 07:47:34'),
(1265, 6, 13, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-21 07:47:34'),
(1266, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:37'),
(1267, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:37'),
(1268, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:37'),
(1269, 6, 11, 'PRODUCT_DETAIL', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:37'),
(1270, 6, 16, 'HOME', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:39'),
(1271, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:39'),
(1272, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:39'),
(1273, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 07:47:39'),
(1274, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-21 07:47:39'),
(1275, 6, 5, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-21 07:47:39'),
(1276, 6, 12, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-21 07:47:39'),
(1277, 6, 13, 'HOME', 16.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Gucci', 0, 0, 0, '2026-12-21 07:47:39'),
(1278, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:58:56'),
(1279, 6, 56, 'PRODUCT_DETAIL', 46.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:58:56'),
(1280, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:58:56'),
(1281, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:58:56'),
(1282, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:01'),
(1283, 6, 56, 'PRODUCT_DETAIL', 46.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:59:01'),
(1284, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:01'),
(1285, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:01'),
(1286, 6, 16, 'PRODUCT_DETAIL', 87.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:08'),
(1287, 6, 56, 'PRODUCT_DETAIL', 46.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:59:08'),
(1288, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:08'),
(1289, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:08'),
(1290, 6, 16, 'PRODUCT_DETAIL', 90.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:11'),
(1291, 6, 56, 'PRODUCT_DETAIL', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:59:11'),
(1292, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:11'),
(1293, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:11'),
(1294, 6, 16, 'PRODUCT_DETAIL', 90.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:23'),
(1295, 6, 56, 'PRODUCT_DETAIL', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 07:59:23'),
(1296, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:23'),
(1297, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 07:59:23'),
(1298, 6, 16, 'HOME', 90.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1299, 6, 56, 'HOME', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 08:23:09'),
(1300, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1301, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1302, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1303, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1304, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1305, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 08:23:09'),
(1306, 6, 16, 'HOME', 90.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1307, 6, 56, 'HOME', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 08:27:26'),
(1308, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1309, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1310, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1311, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1312, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1313, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 08:27:26'),
(1314, 6, 16, 'HOME', 90.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1315, 6, 56, 'HOME', 47.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-21 08:31:29'),
(1316, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1317, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1318, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1319, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1320, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1321, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 08:31:29'),
(1322, 6, 16, 'PRODUCT_DETAIL', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:01'),
(1323, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:01'),
(1324, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:01'),
(1325, 6, 58, 'PRODUCT_DETAIL', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:01'),
(1326, 6, 16, 'HOME', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1327, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1328, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1329, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1330, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1331, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1332, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-21 08:35:04'),
(1333, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-21 08:35:04'),
(1334, 6, 16, 'HOME', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1335, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1336, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1337, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1338, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1339, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1340, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-22 16:15:01'),
(1341, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-22 16:15:01'),
(1342, 6, 16, 'HOME', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1343, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1344, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1345, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1346, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1347, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50');
INSERT INTO `recommendation_logs` (`id`, `user_id`, `product_id`, `source`, `score`, `reason`, `was_clicked`, `was_added_to_cart`, `was_purchased`, `created_at`) VALUES
(1348, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-22 17:01:50'),
(1349, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-22 17:01:50'),
(1350, 6, 16, 'HOME', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1351, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1352, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1353, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1354, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1355, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1356, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-22 17:12:35'),
(1357, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-22 17:12:35'),
(1358, 6, 16, 'HOME', 92.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1359, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1360, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1361, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1362, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1363, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1364, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:17'),
(1365, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-22 17:32:17'),
(1366, 6, 16, 'PRODUCT_DETAIL', 95.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:30'),
(1367, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:30'),
(1368, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:30'),
(1369, 6, 58, 'PRODUCT_DETAIL', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-22 17:32:30'),
(1370, 3, 16, 'HOME', 10.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:58:09'),
(1371, 3, 3, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-12-23 06:58:09'),
(1372, 3, 6, 'HOME', 7.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-23 06:58:09'),
(1373, 3, 60, 'HOME', 6.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:58:09'),
(1374, 3, 7, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Chanel', 0, 0, 0, '2026-12-23 06:58:09'),
(1375, 3, 11, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-12-23 06:58:09'),
(1376, 3, 18, 'HOME', 6.0000, 'Được gợi ý vì bạn thường xem sản phẩm của Versace', 0, 0, 0, '2026-12-23 06:58:09'),
(1377, 3, 58, 'HOME', 6.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:58:09'),
(1378, 6, 16, 'HOME', 95.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1379, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1380, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1381, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1382, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1383, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1384, 6, 11, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-23 06:59:06'),
(1385, 6, 15, 'HOME', 17.5000, 'Được gợi ý vì bạn thường xem sản phẩm của Yves Saint Laurent', 0, 0, 0, '2026-12-23 06:59:06'),
(1386, 6, 16, 'PRODUCT_DETAIL', 97.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:38'),
(1387, 6, 17, 'PRODUCT_DETAIL', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:38'),
(1388, 6, 9, 'PRODUCT_DETAIL', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:38'),
(1389, 6, 58, 'PRODUCT_DETAIL', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:38'),
(1390, 6, 16, 'HOME', 97.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Woody (Hoa cỏ Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1391, 6, 17, 'HOME', 40.5000, 'Được gợi ý vì phù hợp với nhóm hương Fresh Woody (Tươi mát Gỗ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1392, 6, 9, 'HOME', 34.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1393, 6, 58, 'HOME', 32.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1394, 6, 60, 'HOME', 31.5000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1395, 6, 47, 'HOME', 21.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral (Hoa cỏ) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1396, 6, 11, 'HOME', 20.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41'),
(1397, 6, 45, 'HOME', 18.0000, 'Được gợi ý vì phù hợp với nhóm hương Floral Fruity (Hoa cỏ Trái cây) bạn yêu thích', 0, 0, 0, '2026-12-23 07:05:41');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `title` varchar(180) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `status` enum('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `order_item_id`, `rating`, `title`, `content`, `status`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 1, 5, 'Mui huong thanh lich', 'Mui huong de dung, hop di lam va hen ho.', 'APPROVED', '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(2, 4, 2, 2, 4, 'Tuoi mat', 'Mui huong nam tinh, dung hang ngay rat hop.', 'APPROVED', '2026-10-27 18:53:21', '2026-10-27 18:53:21'),
(3, 5, 15, 3, 5, 'Rat quyen ru', 'Huong ca phe va vani am, luu huong tot.', 'PENDING', '2026-10-27 18:53:21', '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'ADMIN', 'Quan tri he thong', '2026-10-27 18:53:20'),
(2, 'CUSTOMER', 'Khach hang', '2026-10-27 18:53:20'),
(3, 'STAFF', 'Nhan vien', '2026-10-27 18:53:20');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(60) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `gender` enum('MALE','FEMALE','OTHER','PREFER_NOT_TO_SAY') DEFAULT NULL,
  `status` enum('ACTIVE','LOCKED','PENDING') NOT NULL DEFAULT 'ACTIVE',
  `personalization_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `role_id`, `full_name`, `username`, `email`, `password_hash`, `date_of_birth`, `phone`, `gender`, `status`, `personalization_enabled`, `email_verified`, `created_at`, `updated_at`) VALUES
(1, 1, 'Quan tri vien Demo', 'admin_demo', 'admin.demo@perfume.local', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '1995-05-10', '0900000001', 'OTHER', 'ACTIVE', 1, 1, '2026-10-27 18:53:21', '2026-11-04 14:59:35'),
(2, 3, 'Nhan vien Demo', 'staff_demo', 'staff.demo@perfume.local', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '1998-08-20', '0900000002', 'FEMALE', 'ACTIVE', 1, 1, '2026-10-27 18:53:21', '2026-11-04 14:59:35'),
(3, 2, 'Nguyen Minh Anh', 'minhanh_demo', 'minhanh.demo@perfume.local', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '2001-03-15', '0900000003', 'FEMALE', 'ACTIVE', 1, 1, '2026-10-27 18:53:21', '2026-11-04 14:59:35'),
(4, 2, 'Tran Quoc Bao', 'quocbao_demo', 'quocbao.demo@perfume.local', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '1999-11-02', '0900000004', 'MALE', 'ACTIVE', 1, 1, '2026-10-27 18:53:21', '2026-11-04 14:59:35'),
(5, 2, 'Le Gia Han', 'giahan_demo', 'giahan.demo@perfume.local', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '2002-07-21', '0900000005', 'FEMALE', 'ACTIVE', 1, 0, '2026-10-27 18:53:21', '2026-11-04 14:59:35'),
(6, 1, 'Quản trị viên', 'admin', 'admin@perfumehouse.vn', '$2a$10$r5Q2TQ6X/McSgqLnnKeQUuQ1PCQwRw2BYT1RBgrADMgB2pWDyHQES', '1990-01-01', '0900000000', NULL, 'ACTIVE', 1, 0, '2026-10-27 18:56:47', '2026-11-15 13:34:32'),
(7, 2, 'Test User', 'testuser99', 'test99@test.com', '$2a$10$KvQLcJcf.1oDVnhVjTaGMum4UkFYuXl.tpVkq1GDJ/tZHEAc6RVWK', '2000-01-15', NULL, NULL, 'ACTIVE', 1, 0, '2026-11-04 15:07:11', '2026-11-04 15:07:11');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_behavior_events`
--

CREATE TABLE `user_behavior_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `session_key` varchar(128) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_type` enum('VIEW_PRODUCT','SEARCH','FILTER','ADD_TO_WISHLIST','ADD_TO_CART','REMOVE_FROM_CART','PURCHASE','CLICK_RECOMMENDATION','CHAT_INTERACTION') NOT NULL,
  `search_term` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `event_weight` decimal(6,2) NOT NULL DEFAULT 1.00,
  `occurred_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_behavior_events`
--

INSERT INTO `user_behavior_events` (`id`, `user_id`, `session_key`, `product_id`, `event_type`, `search_term`, `metadata`, `event_weight`, `occurred_at`) VALUES
(1, 3, 'demo-session-001', 1, 'VIEW_PRODUCT', NULL, '{\"page\": \"product_detail\"}', 1.00, '2026-10-27 18:53:21'),
(2, 3, 'demo-session-001', 4, 'VIEW_PRODUCT', NULL, '{\"page\": \"product_detail\"}', 1.00, '2026-10-27 18:53:21'),
(3, 3, 'demo-session-001', NULL, 'SEARCH', 'nuoc hoa nu', '{\"sort\": \"price_asc\"}', 1.50, '2026-10-27 18:53:21'),
(4, 3, 'demo-session-001', 10, 'ADD_TO_WISHLIST', NULL, '{\"source\": \"product_detail\"}', 2.00, '2026-10-27 18:53:21'),
(5, 4, 'demo-session-002', 2, 'VIEW_PRODUCT', NULL, '{\"page\": \"product_detail\"}', 1.00, '2026-10-27 18:53:21'),
(6, 4, 'demo-session-002', 2, 'ADD_TO_CART', NULL, '{\"quantity\": 2}', 3.00, '2026-10-27 18:53:21'),
(7, 4, 'demo-session-002', 2, 'PURCHASE', NULL, '{\"order_code\": \"PS-DEMO-0002\"}', 5.00, '2026-10-27 18:53:21'),
(8, 5, 'demo-session-003', 10, 'CLICK_RECOMMENDATION', NULL, '{\"source\": \"HOME\"}', 2.00, '2026-10-27 18:53:21'),
(9, NULL, 'demo-session-guest', NULL, 'SEARCH', 'nuoc hoa unisex', '{\"device\": \"desktop\"}', 1.00, '2026-10-27 18:53:21'),
(10, 6, NULL, 8, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-01 11:56:36'),
(11, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-01 11:56:52'),
(12, 6, NULL, 14, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-04 14:45:14'),
(13, 6, NULL, 2, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-04 15:15:55'),
(14, 6, NULL, 20, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-04 15:25:59'),
(15, 6, NULL, 20, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-04 15:26:46'),
(16, 6, NULL, 2, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-04 15:27:00'),
(17, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-04 15:27:09'),
(18, 6, NULL, 10, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-04 15:29:13'),
(19, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 06:56:28'),
(20, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 06:56:36'),
(21, 6, NULL, 2, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:08:53'),
(22, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:17:45'),
(23, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:19:22'),
(24, 6, NULL, 7, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:23:56'),
(25, 6, NULL, 7, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-20 07:24:01'),
(26, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:24:07'),
(27, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:24:23'),
(28, 3, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:26:46'),
(29, 6, NULL, 2, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:27:37'),
(30, 6, NULL, 3, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:27:38'),
(31, 6, NULL, 6, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:27:40'),
(32, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:27:52'),
(33, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:28:58'),
(34, 6, NULL, 7, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-20 07:39:30'),
(35, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-21 14:30:19'),
(36, 6, NULL, 1, 'ADD_TO_WISHLIST', NULL, NULL, 3.00, '2026-11-21 14:30:26'),
(37, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-21 14:30:28'),
(38, 6, NULL, NULL, 'PURCHASE', NULL, NULL, 6.00, '2026-11-22 13:35:05'),
(39, 6, NULL, NULL, 'SEARCH', 'nước hoa nam', NULL, 2.00, '2026-11-22 13:42:42'),
(40, 6, NULL, NULL, 'SEARCH', 'chanel', NULL, 2.00, '2026-11-22 13:43:08'),
(41, 6, NULL, NULL, 'SEARCH', 'chanel', NULL, 2.00, '2026-11-22 13:43:30'),
(42, 4, NULL, 1, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-22 14:52:35'),
(43, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-25 06:40:01'),
(44, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-25 06:42:29'),
(45, 6, NULL, 1, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-11-25 06:42:31'),
(46, 6, NULL, NULL, 'PURCHASE', NULL, NULL, 6.00, '2026-11-25 06:43:18'),
(47, NULL, 'ps-BABA6E877DC851B5243F211ABFEA487D', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:05:28'),
(48, NULL, 'ps-84AF43BB590B1E6DF138D5B8BBFF4394', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:08:25'),
(49, NULL, 'ps-84AF43BB590B1E6DF138D5B8BBFF4394', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:08:57'),
(50, NULL, 'ps-77F00B0E959BB5AB72A07C7128B2684F', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:11:42'),
(51, NULL, 'ps-77F00B0E959BB5AB72A07C7128B2684F', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:12:14'),
(52, NULL, 'ps-09E5388AFA5B57D0064421A5F54D62B0', NULL, 'FILTER', NULL, NULL, 2.00, '2026-11-26 13:21:09'),
(53, 6, NULL, 4, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-26 13:40:21'),
(54, 6, NULL, 4, 'ADD_TO_WISHLIST', NULL, NULL, 3.00, '2026-11-26 13:40:25'),
(55, 6, NULL, 4, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-26 13:40:30'),
(56, 6, NULL, 4, 'ADD_TO_WISHLIST', NULL, NULL, 3.00, '2026-11-26 13:40:40'),
(57, NULL, 'ps-F4FD89984C3F2FA444E5630FCF3CAD96', 4, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-11-26 13:42:44'),
(58, 6, 'ps-AE2E3041D87208807463392EA442C911', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-11-26 13:43:25'),
(59, NULL, 'ps-0631E0355E81D8AF587E223FDB089E7A', 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-20 10:44:19'),
(60, 6, NULL, 4, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-20 10:45:14'),
(83, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:41:46'),
(84, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:41:47'),
(85, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:47'),
(86, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:48'),
(87, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:48'),
(88, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:48'),
(89, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:48'),
(90, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:48'),
(91, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:49'),
(92, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:49'),
(93, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:49'),
(94, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:49'),
(95, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:50'),
(96, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:50'),
(97, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-12-21 07:41:50'),
(98, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:41:50'),
(99, NULL, 'ps-2E673E72E77E543EC3E487BDED74E153', NULL, 'ADD_TO_CART', NULL, NULL, 4.00, '2026-12-21 07:41:50'),
(136, 6, NULL, 2, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:47:37'),
(137, 6, 'ps-D18CD5818AA02EBB0FFFCCFC738BCDB7', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:53:55'),
(138, 6, 'ps-D18CD5818AA02EBB0FFFCCFC738BCDB7', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:58:48'),
(139, 6, 'ps-D18CD5818AA02EBB0FFFCCFC738BCDB7', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:58:52'),
(140, 6, 'ps-D18CD5818AA02EBB0FFFCCFC738BCDB7', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-21 07:58:54'),
(141, 6, NULL, 41, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:58:55'),
(142, 6, NULL, 42, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:59:01'),
(143, 6, NULL, 41, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:59:08'),
(144, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:59:11'),
(145, 6, NULL, 41, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 07:59:23'),
(146, 6, NULL, 56, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-21 08:35:01'),
(147, NULL, 'ps-D4C74AD7F79E714249C7554652697B6B', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 16:14:40'),
(148, 6, 'ps-3557EF5998105903D93955AD28A107F0', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 16:15:24'),
(149, NULL, 'ps-B6443A8DEE49B63B9991701351DC94C3', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 16:59:35'),
(150, 6, 'ps-9A1F6642D990FB1E4D39C417E8B210CB', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 17:02:21'),
(151, 6, 'ps-135C6DE2CD3BC52B46DE968CD5497AF4', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 17:12:50'),
(152, 6, 'ps-135C6DE2CD3BC52B46DE968CD5497AF4', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-22 17:32:28'),
(153, 6, NULL, 1, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-22 17:32:30'),
(154, NULL, 'ps-772C537F3330472388C366CC396144FA', 10, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-23 06:09:17'),
(155, NULL, 'ps-772C537F3330472388C366CC396144FA', NULL, 'FILTER', NULL, NULL, 2.00, '2026-12-23 06:09:30'),
(156, 6, 'ps-2C6D2D23912C1621B4301729717C275C', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-23 07:05:18'),
(157, 6, NULL, 7, 'VIEW_PRODUCT', NULL, NULL, 1.00, '2026-12-23 07:05:38'),
(158, 6, 'ps-2C6D2D23912C1621B4301729717C275C', NULL, 'CHAT_INTERACTION', NULL, NULL, 1.00, '2026-12-23 07:06:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_preferences`
--

CREATE TABLE `user_preferences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `preference_type` enum('BRAND','SCENT_FAMILY','PRICE_RANGE','TARGET_GROUP','OCCASION','KEYWORD') NOT NULL,
  `preference_value` varchar(150) NOT NULL,
  `score` decimal(10,3) NOT NULL DEFAULT 0.000,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_preferences`
--

INSERT INTO `user_preferences` (`id`, `user_id`, `preference_type`, `preference_value`, `score`, `updated_at`) VALUES
(1, 3, 'BRAND', 'Chanel', 8.500, '2026-10-27 18:53:21'),
(2, 3, 'SCENT_FAMILY', 'Floral Woody', 7.200, '2026-10-27 18:53:21'),
(3, 3, 'TARGET_GROUP', 'WOMEN', 6.000, '2026-10-27 18:53:21'),
(4, 3, 'PRICE_RANGE', '3000000-4000000', 5.500, '2026-10-27 18:53:21'),
(5, 4, 'BRAND', 'Dior', 8.000, '2026-10-27 18:53:21'),
(6, 4, 'SCENT_FAMILY', 'Fresh Woody', 7.800, '2026-10-27 18:53:21'),
(7, 4, 'TARGET_GROUP', 'MEN', 6.500, '2026-10-27 18:53:21'),
(8, 5, 'BRAND', 'Yves Saint Laurent', 8.200, '2026-10-27 18:53:21'),
(9, 5, 'SCENT_FAMILY', 'Sweet Gourmand', 7.900, '2026-10-27 18:53:21'),
(10, 5, 'OCCASION', 'Hen ho', 5.500, '2026-10-27 18:53:21');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`) VALUES
(1, 3, 1, '2026-10-27 18:53:21'),
(2, 3, 4, '2026-10-27 18:53:21'),
(3, 3, 10, '2026-10-27 18:53:21'),
(4, 4, 2, '2026-10-27 18:53:21'),
(5, 4, 9, '2026-10-27 18:53:21'),
(6, 5, 5, '2026-10-27 18:53:21'),
(7, 5, 11, '2026-10-27 18:53:21'),
(8, 6, 1, '2026-11-21 14:30:26');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_addresses_user` (`user_id`);

--
-- Chỉ mục cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cart_product` (`cart_id`,`product_id`),
  ADD KEY `fk_cart_items_product` (`product_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `chatbot_order_requests`
--
ALTER TABLE `chatbot_order_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK4a924urw0p5v7bwesc4q8c1hn` (`product_id`),
  ADD KEY `FK7uvof1i3ffi222l6kjm1xdsg0` (`user_id`);

--
-- Chỉ mục cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_messages_session_time` (`chat_session_id`,`created_at`);

--
-- Chỉ mục cho bảng `chat_sessions`
--
ALTER TABLE `chat_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_sessions_user` (`user_id`,`created_at`);

--
-- Chỉ mục cho bảng `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_coupon_active` (`status`,`starts_at`,`expires_at`);

--
-- Chỉ mục cho bảng `fragrance_notes`
--
ALTER TABLE `fragrance_notes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD KEY `fk_orders_address` (`address_id`),
  ADD KEY `fk_orders_coupon` (`coupon_id`),
  ADD KEY `idx_orders_user_date` (`user_id`,`placed_at`),
  ADD KEY `idx_orders_status_date` (`order_status`,`placed_at`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `idx_order_items_product` (`product_id`);

--
-- Chỉ mục cho bảng `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_tracking_order` (`order_id`);

--
-- Chỉ mục cho bảng `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payments_order` (`order_id`),
  ADD KEY `idx_payments_status` (`payment_status`),
  ADD KEY `idx_payments_transaction` (`transaction_code`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `idx_products_brand` (`brand_id`),
  ADD KEY `idx_products_category` (`category_id`),
  ADD KEY `idx_products_price` (`price`),
  ADD KEY `idx_products_status` (`status`),
  ADD KEY `idx_products_featured` (`featured`);
ALTER TABLE `products` ADD FULLTEXT KEY `ft_products_search` (`name`,`description`,`scent_family`);

--
-- Chỉ mục cho bảng `product_fragrance_notes`
--
ALTER TABLE `product_fragrance_notes`
  ADD PRIMARY KEY (`product_id`,`fragrance_note_id`),
  ADD KEY `fk_pfn_note` (`fragrance_note_id`);

--
-- Chỉ mục cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product_images_product` (`product_id`);

--
-- Chỉ mục cho bảng `recommendation_logs`
--
ALTER TABLE `recommendation_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recommendation_user_time` (`user_id`,`created_at`),
  ADD KEY `idx_recommendation_product` (`product_id`);

--
-- Chỉ mục cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reviews_order_item` (`order_item_id`),
  ADD KEY `idx_reviews_product_status` (`product_id`,`status`),
  ADD KEY `idx_reviews_user` (`user_id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`role_id`),
  ADD KEY `idx_users_status` (`status`),
  ADD KEY `idx_users_dob` (`date_of_birth`);

--
-- Chỉ mục cho bảng `user_behavior_events`
--
ALTER TABLE `user_behavior_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_behavior_user_time` (`user_id`,`occurred_at`),
  ADD KEY `idx_behavior_product_type` (`product_id`,`event_type`),
  ADD KEY `idx_behavior_session` (`session_key`);

--
-- Chỉ mục cho bảng `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_preference` (`user_id`,`preference_type`,`preference_value`),
  ADD KEY `idx_preferences_user_score` (`user_id`,`score`);

--
-- Chỉ mục cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wishlist_user_product` (`user_id`,`product_id`),
  ADD KEY `fk_wishlists_product` (`product_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `chatbot_order_requests`
--
ALTER TABLE `chatbot_order_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT cho bảng `chat_sessions`
--
ALTER TABLE `chat_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `fragrance_notes`
--
ALTER TABLE `fragrance_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `order_tracking`
--
ALTER TABLE `order_tracking`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT cho bảng `recommendation_logs`
--
ALTER TABLE `recommendation_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1398;

--
-- AUTO_INCREMENT cho bảng `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `user_behavior_events`
--
ALTER TABLE `user_behavior_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=159;

--
-- AUTO_INCREMENT cho bảng `user_preferences`
--
ALTER TABLE `user_preferences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `fk_addresses_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk_carts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `fk_cart_items_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cart_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Các ràng buộc cho bảng `chatbot_order_requests`
--
ALTER TABLE `chatbot_order_requests`
  ADD CONSTRAINT `FK4a924urw0p5v7bwesc4q8c1hn` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `FK7uvof1i3ffi222l6kjm1xdsg0` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD CONSTRAINT `fk_chat_messages_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_sessions` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `chat_sessions`
--
ALTER TABLE `chat_sessions`
  ADD CONSTRAINT `fk_chat_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_address` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_coupon` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD CONSTRAINT `fk_order_tracking_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Các ràng buộc cho bảng `product_fragrance_notes`
--
ALTER TABLE `product_fragrance_notes`
  ADD CONSTRAINT `fk_pfn_note` FOREIGN KEY (`fragrance_note_id`) REFERENCES `fragrance_notes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pfn_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `recommendation_logs`
--
ALTER TABLE `recommendation_logs`
  ADD CONSTRAINT `fk_recommendation_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_recommendation_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_reviews_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reviews_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reviews_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Các ràng buộc cho bảng `user_behavior_events`
--
ALTER TABLE `user_behavior_events`
  ADD CONSTRAINT `fk_behavior_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_behavior_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD CONSTRAINT `fk_preferences_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `fk_wishlists_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_wishlists_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
