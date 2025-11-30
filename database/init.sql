-- Create database
CREATE DATABASE IF NOT EXISTS hotel_booking;
USE hotel_booking;

-- Create hotels table
CREATE TABLE IF NOT EXISTS hotels (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  type ENUM('hotel', 'pool_villa') NOT NULL,
  description TEXT,
  location VARCHAR(255),
  price_per_night DECIMAL(10, 2) NOT NULL,
  max_guests INT NOT NULL,
  amenities TEXT,
  image_url VARCHAR(500),
  rating DECIMAL(3, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create bookings table
CREATE TABLE IF NOT EXISTS bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hotel_id INT NOT NULL,
  customer_name VARCHAR(255) NOT NULL,
  customer_email VARCHAR(255) NOT NULL,
  customer_phone VARCHAR(20),
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  guests INT NOT NULL,
  total_price DECIMAL(10, 2) NOT NULL,
  status ENUM('pending', 'confirmed', 'cancelled') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE
);

-- Insert sample hotels data
INSERT INTO hotels (name, type, description, location, price_per_night, max_guests, amenities, image_url, rating) VALUES
('Hilton Pattaya', 'hotel', 'โรงแรมหรู 5 ดาวติดทะเล วิวสวยงามของอ่าวพัทยา มีสระว่ายน้ำบนชั้นดาดฟ้า ห้องอาหารระดับโลก และฟิตเนสครบครัน', 'North Pattaya Beach', 4500.00, 2, 'Free WiFi, Swimming Pool, Fitness Center, Restaurant, Bar, Spa, Beach Access', 'https://images.unsplash.com/photo-1566073771259-6a8506099945', 4.8),

('Centara Grand Mirage Beach Resort', 'hotel', 'รีสอร์ทครอบครัวสุดหรู มีสวนน้ำขนาดใหญ่ กิจกรรมสำหรับเด็ก ห้องพักกว้างขวาง และบริการระดับ 5 ดาว', 'Wong Amat Beach', 3800.00, 4, 'Water Park, Kids Club, Free WiFi, Swimming Pool, Restaurant, Spa, Beach Access, Family Friendly', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb', 4.7),

('Royal Cliff Hotels Group', 'hotel', 'กลุ่มโรงแรมระดับ 5 ดาว บนเนินเขาวิวทะเล มีห้องพักหลากหลายสไตล์ สระว่ายน้ำหลายแห่ง และบริการครบครัน', 'South Pattaya Cliff', 3200.00, 3, 'Free WiFi, Multiple Swimming Pools, Tennis Court, Fitness Center, Restaurants, Spa, Sea View', 'https://images.unsplash.com/photo-1571896349842-33c89424de2d', 4.6),

('Luxury Ocean View Pool Villa', 'pool_villa', 'พูลวิลล่าส่วนตัว 4 ห้องนอน สระว่ายน้ำส่วนตัวขนาดใหญ่ วิวทะเล 180 องศา ครัวครบครัน และพื้นที่พักผ่อนกว้างขวาง เหมาะสำหรับครอบครัวใหญ่', 'Jomtien Beach', 12000.00, 8, 'Private Pool, Sea View, Full Kitchen, BBQ Area, Free WiFi, Smart TV, Washing Machine, Parking', 'https://images.unsplash.com/photo-1580587771525-78b9dba3b914', 4.9),

('Modern Tropical Pool Villa', 'pool_villa', 'วิลล่าสไตล์ทรอปิคอล 3 ห้องนอน สระว่ายน้ำส่วนตัว สวนสวย บรรยากาศเป็นส่วนตัว ใกล้ชายหาด เหมาะสำหรับพักผ่อนกับครอบครัว', 'Na Jomtien', 8500.00, 6, 'Private Pool, Garden, Free WiFi, Kitchen, BBQ, Smart TV, Air Conditioning, Near Beach', 'https://images.unsplash.com/photo-1613490493576-7fde63acd811', 4.8);

-- Insert sample bookings
INSERT INTO bookings (hotel_id, customer_name, customer_email, customer_phone, check_in, check_out, guests, total_price, status) VALUES
(1, 'สมชาย ใจดี', 'somchai@email.com', '081-234-5678', '2024-12-15', '2024-12-17', 2, 9000.00, 'confirmed'),
(4, 'นภา ศรีสวัสดิ์', 'napa@email.com', '089-876-5432', '2024-12-20', '2024-12-23', 6, 36000.00, 'confirmed'),
(2, 'วิชัย มีสุข', 'wichai@email.com', '092-345-6789', '2024-12-10', '2024-12-12', 4, 7600.00, 'confirmed');
