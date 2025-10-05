<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="footer">
    <div class="footer-container">
        <!-- Cột 1: About -->
        <div class="footer-section">
            <h3>Về Website</h3>
            <p>Đây là trang web cá nhân bao gồm thông tin cá nhân và các bài tập lập trình Web</p>
        </div>

        <!-- Cột 2: Liên kết nhanh -->
        <div class="footer-section">
            <h3>Liên kết nhanh</h3>
            <ul>
                <li><a href="<%= request.getContextPath() %>/homePage">Trang chủ</a></li>
                <li><a href="<%= request.getContextPath() %>/homeWork">Bài tập</a></li>
            </ul>
        </div>

        <!-- Cột 3: Liên hệ -->
        <div class="footer-section">
            <h3>Liên hệ</h3>
            <p>Email: <a href="vmthuyvan25@gmail.com">vmthuyvan25@gmail.com</a></p>
            <p>Điện thoại: 077 217 4947</p>
            <p>Địa chỉ: TP. Hồ Chí Minh</p>
        </div>

        <!-- Cột 4: Mạng xã hội -->
        <div class="footer-section">
            <h3>Kết nối</h3>
            <div class="social-links">
                <a href="https://www.facebook.com/vominhthuyvan">Facebook</a> |
                <a href="https://www.instagram.com/vmih_tcloud/">Instagram</a>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <p>&copy; 2025 - Website Bài Tập của tui 😎. All rights reserved.</p>
    </div>
</footer>

<link rel="stylesheet" href="styles/footer.css">
