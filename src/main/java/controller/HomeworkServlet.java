package controller;

import java.io.*;
import java.sql.SQLException;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.HomeWork;
import dao.homeworkDB;

@WebServlet("/homeWork")
public class HomeworkServlet extends HttpServlet {
    private homeworkDB HomeworkDB = new homeworkDB();

    @Override

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<HomeWork> homeWorks = HomeworkDB.findAll();
            req.setAttribute("homeWorks", homeWorks);
            String uri = req.getRequestURI();
            String url;

            if (uri.endsWith("homeWork")) {
                url = "/homework.jsp";   // trang quản lý bài tập
            } else {
                url = "/index.jsp";      // homepage
            }
            RequestDispatcher rd = req.getRequestDispatcher(url);
            rd.forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Lỗi load dữ liệu: " + e.getMessage());
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        //HttpSession session = req.getSession();
        String url = "/index.jsp";

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            String title = req.getParameter("title");
            String link = req.getParameter("link");
            String image = req.getParameter("image");
            String desc = req.getParameter("desc");
            String Password = req.getParameter("password");

            if(!"iamCl@ud250205".equals(Password)){
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Sai mật khẩu! Không thể thêm bài tập");
                return;
            }
            if (image == null || image.equals("")) {
                image = "images/default.jpg";
            }

            if (homeworkDB.hwExist(link)) {
                url = "/homework.jsp";
            }
            else {
                HomeWork hw = new HomeWork(title, desc, link, image);
                HomeworkDB.insert(hw);
                url = "/homework.jsp";
            }
        }
        else if("delete".equals(action)) {
            String PW = req.getParameter("pw");
            if(!"iamCl@ud250205".equals(PW)){
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Sai mật khẩu! Không thể xóa");
                return;
            }
            String urlKey = req.getParameter("url");
            HomeworkDB.delete(urlKey);
            url = "/homework.jsp";
        }
        List<HomeWork> homeWorks = HomeworkDB.findAll();
        req.setAttribute("homeWorks", homeWorks);
        getServletContext()
                .getRequestDispatcher(url)
                .forward(req, resp);
    }
}
