<%-- 
    Document   : profile
    Created on : Dec 5, 2026, 3:06:36 AM
    Author     : RAINA
--%>

<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saved Student Profile</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 32px;
            color: #1f2937;
        }
        .card {
            max-width: 580px;
            margin: 0 auto;
            background-color: #ffffff;
            border-radius: 10px;
            padding: 28px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.08);
            box-sizing: border-box;
        }
        h2 {
            margin-top: 0;
            margin-bottom: 18px;
            color: #1e3a8a;
        }
        .info-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 22px;
        }
        .info-table th,
        .info-table td {
            padding: 10px 12px;
            border-bottom: 1px solid #e5e7eb;
            text-align: left;
            vertical-align: top;
            font-size: 14px;
        }
        .info-table th {
            width: 140px;
            color: #1e3a8a;
            background-color: #f9fafb;
        }
        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .btn-primary {
            padding: 10px 16px;
            background-color: #1d4ed8;
            color: #ffffff;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
        }
        .btn-primary:hover {
            background-color: #1e40af;
        }
        .btn-secondary {
            padding: 10px 16px;
            background-color: #e5e7eb;
            color: #1f2937;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
        }
        .btn-secondary:hover {
            background-color: #d1d5db;
        }
    </style>
</head>
<body>
<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");
%>
    <div class="card">
        <h2>Student Profile Saved</h2>

        <% if (p != null) { %>
        <table class="info-table">
            <tr>
                <th>Student ID</th>
                <td><%= p.getStudentID() %></td>
            </tr>
            <tr>
                <th>Name</th>
                <td><%= p.getName() %></td>
            </tr>
            <tr>
                <th>Programme</th>
                <td><%= p.getProgramme() %></td>
            </tr>
            <tr>
                <th>Email</th>
                <td><%= p.getEmail() %></td>
            </tr>
            <tr>
                <th>Hobbies</th>
                <td><%= p.getHobbies() != null ? p.getHobbies() : "" %></td>
            </tr>
            <tr>
                <th>Introduction</th>
                <td><%= p.getIntroduction() != null ? p.getIntroduction() : "" %></td>
            </tr>
        </table>
        <% } else { %>
            <p>No profile data received.</p>
        <% } %>

        <div class="actions">
            <a class="btn-primary" href="ProfileServlet">View All Profiles</a>
            <a class="btn-secondary" href="index.html">+ Add Another Profile</a>
        </div>
    </div>
</body>
</html>