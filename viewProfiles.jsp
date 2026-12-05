<%-- 
    Document   : viewProfiles
    Created on : Dec 5, 2026, 3:42:33 AM
    Author     : RAINA
--%>

<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.ProfileBean"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 32px;
            color: #1f2937;
        }
        .container {
            max-width: 1050px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 10px;
            padding: 24px 28px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.08);
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 18px;
        }
        h2 {
            margin: 0;
            color: #1e3a8a;
            font-size: 22px;
        }
        .btn {
            display: inline-block;
            padding: 9px 16px;
            background-color: #1d4ed8;
            color: #ffffff;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }
        th, td {
            border: 1px solid #e5e7eb;
            padding: 10px 12px;
            text-align: left;
            vertical-align: top;
        }
        th {
            background-color: #1e3a8a;
            color: #ffffff;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9fafb;
        }
        .empty {
            text-align: center;
            padding: 20px;
            color: #6b7280;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>All Student Profiles</h2>
            <a class="btn" href="index.html">+ Add New Profile</a>
        </div>
       <%
    String selectedProgramme = request.getParameter("programme");
    String selectedHobbies = request.getParameter("hobbies");
    if (selectedProgramme == null) {
        selectedProgramme = "";
    }
    if (selectedHobbies == null) {
        selectedHobbies = "";
    }
%>
<form action="ProfileServlet" method="get" style="margin-bottom: 16px; display: flex; gap: 8px; flex-wrap: wrap;">
    <input type="text"
           name="programme"
           value="<%= selectedProgramme %>"
           placeholder="Filter by Programme (e.g. CS230)..."
           style="flex: 1; min-width: 180px; padding: 8px 12px; border: 1px solid #d1d5db; border-radius: 6px;">
    <input type="text"
           name="hobbies"
           value="<%= selectedHobbies %>"
           placeholder="Filter by Hobbies (e.g. Coding)..."
           style="flex: 1; min-width: 180px; padding: 8px 12px; border: 1px solid #d1d5db; border-radius: 6px;">
    <button type="submit"
            style="padding: 8px 16px; background-color: #1d4ed8; color: #ffffff; border: none; border-radius: 6px; cursor: pointer;">
        Filter
    </button>
    <a href="ProfileServlet"
       style="padding: 8px 14px; background-color: #e5e7eb; color: #1f2937; text-decoration: none; border-radius: 6px;">
        Reset
    </a>
</form>

        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
                if (profiles != null && !profiles.isEmpty()) {
                    for (ProfileBean p : profiles) {
            %>
                <tr>
                    <td><%= p.getStudentID() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getProgramme() %></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getHobbies() %></td>
                    <td><%= p.getIntroduction() %></td>
            <td>
                <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>">Edit</a>
                |
                <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>"
                   onclick="return confirm('Padam profil ini?');">Delete</a>
            </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td class="empty" colspan="7">No profile records found in the database.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</body>
</html>