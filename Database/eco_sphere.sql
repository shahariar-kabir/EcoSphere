-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2025 at 06:03 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eco_sphere`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetCustomerOrders` (IN `customer_id` INT)   BEGIN
    SELECT 
        o.id,
        o.created_at,
        o.total,
        o.status,
        o.payment_method,
        COUNT(oi.id) as item_count
    FROM orders o
    LEFT JOIN order_items oi ON o.id = oi.order_id
    WHERE o.user_id = customer_id
    GROUP BY o.id
    ORDER BY o.created_at DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GetMonthlySales` (IN `year` INT)   BEGIN
    SELECT 
        MONTH(created_at) as month,
        COUNT(*) as order_count,
        SUM(total) as total_revenue,
        AVG(total) as average_order_value
    FROM orders
    WHERE YEAR(created_at) = year AND status != 'cancelled'
    GROUP BY MONTH(created_at)
    ORDER BY month;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `UpdateProductStock` (IN `product_id` INT, IN `quantity_change` INT)   BEGIN
    UPDATE products 
    SET stock_quantity = stock_quantity + quantity_change,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = product_id;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `excerpt` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `title`, `content`, `excerpt`, `image_url`, `author_id`, `created_at`, `updated_at`) VALUES
(1, '5 Essential Tips for Healthy Indoor Plants', 'Keeping indoor plants healthy requires attention to their specific needs. Here are 5 essential tips:\r\n\r\n1. **Proper Lighting**: Most indoor plants need bright, indirect light. Avoid direct sunlight which can scorch leaves.\r\n\r\n2. **Water Wisely**: Overwatering is the most common cause of plant death. Check soil moisture before watering.\r\n\r\n3. **Humidity Control**: Many houseplants thrive in humid environments. Consider using a humidifier or misting plants regularly.\r\n\r\n4. **Regular Feeding**: Use a balanced fertilizer during growing season, but reduce feeding in winter.\r\n\r\n5. **Pest Monitoring**: Regularly check for pests like spider mites and mealybugs. Treat immediately if found.\r\n\r\nRemember, each plant has unique requirements, so research your specific plants for best results.', 'Learn how to care for your indoor plants with these simple but effective tips.', 'images/blog/5tips.png', 1, '2025-11-07 17:29:41', '2025-11-07 17:29:41'),
(2, 'The Amazing Benefits of Planting Trees', 'Trees provide numerous environmental, economic, and social benefits that make them essential for our planet:\r\n\r\n**Environmental Benefits:**\r\n- Produce oxygen and absorb carbon dioxide\r\n- Improve air quality by filtering pollutants\r\n- Conserve water and prevent soil erosion\r\n- Support biodiversity by providing habitats\r\n\r\n**Economic Benefits:**\r\n- Increase property values\r\n- Reduce energy costs by providing shade\r\n- Create timber and food products\r\n\r\n**Social Benefits:**\r\n- Improve mental health and reduce stress\r\n- Create beautiful, peaceful environments\r\n- Encourage outdoor activities and community interaction\r\n\r\nPlanting trees is one of the most effective ways to combat climate change and create sustainable communities.', 'Discover why planting trees is one of the best things you can do for the planet and yourself.', 'images/blog/benefits.jpg', 1, '2025-11-07 17:29:41', '2025-11-07 17:29:41'),
(3, 'How to Choose the Right Plants for Your Garden', 'Selecting the right plants for your garden can be challenging. Consider these factors:\r\n\r\n**Climate Zone**: Choose plants suitable for your hardiness zone.\r\n\r\n**Sunlight**: Assess how much sun your garden gets throughout the day.\r\n\r\n**Soil Type**: Test your soil and choose plants that thrive in those conditions.\r\n\r\n**Maintenance**: Be realistic about how much time you can dedicate to garden care.\r\n\r\n**Purpose**: Decide if you want ornamental plants, edible plants, or a mix.\r\n\r\n**Native Plants**: Consider using native species as they\'re adapted to local conditions and support local wildlife.\r\n\r\nRemember to start small and expand as you gain experience. Happy gardening!', 'Learn how to select plants that will thrive in your specific garden conditions.', 'images/blog/selectplant.png', 1, '2025-11-07 17:29:41', '2025-11-07 17:29:41'),
(4, 'The Ultimate Guide to Succulent Care', 'Succulents are popular for their beauty and low maintenance, but they still need proper care:\r\n\r\n**Light Requirements**: Most succulents need 4-6 hours of bright, indirect light daily.\r\n\r\n**Watering Technique**: Soak thoroughly, then let soil dry completely before watering again.\r\n\r\n**Soil Mix**: Use well-draining cactus/succulent mix to prevent root rot.\r\n\r\n**Containers**: Always use pots with drainage holes.\r\n\r\n**Temperature**: Protect from frost and extreme heat.\r\n\r\n**Propagation**: Easily propagate from leaves or cuttings.\r\n\r\nCommon mistakes to avoid:\r\n- Overwatering\r\n- Poor drainage\r\n- Insufficient light\r\n- Using regular potting soil\r\n\r\nWith proper care, your succulents will thrive and even produce beautiful flowers!', 'Everything you need to know about keeping your succulents healthy and beautiful.', 'images/blog/brightmod.png', 1, '2025-11-07 17:29:41', '2025-11-07 17:29:41');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Indoor Plants', 'Perfect for home and office interiors. These plants thrive in indoor conditions and help purify air.', '2025-11-07 17:28:24'),
(2, 'Outdoor Plants', 'Ideal for gardens and landscapes. These plants add beauty and provide shade to outdoor spaces.', '2025-11-07 17:28:24'),
(3, 'Fruit Plants', 'Grow your own fresh fruits. Perfect for home gardens and orchards.', '2025-11-07 17:28:24'),
(4, 'Flowering Plants', 'Add color and beauty to your space with these vibrant flowering plants.', '2025-11-07 17:28:24'),
(5, 'Succulents', 'Low maintenance and drought resistant plants perfect for beginners and busy people.', '2025-11-07 17:28:24'),
(6, 'Medicinal Plants', 'Plants with healing properties and health benefits.', '2025-11-07 17:28:24'),
(7, 'Air Purifying Plants', 'Natural air purifiers that remove toxins and improve indoor air quality.', '2025-11-07 17:28:24'),
(8, 'Aquatic Plants', 'Beautiful water plants perfect for ponds, aquariums, and water gardens.', '2025-11-07 17:28:24'),
(9, 'Garden Plants', 'Versatile plants suitable for various garden settings and landscaping.', '2025-11-07 17:28:24'),
(10, 'Ornamental Plants', 'Decorative plants grown for their aesthetic appeal and visual interest.', '2025-11-07 17:28:24'),
(11, 'Seasonal Plants', 'Plants that bloom or thrive during specific seasons, adding seasonal beauty.', '2025-11-07 17:28:24');

-- --------------------------------------------------------

--
-- Table structure for table `inquiries`
--

CREATE TABLE `inquiries` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','in_progress','resolved') DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inquiries`
--

