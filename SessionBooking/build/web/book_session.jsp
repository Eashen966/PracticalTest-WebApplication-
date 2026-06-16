<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="header.html" %>
<h2>Book a Driving Session</h2>

<form method="POST" action="BookSessionServlet">
    <label>Student Name</label>
    <input type="text" name="student_name" required /><br><br>

    <label>Branch Location</label>
    <input type="text" name="branch_location"  required /><br><br>

    <label>Lesson Type</label>
    <input type="text" name="lesson_type" required /><br><br>

    <button class="btn" type="submit">Book Session</button>
</form>

<%@ include file="footer.jsp" %>


