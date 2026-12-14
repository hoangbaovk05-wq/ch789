# ch789

Bài tập chương 7, 8, 9 (Murach's Java Servlets and JSP): Cookies & Sessions, EL, JSTL.

## Chức năng
- `/loadProducts`: danh sách album (JSTL `c:forEach`), lời chào từ cookie `firstNameCookie`.
- `/download`: đăng ký tải về, lưu cookie 3 năm, xem / xóa cookie.
- `/cart`: giỏ hàng lưu trong session (thêm, cập nhật, xóa, checkout).
- `/emailList`: đăng ký email, trang cảm ơn dùng EL (`sessionScope`, `requestScope`, `initParam`).

## Chạy
```
mvn clean package
docker build -t ch789 . && docker run -p 8080:8080 ch789
```
Hoặc copy `target/ch789.war` vào `webapps/ROOT.war` của Tomcat 10.1+/11.

## Nguồn tham khảo
Mã nguồn gốc: https://github.com/TngocNhut/Nhat-btc789-ltweb
Bản tải về được đổi tên dự án Maven và file WAR thành ch789.

## Render
Tạo Web Service từ repository này, chọn nhánh main và runtime Docker.
Dockerfile: ./Dockerfile. Health check: /loadProducts. Ứng dụng nghe cổng 8080.
Không cần Build Command hoặc Start Command riêng.
Dữ liệu đăng ký email hiện lưu trong file và có thể mất khi Render khởi động lại hoặc triển khai lại.
