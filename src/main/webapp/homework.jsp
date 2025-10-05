<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/common/header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Cloud's Page</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>
    <section class="homework">
        <div class="form-add">
            <h2>Thêm Bài Tập</h2>
            <form action="homeWork" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label>Title:</label>
                    <input type="text" name="title" required><br>
                </div>

                <div class="form-group">
                    <label>Link Bài Tập:</label>
                    <input type="text" name="link" required><br>
                </div>

                <div class="form-group">
                    <label>Link Hình Ảnh:</label>
                    <input type="text" name="image"><br>
                </div>

                <div class="form-group">
                    <label>Mô tả:</label>
                    <textarea name="desc" rows="3" required></textarea><br>
                </div>

                <div class="form-group">
                    <label>Mật khẩu:</label>
                    <input type="password" name="password" required><br>
                </div>

                <input type="submit" value="Thêm Bài Tập">
            </form>
        </div>
        <div class="hwBody">
            <h2>Bài tập của tôi</h2>
            <c:forEach var="homework" items="${homeWorks}">
                <div class="cloud">
                    <a href="${homework.url}" class="card">
                        <img src="${homework.image}" alt="${homework.title}">
                        <div class="detail">${homework.title}</div>
                    </a>
                    <p class="desc">${homework.description}</p>
                    <form action="homeWork" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="url" value="${homework.url}">
                        <label>Mật khẩu:</label>
                        <input type="password" name="pw" required><br>
                        <input type="submit" value="Delete">
                    </form>
                </div>
            </c:forEach>
        </div>
    </section>
    <%@ include file="/common/footer.jsp" %>
</body>
</html>
