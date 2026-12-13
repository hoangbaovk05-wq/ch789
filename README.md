# Nhat-btc789-ltweb

Bài tập chương 7, 8, 9 (Murach's Java Servlets and JSP): Cookies & Sessions, EL, JSTL.

## Chức năng
- `/loadProducts`: danh sách album (JSTL `c:forEach`), lời chào từ cookie `firstNameCookie`.
- `/download`: đăng ký tải về, lưu cookie 3 năm, xem / xóa cookie.
- `/cart`: giỏ hàng lưu trong session (thêm, cập nhật, xóa, checkout).
- `/emailList`: đăng ký email, trang cảm ơn dùng EL (`sessionScope`, `requestScope`, `initParam`).

## Chạy
```
mvn clean package
docker build -t btc789 . && docker run -p 8080:8080 btc789
```
Hoặc copy `target/btc789.war` vào `webapps/ROOT.war` của Tomcat 10.1+/11.
