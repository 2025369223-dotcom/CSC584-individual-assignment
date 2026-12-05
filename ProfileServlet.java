/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProfileBean;

/**
 *
 * @author RAINA
 */
@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String DB_USER = "app";
    private static final String DB_PASSWORD = "app";


    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
  

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String studentID = request.getParameter("studentID");
        String search = request.getParameter("search");
        String programmeFilter = request.getParameter("programme");
        String hobbiesFilter = request.getParameter("hobbies");

        List<ProfileBean> profiles = new ArrayList<>();

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

                if ("delete".equals(action) && studentID != null && !studentID.trim().isEmpty()) {
                    String deleteSql = "DELETE FROM Profile WHERE studentID = ?";
                    try (PreparedStatement delPs = conn.prepareStatement(deleteSql)) {
                        delPs.setString(1, studentID.trim());
                        delPs.executeUpdate();
                    }
                }

                StringBuilder sql = new StringBuilder(
                        "SELECT studentID, name, programme, email, hobbies, introduction FROM Profile WHERE 1=1");
                List<String> params = new ArrayList<>();

                if (search != null && !search.trim().isEmpty()) {
                    sql.append(" AND (LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?)");
                    String pattern = "%" + search.trim().toLowerCase() + "%";
                    params.add(pattern);
                    params.add(pattern);
                }

                if (programmeFilter != null && !programmeFilter.trim().isEmpty()) {
                    sql.append(" AND LOWER(programme) LIKE ?");
                    params.add("%" + programmeFilter.trim().toLowerCase() + "%");
                }

                if (hobbiesFilter != null && !hobbiesFilter.trim().isEmpty()) {
                    sql.append(" AND LOWER(hobbies) LIKE ?");
                    params.add("%" + hobbiesFilter.trim().toLowerCase() + "%");
                }

                try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
                    for (int i = 0; i < params.size(); i++) {
                        ps.setString(i + 1, params.get(i));
                    }

                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            ProfileBean bean = new ProfileBean();
                            bean.setStudentID(rs.getString("studentID"));
                            bean.setName(rs.getString("name"));
                            bean.setProgramme(rs.getString("programme"));
                            bean.setEmail(rs.getString("email"));
                            bean.setHobbies(rs.getString("hobbies"));
                            bean.setIntroduction(rs.getString("introduction"));
                            profiles.add(bean);
                        }
                    }
                }
            }

            request.setAttribute("profiles", profiles);
            request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Gagal memproses permintaan profil: " + e.getMessage(), e);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    request.setCharacterEncoding("UTF-8");

    ProfileBean bean = new ProfileBean();
    bean.setStudentID(request.getParameter("studentID"));
    bean.setName(request.getParameter("name"));
    bean.setProgramme(request.getParameter("programme"));
    bean.setEmail(request.getParameter("email"));
    bean.setHobbies(request.getParameter("hobbies"));
    bean.setIntroduction(request.getParameter("introduction"));

    String url = "jdbc:derby://localhost:1527/StudentProfilesDB";
    String user = "app";
    String password = "app";
    String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) "
               + "VALUES (?, ?, ?, ?, ?, ?)";

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        try (java.sql.Connection conn = java.sql.DriverManager.getConnection(url, user, password);
             java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, bean.getStudentID());
            ps.setString(2, bean.getName());
            ps.setString(3, bean.getProgramme());
            ps.setString(4, bean.getEmail());
            ps.setString(5, bean.getHobbies());
            ps.setString(6, bean.getIntroduction());
            ps.executeUpdate();
        }

        request.setAttribute("savedProfile", bean);
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    } catch (Exception e) {
        throw new ServletException("Gagal menyimpan profil: " + e.getMessage(), e);
    }
}
    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */

    @Override
    public String getServletInfo() {
        return "Short description";
    // </editor-fold>
        }
    }