INSERT INTO `inquiries` (`id`, `user_id`, `name`, `email`, `subject`, `message`, `status`, `created_at`) VALUES
(1, 2, 'Demo Customer', 'demo@ecosphere.com', 'Plant Care Advice', 'I recently purchased a snake plant from your store. Could you provide specific care instructions for optimal growth?', 'resolved', '2025-11-07 17:30:36'),
(2, NULL, 'Sarah Johnson', 'sarah@example.com', 'Bulk Order Inquiry', 'I\'m interested in purchasing multiple plants for my office building. Do you offer bulk discounts?', 'in_progress', '2025-11-07 17:30:36'),
(3, 3, 'John Doe', 'john@example.com', 'Delivery Question', 'How long does delivery typically take to the downtown area? I need the plants for an event next week.', 'resolved', '2025-11-07 17:30:36'),
(4, NULL, 'Mike Wilson', 'mike@example.com', 'Plant Availability', 'Do you have more fiddle leaf fig trees coming in stock soon? The website shows they are currently sold out.', 'new', '2025-11-07 17:30:36');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscriptions`
--

CREATE TABLE `newsletter_subscriptions` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `subscribed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscriptions`
--

INSERT INTO `newsletter_subscriptions` (`id`, `email`, `status`, `subscribed_at`) VALUES
(1, 'demo@ecosphere.com', 'active', '2025-11-07 17:30:45'),
(2, 'john@example.com', 'active', '2025-11-07 17:30:45'),
(3, 'sarah@example.com', 'active', '2025-11-07 17:30:45');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_number` varchar(50) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(50) NOT NULL,
  `zip_code` varchar(20) NOT NULL,
  `payment_method` enum('cash','bkash','nagad','card') NOT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `shipping` decimal(10,2) NOT NULL DEFAULT 10.00,
  `tax` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','completed','cancelled') DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `name`, `email`, `phone`, `address`, `city`, `zip_code`, `payment_method`, `transaction_id`, `subtotal`, `shipping`, `tax`, `total`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(11, 1, 'ECO202511260001', 'Eco Admin', 'admin@ecosphere.com', 'dd', 'dd', 'dd', 'dd', 'bkash', 'ddd', 99.98, 10.00, 10.00, 119.98, 'completed', NULL, '2025-11-26 15:37:04', '2025-11-26 17:01:19');

--
-- Triggers `orders`
--
DELIMITER $$
CREATE TRIGGER `after_order_completed` AFTER UPDATE ON `orders` FOR EACH ROW BEGIN
    IF NEW.status = 'completed' AND OLD.status != 'completed' THEN
        UPDATE products p
        JOIN order_items oi ON p.id = oi.product_id
        SET p.stock_quantity = p.stock_quantity - oi.quantity
        WHERE oi.order_id = NEW.id;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_order_insert` BEFORE INSERT ON `orders` FOR EACH ROW BEGIN
    IF NEW.order_number IS NULL THEN
        SET NEW.order_number = CONCAT('ECO', DATE_FORMAT(NOW(), '%Y%m%d'), LPAD((SELECT COUNT(*) FROM orders WHERE DATE(created_at) = CURDATE()) + 1, 4, '0'));
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_order_update` BEFORE UPDATE ON `orders` FOR EACH ROW BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `price`) VALUES
(14, 11, 1, 'Fiddle Leaf Fig', 2, 49.99);

-- --------------------------------------------------------

