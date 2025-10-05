<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <section class="hero">
        <div class="hero-image">
            <img src="images/avatar.jpg" alt="Traveling the world">
        </div>
        <div class="hero-content">
            <h2>Võ Minh Thùy Vân</h2>
            <p>Ngày sinh: 25/02/2005</p>
            <p>Mã số sinh viên: 23133083</p>
            <p>Khoa: Công nghệ thông tin</p>
            <p>Ngành: Kỹ thuật dữ liệu</p>
            <p>Niên khóa: 2023 - 2027</p>
        </div>
    </section>

    <!-- Content -->
    <section class="content">
        <h1>Về bản thân</h1>
        <p>
            Em là Võ Minh Thùy Vân, sinh viên ngành Kỹ thuật dữ liệu của trường Đại học Sư phạm kỹ thuật TP.HCM.
            Em có niềm yêu thích đặc biệt với dữ liệu – từ việc thu thập, xử lý cho đến phân tích và trực quan hóa. Với em, dữ liệu không chỉ là những con số khô khan, mà còn ẩn chứa những câu chuyện và giá trị thực tiễn. Ước mơ của em là trở thành một Data Analyst, có thể biến dữ liệu thành những thông tin hữu ích, hỗ trợ việc ra quyết định và tạo ra tác động tích cực trong công việc cũng như cuộc sống.
        </p>
    </section>
    <section class="bg_image"></section>
    <section class="skills">
        <h1>Kỹ năng cá nhân</h1>
        <div class="skill-container">
            <div class="skill-card" aria-label="Web Development">
                <div class="skill-icon">🌐</div>
                <div class="skill-body">
                    <h3>Web Development</h3>
                    <p>Có thể làm việc với HTML, CSS và JSP cơ bản, xây dựng luồng xử lý backend, thiết kế class diagram, và phát triển web đơn giản với Servlet.</p>
                </div>
            </div>

            <div class="skill-card" aria-label="AI and Game Logic">
                <div class="skill-icon">🧩</div>
                <div class="skill-body">
                    <h3>AI / Game Logic</h3>
                    <p>Biết ứng dụng các thuật toán tìm kiếm vào bài toán AI, làm game. Từng thực hiện đồ án giải game Sokoban bằng AI.</p>
                </div>
            </div>

            <div class="skill-card" aria-label="Database Management">
                <div class="skill-icon">🗄️</div>
                <div class="skill-body">
                    <h3>Database Management</h3>
                    <p>Có kinh nghiệm làm việc với SQL Server, PostgreSQL, MySQL và MongoDB, cùng kỹ năng tối ưu truy vấn và thiết kế cơ sở dữ liệu hiệu quả.</p>
                </div>
            </div>

            <div class="skill-card" aria-label="Operating Systems and Security Labs">
                <div class="skill-icon">⚙️</div>
                <div class="skill-body">
                    <h3>OS & Security Labs</h3>
                    <p>Thực hiện các lab liên quan đến OS và Security</p>
                </div>
            </div>
        </div>
    </section>
    <section class="bg2_image"></section>
    <section class="cards">
        <h1>Bài tập cá nhân</h1>
        <div class="card-body">
            <c:forEach var="item" items="${homeWorks}">
                <a href="${item.url}" class="card">
                    <img src="${item.image}" alt="${item.title}">
                    <div class="overlay">${item.title}</div>
                </a>
            </c:forEach>
    </section>
</body>
<%@ include file="/common/footer.jsp" %>
</html>
