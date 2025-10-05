package controller;
import java.io.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.HomeWork;
import dao.homeworkDB;

@WebServlet("/homePage")
public class homepageServlet extends HttpServlet {
    private homeworkDB HomeworkDB = new homeworkDB();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<HomeWork> homeWorks = HomeworkDB.findAll();
            request.setAttribute("homeWorks", homeWorks);

            RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi load dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }
}