--
-- Stand-in structure for view `order_summary`
-- (See below for the actual view)
--
CREATE TABLE `order_summary` (
`id` int(11)
,`order_number` varchar(50)
,`customer_name` varchar(100)
,`email` varchar(100)
,`total` decimal(10,2)
,`status` enum('pending','processing','completed','cancelled')
,`payment_method` enum('cash','bkash','nagad','card')
,`created_at` timestamp
,`item_count` bigint(21)
,`total_quantity` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `created_at`) VALUES
(8, 'rsrakibulhasan62@gmail.com', 'f79baed15b7447a4b6ff433a5e2ce80b6ab9b0cb577dcb2ff19c9ef5719bff35a7d62eea96252a554c7384826d2761943383', '2025-11-10 05:13:02');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `category_id`, `stock_quantity`, `featured`, `created_at`, `updated_at`) VALUES
(1, 'Fiddle Leaf Fig', 'A popular indoor tree with large, glossy leaves. Perfect for adding a touch of nature to your living space. Requires bright, indirect light and moderate watering.', 49.99, 1, 25, 1, '2025-11-07 17:28:39', '2025-11-26 17:02:18'),
(2, 'Snake Plant', 'Very hardy indoor plant that purifies air and requires minimal care. Perfect for beginners. Thrives in low light and needs infrequent watering.', 24.99, 1, 35, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(3, 'Peace Lily', 'Beautiful flowering plant that also purifies air. Produces white flowers and thrives in shady spots. Perfect for bedrooms and offices.', 29.99, 1, 30, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(4, 'Maple Tree', 'Beautiful deciduous tree known for its stunning fall foliage. Grows well in temperate climates. Perfect for large gardens and parks.', 89.99, 2, 13, 1, '2025-11-07 17:28:39', '2025-11-07 18:29:23'),
(5, 'Oak Tree', 'Majestic outdoor tree that provides excellent shade and grows well in various soil types. Long-lived and sturdy.', 129.99, 2, 35, 0, '2025-11-07 17:28:39', '2025-11-26 17:02:50'),
(6, 'Lemon Tree', 'Produces fragrant flowers and juicy lemons. Can be grown in containers or directly in the ground. Requires sunny location.', 69.99, 3, 18, 1, '2025-11-07 17:28:39', '2025-11-07 18:29:23'),
(7, 'Apple Tree', 'Produces delicious apples in season. Requires proper pruning and care for optimal fruit production. Perfect for home orchards.', 79.99, 3, 12, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(8, 'Orange Tree', 'Evergreen tree that produces sweet oranges. Great for both fruit production and ornamental purposes.', 75.99, 3, 18, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(9, 'Orchid', 'Elegant flowering plant with long-lasting blooms. Requires specific care but rewards with beautiful flowers. Perfect for tabletops.', 29.99, 4, 30, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(10, 'Rose Bush', 'Beautiful flowering plant with fragrant blooms. Available in various colors. Requires regular pruning and care.', 34.99, 4, 25, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(11, 'Hibiscus', 'Tropical flowering plant with large, colorful blooms. Perfect for gardens and as potted plants.', 27.99, 4, 22, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(12, 'Aloe Vera', 'Medicinal succulent with soothing gel inside its leaves. Easy to care for and perfect for beginners. Has healing properties.', 19.99, 5, 40, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(13, 'Jade Plant', 'Beautiful succulent that symbolizes good luck. Very easy to care for and propagate. Perfect for office desks.', 18.99, 5, 30, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(14, 'Echeveria', 'Rosette-forming succulent with beautiful colors. Low maintenance and perfect for succulent gardens.', 14.99, 5, 45, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(15, 'Tulsi (Holy Basil)', 'Sacred plant with medicinal properties. Used in Ayurveda for its healing benefits. Easy to grow in pots.', 12.99, 6, 50, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(16, 'Spider Plant', 'Excellent air purifier that removes formaldehyde and other toxins. Very easy to grow and propagate.', 22.99, 7, 35, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(17, 'Rubber Plant', 'Beautiful indoor plant with large, glossy leaves that purify air. Thrives in bright, indirect light.', 39.99, 7, 20, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(18, 'Aglaonema', 'Beautiful air purifying plant with patterned leaves. Thrives in low light conditions and requires minimal maintenance.', 32.99, 7, 28, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(19, 'Areca Palm', 'Natural humidifier and air purifier. Perfect for living rooms and offices. Removes toxins effectively.', 45.99, 7, 18, 1, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(20, 'Bamboo Palm', 'Excellent air purifier that thrives in indirect light. Adds tropical feel to any space.', 38.99, 7, 22, 0, '2025-11-07 17:28:39', '2025-11-07 17:28:39'),
(21, 'Money Plant', 'Fast-growing vine that purifies air and brings good luck. Very easy to care for.', 15.99, 7, 40, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(22, 'Philodendron', 'Versatile air purifying plant with heart-shaped leaves. Adapts well to various light conditions.', 26.99, 7, 32, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(23, 'ZZ Plant', 'Extremely hardy plant that survives in low light and requires little water. Excellent air purifier.', 34.99, 7, 25, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(24, 'Amazon Sword', 'Popular aquatic plant for aquariums. Provides excellent coverage for fish and helps maintain water quality.', 12.99, 8, 35, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(25, 'Anubias', 'Hardy aquatic plant that grows well in low light. Perfect for beginner aquarium enthusiasts.', 14.99, 8, 30, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(26, 'Cabomba', 'Beautiful feathery aquatic plant that oxygenates water. Fast-growing and provides shelter for fish.', 11.99, 8, 40, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(27, 'Duckweed', 'Floating aquatic plant that helps control algae growth. Excellent for natural water filtration.', 8.99, 8, 50, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(28, 'Hydrilla', 'Oxygenating aquatic plant that grows rapidly. Helps maintain ecological balance in water bodies.', 9.99, 8, 45, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(29, 'Lotus', 'Sacred aquatic plant with beautiful flowers. Symbolizes purity and enlightenment in many cultures.', 25.99, 8, 15, 1, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(30, 'Umbrella Palm', 'Semi-aquatic plant perfect for pond edges. Adds vertical interest to water gardens.', 18.99, 8, 20, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(31, 'Water Lettuce', 'Floating aquatic plant with rosette formation. Helps shade water and reduce algae growth.', 10.99, 8, 35, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(32, 'Water Lily', 'Classic aquatic plant with stunning floating flowers. Perfect for ponds and water features.', 22.99, 8, 18, 1, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(33, 'Bougainvillea', 'Vibrant flowering plant with paper-like bracts. Drought-tolerant and perfect for warm climates.', 28.99, 4, 25, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(34, 'Chrysanthemum', 'Popular flowering plant available in various colors. Blooms profusely in fall season.', 16.99, 4, 30, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(35, 'Ixora', 'Tropical flowering shrub with clusters of small flowers. Blooms throughout the year in warm climates.', 23.99, 4, 22, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(36, 'Jasmine', 'Fragrant flowering plant with white blossoms. Used in perfumes and teas. Climbs beautifully.', 19.99, 4, 28, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(37, 'Marigold', 'Bright flowering plant with pest-repelling properties. Easy to grow from seeds.', 12.99, 4, 40, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(38, 'Petunia', 'Colorful flowering plant perfect for hanging baskets and containers. Blooms throughout summer.', 14.99, 4, 35, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(39, 'Sunflower', 'Cheerful flowering plant with large yellow blooms. Follows the sun throughout the day.', 18.99, 4, 20, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(40, 'Zinnia', 'Easy-to-grow flowering plant with bright, daisy-like blooms. Attracts butterflies and pollinators.', 13.99, 4, 38, 0, '2025-11-07 17:28:48', '2025-11-07 17:28:48'),
(41, 'Banana Plant', 'Tropical fruit plant that grows rapidly in warm climates. Produces sweet, nutritious fruits.', 35.99, 3, 15, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(42, 'Guava Tree', 'Tropical fruit tree with delicious aromatic fruits. Rich in vitamin C and antioxidants.', 42.99, 3, 12, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(43, 'Jujube', 'Drought-tolerant fruit tree producing sweet, date-like fruits. Hardy and easy to grow.', 38.99, 3, 18, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(44, 'Litchi Tree', 'Tropical fruit tree with sweet, fragrant fruits. Requires warm, humid climate to thrive.', 55.99, 3, 10, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(45, 'Mango Tree', 'King of fruits! Tropical tree producing sweet, juicy mangoes. Takes few years to fruit.', 65.99, 3, 8, 1, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(46, 'Olive Tree', 'Mediterranean fruit tree with silvery leaves. Produces olives and olive oil. Drought-tolerant.', 49.99, 3, 14, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(47, 'Papaya Tree', 'Fast-growing tropical tree producing sweet, orange-fleshed fruits. Rich in digestive enzymes.', 32.99, 3, 16, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(48, 'Pomegranate', 'Beautiful fruit tree with red flowers and fruits. Symbol of fertility and abundance.', 44.99, 3, 13, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(49, 'Star Fruit', 'Tropical fruit tree producing star-shaped fruits. Sweet and tangy flavor, rich in vitamin C.', 39.99, 3, 11, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(50, 'Bottlebrush', 'Unique flowering plant with brush-like red flowers. Attracts hummingbirds and pollinators.', 27.99, 9, 20, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(51, 'Croton', 'Colorful garden plant with vibrant, multicolored leaves. Adds tropical flair to gardens.', 21.99, 9, 25, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(52, 'Duranta', 'Ornamental shrub with purple flowers and golden berries. Fast-growing and drought-tolerant.', 24.99, 9, 18, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(53, 'Ficus', 'Versatile garden plant available as trees or shrubs. Excellent for hedges and privacy screens.', 35.99, 9, 22, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(54, 'Frangipani', 'Tropical tree with fragrant, beautiful flowers. Symbol of immortality in some cultures.', 42.99, 9, 12, 1, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(55, 'Oleander', 'Evergreen shrub with showy flowers. Drought-tolerant but all parts are poisonous if ingested.', 19.99, 9, 28, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(56, 'Tecoma', 'Fast-growing shrub with trumpet-shaped yellow flowers. Blooms throughout warm months.', 22.99, 9, 24, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(57, 'Calathea', 'Beautiful indoor plant with patterned leaves that move throughout the day. Prefers humidity.', 31.99, 1, 26, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(58, 'Dracaena', 'Popular indoor plant with striped leaves. Very adaptable and purifies indoor air effectively.', 28.99, 1, 32, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(59, 'Anthurium', 'Tropical ornamental plant with glossy heart-shaped leaves and colorful spathes.', 36.99, 10, 20, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(60, 'Aralia', 'Elegant ornamental plant with fine, lacy foliage. Perfect for adding texture to indoor spaces.', 29.99, 10, 18, 0, '2025-11-07 17:28:57', '2025-11-07 17:28:57'),
(61, 'Caladium', 'Ornamental plant with heart-shaped, colorful leaves. Grown for its spectacular foliage.', 25.99, 10, 22, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(62, 'Coleus', 'Colorful ornamental plant with vibrant patterned leaves. Easy to grow from cuttings.', 16.99, 10, 35, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(63, 'Cordyline', 'Ornamental plant with sword-shaped leaves in various colors. Adds architectural interest.', 27.99, 10, 24, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(64, 'Monstera', 'Popular ornamental plant with unique split leaves. Also known as Swiss Cheese Plant.', 44.99, 10, 16, 1, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(65, 'Syngonium', 'Versatile ornamental plant with arrow-shaped leaves. Easy to care for and fast-growing.', 23.99, 10, 28, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(66, 'Ashwagandha', 'Ancient medicinal herb known as Indian ginseng. Reduces stress and improves vitality.', 18.99, 6, 30, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(67, 'Curry Leaf', 'Aromatic medicinal plant used in cooking and traditional medicine. Promotes hair health.', 14.99, 6, 35, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(68, 'Ginger', 'Medicinal rhizome with anti-inflammatory properties. Used in cooking and traditional medicine.', 12.99, 6, 40, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(69, 'Lemongrass', 'Aromatic medicinal grass with citrus scent. Natural mosquito repellent and digestive aid.', 11.99, 6, 38, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(70, 'Mint', 'Refreshing medicinal herb with cooling properties. Aids digestion and relieves nausea.', 9.99, 6, 45, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(71, 'Neem', 'Powerful medicinal tree with antibacterial properties. Used in Ayurvedic medicine for centuries.', 22.99, 6, 20, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(72, 'Thankuni', 'Medicinal creeping plant used in traditional medicine. Improves memory and brain function.', 13.99, 6, 32, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(73, 'Turmeric', 'Golden medicinal rhizome with powerful anti-inflammatory properties. Natural healing agent.', 15.99, 6, 36, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(74, 'Aster', 'Beautiful seasonal flower that blooms in fall. Available in various colors including purple and pink.', 17.99, 11, 25, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(75, 'Balsam', 'Seasonal flowering plant with spurred petals. Blooms in summer and early fall.', 14.99, 11, 28, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(76, 'Calendula', 'Seasonal medicinal flower with orange and yellow blooms. Has healing properties for skin.', 16.99, 11, 30, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(77, 'Cosmos', 'Delicate seasonal flowers with fern-like foliage. Blooms from summer until first frost.', 15.99, 11, 32, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(78, 'Dahlia', 'Stunning seasonal flowers with intricate petal formations. Available in wide color range.', 24.99, 11, 18, 1, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(79, 'Pansy', 'Cool-season flowers with face-like patterns. Perfect for winter and spring gardens.', 13.99, 11, 35, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(80, 'Portulaca', 'Drought-tolerant seasonal succulent with colorful flowers. Thrives in hot, sunny conditions.', 12.99, 11, 38, 0, '2025-11-07 17:29:07', '2025-11-07 17:29:07'),
(81, 'Barrel Cactus', 'Round succulent with prominent ribs and spines. Very drought-tolerant and low maintenance.', 19.99, 5, 21, 0, '2025-11-07 17:29:21', '2025-11-07 23:16:53'),
(82, 'Haworthia', 'Small succulent with striped, windowed leaves. Perfect for terrariums and small spaces.', 16.99, 5, 27, 0, '2025-11-07 17:29:21', '2025-11-26 14:19:49'),
(83, 'Kalanchoe', 'Flowering succulent with clusters of small blooms. Easy to care for and propagates easily.', 21.99, 5, 24, 0, '2025-11-07 17:29:21', '2025-11-07 17:29:21'),
(84, 'Moon Cactus', 'Colorful grafted cactus with bright top. Popular for its vibrant colors and unique appearance.', 17.99, 5, 25, 0, '2025-11-07 17:29:21', '2025-11-26 15:03:09'),
(85, 'Opuntia', 'Prickly pear cactus with flat pads and edible fruits. Drought-tolerant and very hardy.', 23.99, 5, 20, 0, '2025-11-07 17:29:21', '2025-11-07 17:29:21'),
(86, 'Sedum', 'Versatile succulent ground cover with various forms. Excellent for rock gardens and green roofs.', 18.99, 5, 30, 0, '2025-11-07 17:29:21', '2025-11-07 17:29:21'),
(87, 'String of Pearls', 'Unique trailing succulent with bead-like leaves. Perfect for hanging baskets and shelves.', 26.99, 5, 18, 1, '2025-11-07 17:29:21', '2025-11-07 17:29:21');

-- --------------------------------------------------------

--
-- Stand-in structure for view `product_catalog`
-- (See below for the actual view)
--
CREATE TABLE `product_catalog` (
`id` int(11)
,`name` varchar(255)
,`description` text
,`price` decimal(10,2)
,`stock_quantity` int(11)
,`featured` tinyint(1)
,`created_at` timestamp
,`category_name` varchar(100)
,`category_description` text
,`primary_image` varchar(255)
);

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `is_primary`, `created_at`) VALUES
(1, 1, 'images/products/indoor/fiddle_leaf_fig.jpg', 1, '2025-11-07 17:29:30'),
(3, 3, 'images/products/air_purifyring/peace_lily.jpg', 1, '2025-11-07 17:29:30'),
(4, 4, 'images/products/outdoor/maple_tree.jpg', 1, '2025-11-07 17:29:30'),
(5, 5, 'images/products/outdoor/oak_tree.jpg', 1, '2025-11-07 17:29:30'),
(9, 9, 'images/products/flowering/orchid.jpg', 1, '2025-11-07 17:29:30'),
(10, 10, 'images/products/flowering/rose.jpg', 1, '2025-11-07 17:29:30'),
(11, 11, 'images/products/flowering/hibiscus.jpg', 1, '2025-11-07 17:29:30'),
(12, 12, 'images/products/succulents/aloe_vera.jpg', 1, '2025-11-07 17:29:30'),
(13, 13, 'images/products/succulents/jade_plant.jpg', 1, '2025-11-07 17:29:30'),
(14, 14, 'images/products/succulents/echeveria.jpg', 1, '2025-11-07 17:29:30'),
(15, 15, 'images/products/madicinal/tulsi.jpeg', 1, '2025-11-07 17:29:30'),
(19, 19, 'images/products/air_purifyring/areca_palm.png', 1, '2025-11-07 17:29:30'),
(20, 20, 'images\\products\\air_purifyring\\bambopalm.jpg', 1, '2025-11-07 17:29:30'),
(93, 81, 'images/products/succulents/barrel_cactus.jpg', 1, '2025-11-26 12:50:59'),
(94, 82, 'images\\products\\succulents\\Haworthia.jpg\"', 1, '2025-11-26 12:52:22'),
(95, 83, 'images\\products\\succulents\\Kalanchoe.jpg\"', 1, '2025-11-26 12:53:17'),
(96, 84, 'images\\products\\succulents\\moon_cactus.jpg\"', 1, '2025-11-26 12:54:05'),
(97, 85, 'images\\products\\succulents\\opuntia.webp\"', 1, '2025-11-26 12:54:40'),
(98, 86, 'images\\products\\succulents\\Sedums.jpg\"', 1, '2025-11-26 12:55:21'),
(99, 87, 'images\\products\\succulents\\string_of_pearls.png\"', 1, '2025-11-26 12:55:58'),
(100, 61, 'images\\products\\ornamental\\caladium.jpg\"', 1, '2025-11-26 12:56:48'),
(101, 62, 'images\\products\\ornamental\\coleus.jpg\"', 1, '2025-11-26 12:57:36'),
(102, 63, 'images\\products\\ornamental\\cordyline.jpg\"', 1, '2025-11-26 12:58:19'),
(103, 64, 'images\\products\\ornamental\\monstera.jpg\"', 1, '2025-11-26 12:59:03'),
(104, 65, 'images\\products\\ornamental\\syngonium.jpg\"', 1, '2025-11-26 12:59:38'),
(105, 66, 'images\\products\\madicinal\\ashwagandha.jpg\"', 1, '2025-11-26 13:00:35'),
(106, 67, 'images\\products\\madicinal\\Curry-Leaf.jpg\"', 1, '2025-11-26 13:02:21'),
(107, 68, 'images\\products\\madicinal\\ginger.jpg\"', 1, '2025-11-26 13:03:08'),
(108, 69, 'images\\products\\madicinal\\lemongrass.jpg\"', 1, '2025-11-26 13:03:57'),
(109, 70, 'images\\products\\madicinal\\mint.jpg\"', 1, '2025-11-26 13:05:03'),
(110, 71, 'images\\products\\madicinal\\neem2.jpg\"', 1, '2025-11-26 13:06:16'),
(111, 72, 'images\\products\\madicinal\\thankuni.jpg\"', 1, '2025-11-26 13:06:41'),
(112, 73, 'images\\products\\madicinal\\turmeric.jpg\"', 1, '2025-11-26 13:07:14'),
(113, 74, 'images\\products\\seasonal\\aster.jpg\"', 1, '2025-11-26 13:07:56'),
(114, 75, 'images\\products\\seasonal\\balsam.jpg\"', 1, '2025-11-26 13:08:38'),
(115, 76, 'images\\products\\seasonal\\calendula.jpg\"', 1, '2025-11-26 13:09:09'),
(116, 34, 'images\\products\\seasonal\\chrysanthemum.jpg\"', 1, '2025-11-26 13:09:31'),
(117, 77, 'images\\products\\seasonal\\cosmos.jpg\"', 1, '2025-11-26 13:09:52'),
(118, 78, 'images\\products\\seasonal\\dahlia.jpg\"', 1, '2025-11-26 13:10:15'),
(119, 37, 'images\\products\\seasonal\\marigold-plant.jpg\"', 1, '2025-11-26 13:10:47'),
(120, 79, 'images\\products\\seasonal\\pansy.jpg\"', 1, '2025-11-26 13:11:36'),
(121, 80, 'images\\products\\seasonal\\portulaca.jpg\"', 1, '2025-11-26 13:12:23'),
(122, 40, 'images\\products\\seasonal\\zinnia.jpg\"', 1, '2025-11-26 13:13:10'),
(123, 7, 'images\\products\\fruits\\apple.jpg\"', 1, '2025-11-26 13:13:42'),
(124, 41, 'images\\products\\fruits\\bananas.jpg\"', 1, '2025-11-26 13:14:02'),
(125, 42, 'images\\products\\fruits\\guava.jpg\"', 1, '2025-11-26 13:14:36'),
(126, 43, 'images\\products\\fruits\\jujube.jpg\"', 1, '2025-11-26 13:15:02'),
(127, 6, 'images\\products\\fruits\\lemon.jpg\"', 1, '2025-11-26 13:15:25'),
(128, 44, 'images\\products\\fruits\\litchi.jpg\"', 1, '2025-11-26 13:16:54'),
(129, 45, 'images\\products\\fruits\\Mangoes.jpg\"', 1, '2025-11-26 13:17:25'),
(130, 46, 'images\\products\\fruits\\olive.jpg\"', 1, '2025-11-26 13:17:53'),
(131, 8, 'images\\products\\fruits\\orange.jpg\"', 1, '2025-11-26 13:18:22'),
(132, 47, 'images\\products\\fruits\\papaya.jpg\"', 1, '2025-11-26 13:18:45'),
(133, 48, 'images\\products\\fruits\\pomegranate.jpg\"', 1, '2025-11-26 13:19:14'),
(134, 49, 'images\\products\\fruits\\star_fruit.jpg\"', 1, '2025-11-26 13:19:38'),
(135, 20, 'images\\products\\garden\\bamboo_palm.jpg\"', 1, '2025-11-26 13:20:29'),
(136, 50, 'images\\products\\garden\\bottlebrush.jpg\"', 1, '2025-11-26 13:20:48'),
(137, 33, 'images\\products\\garden\\bougainvillea.jpg\"', 1, '2025-11-26 13:21:08'),
(138, 51, 'images\\products\\garden\\croton.jpg\"', 1, '2025-11-26 13:21:40'),
(139, 52, 'images\\products\\garden\\duranta.jpg\"', 1, '2025-11-26 13:22:05'),
(140, 53, 'images\\products\\garden\\ficus.jpg\"', 1, '2025-11-26 13:22:24'),
(141, 54, 'images\\products\\garden\\frangipani.jpg\"', 1, '2025-11-26 13:22:51'),
(142, 35, 'images\\products\\garden\\ixora.jpg\"', 1, '2025-11-26 13:23:22'),
(143, 55, 'images\\products\\garden\\oleander.jpg\"', 1, '2025-11-26 13:24:09'),
(144, 56, 'images\\products\\garden\\tecoma.jpg\"', 1, '2025-11-26 13:24:36'),
(145, 18, 'images\\products\\indoor\\aglaonema.jpg\"', 1, '2025-11-26 13:25:21'),
(146, 57, 'images\\products\\indoor\\calathea.jpg\"', 1, '2025-11-26 13:25:41'),
(147, 51, 'images\\products\\indoor\\croton.jpg\"', 1, '2025-11-26 13:26:10'),
(148, 58, 'images\\products\\indoor\\dracaena.jpg\"', 1, '2025-11-26 13:26:56'),
(150, 21, 'images\\products\\indoor\\money_plant.jpg\"', 1, '2025-11-26 13:28:02'),
(151, 3, 'images\\products\\indoor\\peace_lily.jpg\"', 1, '2025-11-26 13:28:24'),
(152, 17, 'images\\products\\indoor\\Rubber_Tree_BB.jpg\"', 1, '2025-11-26 13:29:18'),
(153, 2, 'images\\products\\indoor\\snake_plant.jpg\"', 1, '2025-11-26 13:29:48'),
(154, 16, 'images\\products\\indoor\\spider_plant.jpg\"', 1, '2025-11-26 13:30:24'),
(155, 2, 'images\\products\\indoor\\snalke_plant.jpg\"', 0, '2025-11-26 13:30:51'),
(156, 23, 'images\\products\\indoor\\zz_plant.jpg\"', 1, '2025-11-26 13:32:15'),
(157, 59, 'images\\products\\ornamental\\anthuriu.jpg\"', 1, '2025-11-26 13:33:13'),
(158, 60, 'images\\products\\ornamental\\aralia.jpg\"', 1, '2025-11-26 13:33:34'),
(160, 22, 'images\\products\\air_purifyring\\philodendron.jpg\"', 1, '2025-11-26 13:35:24'),
(161, 24, 'images\\products\\aquatic\\amazon_sword.jpg\"', 1, '2025-11-26 13:36:22'),
(162, 25, 'images\\products\\aquatic\\anubias.jpg\"', 1, '2025-11-26 13:36:51'),
(163, 26, 'images\\products\\aquatic\\cabomba.jpg\"', 1, '2025-11-26 13:37:12'),
(164, 27, 'images\\products\\aquatic\\duckweed.jpg\"', 1, '2025-11-26 13:37:39'),
(165, 28, 'images\\products\\aquatic\\hydrilla.jpg\"', 1, '2025-11-26 13:38:10'),
(166, 29, 'images\\products\\aquatic\\lotus.jpg\"', 1, '2025-11-26 13:38:43'),
(167, 30, 'images\\products\\aquatic\\umbrella_palm.jpg\"', 1, '2025-11-26 13:39:15'),
(168, 31, 'images\\products\\aquatic\\water_lettuce.jpg\"', 1, '2025-11-26 13:39:40'),
(169, 32, 'images\\products\\aquatic\\water_lily.jpg\"', 1, '2025-11-26 13:40:00'),
(170, 36, 'images\\products\\flowering\\jasmine.jpg\"', 1, '2025-11-26 13:40:42'),
(171, 38, 'images\\products\\flowering\\petunia.jpg\"', 1, '2025-11-26 13:41:11'),
(172, 39, 'images\\products\\flowering\\sunflower.jpg\"', 1, '2025-11-26 13:41:32');

-- --------------------------------------------------------

--
-- Stand-in structure for view `product_performance`
-- (See below for the actual view)
--
CREATE TABLE `product_performance` (
`id` int(11)
,`name` varchar(255)
,`price` decimal(10,2)
,`category` varchar(100)
,`stock_quantity` int(11)
,`times_ordered` bigint(21)
,`total_quantity_sold` decimal(32,0)
,`total_revenue` decimal(42,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_reviews`
--

INSERT INTO `product_reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 5, 'Beautiful plant! Arrived in perfect condition and has been growing well in my office. Highly recommended!', 'approved', '2025-11-07 17:30:06', '2025-11-07 17:30:06'),
(2, 3, 4, 4, 'The maple tree is healthy and well-packaged. It\'s starting to show new growth already. Delivery was a bit slow though.', 'approved', '2025-11-07 17:30:06', '2025-11-07 17:30:06'),
(3, 2, 12, 5, 'Perfect aloe plant! Already used the gel for minor burns and it worked wonderfully. Very healthy plant.', 'approved', '2025-11-07 17:30:06', '2025-11-07 17:30:06');

-- --------------------------------------------------------

--
-- Stand-in structure for view `sales_report`
-- (See below for the actual view)
--
CREATE TABLE `sales_report` (
`sale_date` date
,`order_count` bigint(21)
,`total_revenue` decimal(32,2)
,`average_order_value` decimal(14,6)
,`unique_customers` bigint(21)
);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `content` text NOT NULL,
  `rating` int(11) DEFAULT 5 CHECK (`rating` >= 1 and `rating` <= 5),
  `status` enum('pending','approved') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `user_id`, `content`, `rating`, `status`, `created_at`) VALUES
(1, 2, 'The plants I ordered arrived in perfect condition and have been thriving in my home. The packaging was excellent and the customer service was very helpful. Highly recommended!', 5, 'approved', '2025-11-07 17:30:25'),
(2, 3, 'Excellent quality trees and helpful customer service. The delivery was faster than expected and the plants were healthy. Will definitely order again for my garden project.', 5, 'approved', '2025-11-07 17:30:25'),
(3, NULL, 'Beautiful succulents at reasonable prices. My order arrived quickly and all plants were in great condition. The care instructions provided were very helpful.', 4, 'approved', '2025-11-07 17:30:25'),
(4, NULL, 'I was hesitant to order plants online, but Eco-Sphere exceeded my expectations. The fiddle leaf fig I ordered is absolutely gorgeous and arrived perfectly packaged.', 5, 'approved', '2025-11-07 17:30:25'),
(5, 2, 'Great variety of plants and excellent customer support. They helped me choose the right plants for my apartment lighting conditions. Very satisfied with my purchase!', 5, 'approved', '2025-11-07 17:30:25');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('admin','customer','pending_admin') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `first_name`, `last_name`, `address`, `phone`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@ecosphere.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Eco', 'Admin', NULL, NULL, 'admin', '2025-11-07 17:28:32', '2025-11-07 17:28:32'),
(2, 'demo', 'demo@ecosphere.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Demo', 'Customer', NULL, NULL, 'customer', '2025-11-07 17:28:32', '2025-11-10 05:18:52'),
(3, 'john_doe', 'john@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'John', 'Doe', NULL, NULL, 'customer', '2025-11-07 17:28:32', '2025-11-07 17:28:32'),
(4, 'Rakib', 'rsrakibulhasan62@gmail.com', '$2y$10$RSZTpkzg1Q94BKVn7OHaW.sRvn7BKJpn7.vwgdwGjh5Au5rxEYv1e', 'Md. Rakibul Hasan', 'Rakib', NULL, NULL, 'customer', '2025-11-07 17:28:32', '2025-11-07 22:15:08');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `user_id`, `product_id`, `created_at`) VALUES
(1, 2, 1, '2025-11-07 17:30:53'),
(2, 2, 7, '2025-11-07 17:30:53'),
(3, 3, 9, '2025-11-07 17:30:53'),
(4, 3, 16, '2025-11-07 17:30:53');

-- --------------------------------------------------------

--
-- Structure for view `order_summary`
--
DROP TABLE IF EXISTS `order_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `order_summary`  AS SELECT `o`.`id` AS `id`, `o`.`order_number` AS `order_number`, `o`.`name` AS `customer_name`, `o`.`email` AS `email`, `o`.`total` AS `total`, `o`.`status` AS `status`, `o`.`payment_method` AS `payment_method`, `o`.`created_at` AS `created_at`, count(`oi`.`id`) AS `item_count`, sum(`oi`.`quantity`) AS `total_quantity` FROM (`orders` `o` left join `order_items` `oi` on(`o`.`id` = `oi`.`order_id`)) GROUP BY `o`.`id` ;

-- --------------------------------------------------------

--
-- Structure for view `product_catalog`
--
DROP TABLE IF EXISTS `product_catalog`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `product_catalog`  AS SELECT `p`.`id` AS `id`, `p`.`name` AS `name`, `p`.`description` AS `description`, `p`.`price` AS `price`, `p`.`stock_quantity` AS `stock_quantity`, `p`.`featured` AS `featured`, `p`.`created_at` AS `created_at`, `c`.`name` AS `category_name`, `c`.`description` AS `category_description`, `pi`.`image_url` AS `primary_image` FROM ((`products` `p` left join `categories` `c` on(`p`.`category_id` = `c`.`id`)) left join `product_images` `pi` on(`p`.`id` = `pi`.`product_id` and `pi`.`is_primary` = 1)) ;

-- --------------------------------------------------------

--
-- Structure for view `product_performance`
--
DROP TABLE IF EXISTS `product_performance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `product_performance`  AS SELECT `p`.`id` AS `id`, `p`.`name` AS `name`, `p`.`price` AS `price`, `c`.`name` AS `category`, `p`.`stock_quantity` AS `stock_quantity`, count(`oi`.`id`) AS `times_ordered`, sum(`oi`.`quantity`) AS `total_quantity_sold`, sum(`oi`.`quantity` * `oi`.`price`) AS `total_revenue` FROM (((`products` `p` left join `order_items` `oi` on(`p`.`id` = `oi`.`product_id`)) left join `categories` `c` on(`p`.`category_id` = `c`.`id`)) left join `orders` `o` on(`oi`.`order_id` = `o`.`id` and `o`.`status` <> 'cancelled')) GROUP BY `p`.`id` ;

-- --------------------------------------------------------

--
-- Structure for view `sales_report`
--
DROP TABLE IF EXISTS `sales_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `sales_report`  AS SELECT cast(`o`.`created_at` as date) AS `sale_date`, count(`o`.`id`) AS `order_count`, sum(`o`.`total`) AS `total_revenue`, avg(`o`.`total`) AS `average_order_value`, count(distinct `o`.`user_id`) AS `unique_customers` FROM `orders` AS `o` WHERE `o`.`status` <> 'cancelled' GROUP BY cast(`o`.`created_at` as date) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_blog_author` (`author_id`),
  ADD KEY `idx_blog_created` (`created_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inquiries`
--
ALTER TABLE `inquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_inquiries_status` (`status`),
  ADD KEY `idx_inquiries_created` (`created_at`);

--
-- Indexes for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `idx_orders_user` (`user_id`),
  ADD KEY `idx_orders_status` (`status`),
  ADD KEY `idx_orders_created` (`created_at`),
  ADD KEY `idx_orders_payment` (`payment_method`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_items_order` (`order_id`),
  ADD KEY `idx_order_items_product` (`product_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_token` (`token`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_products_category` (`category_id`),
  ADD KEY `idx_products_featured` (`featured`),
  ADD KEY `idx_products_price` (`price`),
  ADD KEY `idx_products_stock` (`stock_quantity`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_testimonials_status` (`status`),
  ADD KEY `idx_testimonials_rating` (`rating`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_email` (`email`),
  ADD KEY `idx_users_username` (`username`),
  ADD KEY `idx_users_role` (`role`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_wishlist` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `inquiries`
--
ALTER TABLE `inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD CONSTRAINT `blog_posts_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `inquiries`
--
ALTER TABLE `inquiries`
  ADD CONSTRAINT `inquiries_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_reviews_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
