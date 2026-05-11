<%@ page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
 <%
    session.invalidate();
	response.sendRedirect("../01_atm_main.jsp");
%>
 reponse.sendRedirect
</body>
</html>