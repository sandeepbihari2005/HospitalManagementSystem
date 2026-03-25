package com.hms.controller;

import com.hms.dao.UserDao;
import com.hms.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");
        
        UserDao dao = new UserDao();
        User user = dao.login(u, p);
        
        HttpSession session = request.getSession();
        if (user != null) {
            session.setAttribute("userObj", user);
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("adminDashboard.jsp");
            } else {
                response.sendRedirect("receptionistDashboard.jsp");
            }
        } else {
            session.setAttribute("errorMsg", "Invalid username or password");
            response.sendRedirect("index.jsp");
        }
    }
}
