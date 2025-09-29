//package servlet;
//import util.DBConnection;
//import util.PasswordUtil;
//
//import javax.servlet.ServletException;
//import javax.servlet.http.*;
//import java.io.IOException;
//import java.sql.*;
//public class LoginServlet {
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//        String username = req.getParameter("username");
//        String password = req.getParameter("password");
//
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement ps = conn.prepareStatement("SELECT user_id, password, role FROM users WHERE username = ?")) {
//            ps.setString(1, username);
//            try (ResultSet rs = ps.executeQuery()) {
//                if (rs.next()) {
//                    String storedHash = rs.getString("password");
//                    String role = rs.getString("role");
//                    int userId = rs.getInt("user_id");
//
//                    if (PasswordUtil.verifyPassword(password, storedHash)) {
//                        HttpSession session = req.getSession();
//                        session.setAttribute("userId", userId);
//                        session.setAttribute("username", username);
//                        session.setAttribute("role", role);
//                        // redirect by role
//                        if ("student".equals(role)) {
//                            resp.sendRedirect(req.getContextPath() + "/studentDashboard");
//                            return;
//                        } else if ("teacher".equals(role)) {
//                            resp.sendRedirect(req.getContextPath() + "/teacherDashboard");
//                            return;
//                        } else {
//                            resp.sendRedirect(req.getContextPath() + "/adminDashboard");
//                            return;
//                        }
//                    }
//                }
//            }
//        } catch (SQLException e) {
//            throw new ServletException(e);
//        }
//
//        req.setAttribute("error", "Invalid username or password");
//        req.getRequestDispatcher("index.jsp").forward(req, resp);
//    }
//
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//        resp.sendRedirect("index.jsp");
//    }
//}
