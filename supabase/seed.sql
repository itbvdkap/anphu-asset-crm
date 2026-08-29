-- Seed data cho dự án Asset CRM

-- 1. Thêm một số Admin và User mẫu
INSERT INTO users (email, ten_google, phong_ban, ten_chon, role, status) VALUES 
('admin@example.com', 'Admin User', 'Ban Giám Đốc', 'Admin', 'admin_full', 'approved'),
('user1@example.com', 'Nhân viên 1', 'Phòng Khám 1', 'NV 1', 'user_basic', 'approved'),
('user2@example.com', 'Nhân viên 2', 'Phòng Siêu Âm', 'NV 2', 'user_basic', 'approved');

-- 2. Thêm một số tài sản mẫu
INSERT INTO assets (id, name, location, year, quantity, status, person, specific_location, original_price) VALUES 
('TS001', 'Máy siêu âm 4D', 'Phòng Siêu Âm', '2020', 1, 'Đang sử dụng', 'Nguyễn Văn A', 'Góc phải phòng', 500000000),
('TS002', 'Máy đo huyết áp', 'Phòng Khám 1', '2022', 2, 'Đang sử dụng', 'Trần Thị B', 'Bàn bác sĩ', 1500000),
('TS003', 'Máy vi tính Dell', 'Phòng Hành Chính', '2021', 5, 'Đang sử dụng', 'Lê Văn C', 'Khu vực làm việc', 15000000),
('TS004', 'Điều hòa Panasonic', 'Phòng Hồi Sức', '2019', 1, 'Báo hỏng', 'Phạm Thị D', 'Treo tường', 12000000);

-- 3. Thêm một số thông báo mẫu
INSERT INTO notifications (content, start_date, end_date, is_bold, highlight_color, text_color, is_active) VALUES 
('Chào mừng đến với hệ thống Quản lý tài sản (Phiên bản Local)', NOW(), NOW() + INTERVAL '30 days', TRUE, '#fef08a', '#1e3a8a', TRUE);
