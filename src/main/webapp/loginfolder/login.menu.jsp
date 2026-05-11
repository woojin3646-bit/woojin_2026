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
String loginname = (String)session.getAttribute("loginname");
%>

<h1 class = "had">ATM</h1>
<br>

<table border="1">
	<tr>
		<td><a href="/0101ATM/loginfolder/00_login_main.jsp">ATM 메인</a></td>
		<td><a href="/0101ATM/loginfolder/04_logout.jsp">로그아웃</a></td>
		<td><a href="/0101ATM/loginfolder/01.balance.jsp">예금조회</a></td>
		<td><a href="/0101ATM/loginfolder/02_login_account.jsp">입금</a></td>
		<td><a href="/0101ATM/loginfolder/03_login_deposit.jsp">출금</a></td>
		<td><a href="/0101ATM/loginfolder/04_login_cash.jsp">송금</a></td>
		<td>현재상태 : <%=loginname %>님 로그인중</td>
		<td><a href="/0101ATM/04_menu.jsp">전체목록</a></td>
		<td><a href="/0101ATM/loginfolder/05_delete.jsp">전부삭제</a></td>
		<td><a href="http://javawebmaster.cafe24.com/index.jsp">처음으로</a></td>
	</tr>
</table>
<br>
</body>
</html>