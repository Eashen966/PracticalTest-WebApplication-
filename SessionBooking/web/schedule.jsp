<%-- 
    Document   : schedule
    Created on : 16 Jun 2026
    Author     : Eashen
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Sessionbean" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="header.html" %>
<style>
table {
  font-family: Arial, Helvetica, sans-serif;
  border-collapse: collapse;
  width: 100%;
}

td, th {
  border: 1px solid #ddd;
  padding: 8px;
}

tr:nth-child(even){background-color: #D3D3D3;}

tr:hover {background-color: #ddd;}

th {
  padding-top: 12px;
  padding-bottom: 12px;
  text-align: left;
  background-color: #04AA6D;
  color: white;
}
</style>
<h2>Centralized Schedule</h2>

<table>
    <thead>
        <tr>
            <th>Session ID</th>
            <th>Student Name</th>
            <th>Branch Location</th>
            <th>Lesson Type</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="s" items="${sessionList}">
            <tr>
                <td><c:out value="${s.session_id}"/></td>
                <td><c:out value="${s.student_name}"/></td>
                <td><c:out value="${s.branch_location}"/></td>
                <td><c:out value="${s.lesson_type}"/></td>
                <td><c:out value="${s.status}"/></td>
            </tr>
        </c:forEach>

        <c:if test="${empty sessionList}">
            <tr>
                <td colspan="5" style="text-align:center; color:#666;">No sessions booked yet.</td>
            </tr>
        </c:if>
    </tbody>
</table><br><br>
<a href="index.jsp">Return To Homepage</a><br><br>
<%@ include file="footer.jsp" %>
