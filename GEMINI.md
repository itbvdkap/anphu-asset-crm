# Hướng dẫn Dự án QLTS (Quản lý Tài sản) - Trạm Y tế Tân An Hội

Đây là file tài liệu trung tâm (Project Instructions) lưu trữ toàn bộ cấu trúc, tính năng, kiến trúc kỹ thuật và quy tắc code của dự án. **Tuyệt đối tuân thủ các quy tắc này khi chỉnh sửa code để tránh làm hỏng các tính năng hiện có.**

## 1. Kiến trúc Công nghệ (Tech Stack)
- **Framework:** Next.js 14 (App Router) + TypeScript.
- **Styling:** TailwindCSS v4.
- **Database:** Supabase (PostgreSQL) - Tương tác qua `@supabase/supabase-js`.
- **Authentication:** NextAuth.js (hỗ trợ Google OAuth).
- **Integrations:**
  - **Telegram Bot API:** Xử lý qua Webhook (`/api/telegram/webhook`).
  - **Vercel KV:** Dùng để lưu trữ ID tin nhắn Telegram (chống trùng lặp, cập nhật UI tin nhắn).

## 2. Cấu trúc Thư mục Chính
- `src/app`: Chứa các trang giao diện (Frontend) và API routes (Backend).
  - `(admin)`: Khu vực Dashboard dành cho Quản trị viên.
  - `api`: Các endpoint backend xử lý logic nghiệp vụ và webhook.
  - `lookup`: Trang tra cứu nhanh thông tin tài sản.
- `src/lib`: Chứa logic nghiệp vụ cốt lõi (`assets.ts`, `history.ts`, `telegram.ts`, `supabase.ts`).
- `src/components`: Các UI Component tái sử dụng (Modals, Sidebar, QR Scanner).
- `src/types`: Định nghĩa các interface TypeScript.
- `scripts`: Các file script bảo trì và khởi tạo Database (`schema.sql`).

## 3. Các Tính năng Cốt lõi (Core Features)
1. **Quản lý Tài sản (Assets CRUD):**
   - Theo dõi mác tài sản (ID), tên, vị trí, năm sử dụng, số lượng, tình trạng và nguyên giá.
   - Hỗ trợ mã QR/Barcode để tra cứu nhanh.
2. **Quy trình Phê duyệt (Approval Workflow):**
   - **Báo hỏng (Repair):** Nhân viên gửi yêu cầu -> Đẩy vào `pending_repairs` -> Gửi tin nhắn Telegram -> Admin duyệt/từ chối (qua Web hoặc Bot) -> Chuyển sang `repair_history` -> Cập nhật trạng thái Tài sản.
   - **Kiểm kê (Check):** Tương tự quy trình báo hỏng, lưu vào `pending_checks` và `check_history`.
3. **Tích hợp Telegram Bot:**
   - Tra cứu máy bằng lệnh: `/search [Mã Máy]`.
   - Các nút Inline Keyboard (Duyệt, Từ chối, Cập nhật trạng thái) tương tác trực tiếp với API thông qua Webhook.

## 4. Quy tắc UI/UX (Giao diện)
- **Chủ đề (Theme):** Giao diện tối (Dark Mode) kết hợp phong cách Glassmorphism (làm mờ nền).
- **Màu sắc chủ đạo:** 
  - Indigo/Violet gradients (`linear-gradient(135deg, #6366f1, #8b5cf6)`).
  - Màu nền thường dùng `rgba(255, 255, 255, 0.03)` kết hợp viền mờ.
- **Animations:** Sử dụng Framer Motion hoặc CSS Keyframes tự viết (như `pulse-ring`, `orbit-spin`).
- **Responsive:** Giao diện phải hoạt động tốt trên cả Mobile và Desktop. Các phần tử phức tạp (như Parallax) có thể bị vô hiệu hóa trên Mobile để tối ưu hiệu năng.

## 5. Các Quy tắc Bắt buộc Khi Code (Strict Rules)
1. **Bảo toàn Webhook Telegram:** 
   - Không được thay đổi luồng xử lý callback query trong `src/app/api/telegram/webhook/route.ts` mà không có sự kiểm tra kỹ lưỡng.
   - Khi tạo một yêu cầu báo hỏng/kiểm kê, **phải** lưu Message ID vào Vercel KV (`tg_msg_repair_pending_{id}`) để Bot có thể edit tin nhắn khi Admin duyệt.
2. **Bảo toàn Database Schema:**
   - Bất kỳ thay đổi nào liên quan đến bảng `assets`, `pending_repairs`, `repair_history` phải cập nhật đồng bộ các interface trong `src/types/index.ts`.
3. **Type Safety:** 
   - KHÔNG sử dụng `any` trừ khi làm việc với các object trả về lỗi không xác định từ thư viện thứ 3.
   - Luôn sử dụng các interface đã định nghĩa trong `src/types/index.ts`.
4. **Quyền truy cập (Auth & RLS):**
   - Đảm bảo logic kiểm tra quyền (Admin vs User) trong `src/lib/auth.ts` (`canViewAsset`, `isAdmin`) luôn được gọi trước khi trả về dữ liệu nhạy cảm.
5. **Component Libraries:**
   - Ứng dụng dùng icon từ `lucide-react`.
   - Quét mã QR sử dụng thư viện `html5-qrcode` / `qrcode.react`.
   - Không tự ý thêm thư viện UI lớn (như MUI, AntD) để tránh xung đột với Tailwind CSS hiện tại.

---
*Ghi chú: Tài liệu này đóng vai trò như một bộ "nhớ" (skill) của dự án. Khi AI hỗ trợ lập trình trong thư mục này, hệ thống sẽ tự động đọc và tuân thủ các quy định trên.*