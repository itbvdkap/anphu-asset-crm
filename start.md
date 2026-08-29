# HƯỚNG DẪN KHỞI CHẠY DỰ ÁN SAU KHI RESET MÁY

Chào bạn, sau khi máy tính đã khởi động lại, bạn hãy làm tuần tự theo các bước sau để đưa dự án hoạt động nhé:

### Bước 1: Mở Docker Desktop
1. Bấm phím **Windows** (Start menu), gõ tìm kiếm chữ **Docker Desktop** và mở nó lên.
2. Nếu là lần đầu tiên mở, hãy nhấn "Accept" các điều khoản và bấm "Skip" các hướng dẫn (nếu có).
3. **Quan trọng:** Đợi khoảng 1-2 phút cho đến khi bạn thấy chữ **"Engine running"** hoặc thanh trạng thái chuyển sang màu **xanh lá cây** ở góc dưới bên trái của Docker. (Hãy thu nhỏ Docker xuống thanh taskbar, không được tắt nó).

### Bước 2: Chạy Supabase Local (Cơ sở dữ liệu)
1. Mở lại **VSCode** tại thư mục dự án `E:\HIS\QLTS_TAK\asset\asset-crm-master`.
2. Mở một **Terminal** mới trong VSCode (Phím tắt: `Ctrl` + `~`).
3. Gõ lệnh sau và nhấn Enter:
   ```bash
   npx supabase start
   ```
4. Đợi lệnh chạy xong. Hệ thống sẽ tự động cấu hình Database và nạp dữ liệu mẫu. 
   Khi hoàn tất, nó sẽ in ra một bảng thông số chứa các khóa bảo mật (API URL, anon key, service_role key, ...).

### Bước 3: Cấu hình file .env.local
1. Nhìn vào cột bên trái trong VSCode, tìm hoặc tạo một file tên là `.env.local` ở ngay thư mục gốc của dự án.
2. Mở file đó ra và dán/chỉnh sửa nội dung như sau (Lấy giá trị từ bảng in ra ở Bước 2 để điền vào):

   ```env
   # Điền giá trị lấy từ Terminal sau khi chạy lệnh Supabase Start
   NEXT_PUBLIC_SUPABASE_URL=Điền_giá_trị_API_URL_vào_đây
   SUPABASE_SERVICE_ROLE_KEY=Điền_giá_trị_service_role_key_vào_đây

   # Giữ nguyên 2 dòng này
   NEXTAUTH_URL=http://localhost:3000
   NEXTAUTH_SECRET=chuoi_ky_tu_bao_mat_ngau_nhien_abc_123
   ```
3. Lưu file lại (Ctrl + S).

### Bước 4: Chạy Web Application
1. Vẫn ở Terminal cũ, gõ lệnh sau để khởi động dự án React/Next.js:
   ```bash
   npm run dev
   ```
2. Mở trình duyệt web của bạn (Chrome, Edge...) và truy cập vào địa chỉ: 
   👉 **http://localhost:3000**

Đến đây là dự án đã chạy thành công với dữ liệu mẫu! Nếu có lỗi gì, bạn cứ copy lỗi thả vào chat để tôi sửa giúp nhé.
