<%@ page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
*{
margin: 0 auto;
}
table{
margin-left: auto;
margin-right: auto;
text-align: center;
}
.had{
 text-align: center;
}
</style>
</head>
<body>
<jsp:include page="login.menu.jsp"></jsp:include>

<%
 String Money = request.getParameter("money");

if(Money != null){
	int money = Integer.parseInt(Money);
	String loginId=
			(String)session.getAttribute("loginId");
	ArrayList<String> idList =
			(ArrayList<String>)session.getAttribute("idList");
	ArrayList<Integer> moneyList =
			(ArrayList<Integer>)session.getAttribute("moneyList");
	int index = idList.indexOf(loginId);
	moneyList.set(index,moneyList.get(index) - money);
	session.setAttribute("moneyList",moneyList);
	response.sendRedirect("01.balance.jsp");
	
	
}
%>




 <h1 align="center">출금</h1>
<br>
<form action="">
<table border="1">
	<tr>
		<td>출금금액</td>
		<td>
			<input type="number" name="money">
		</td>
	</tr>

	<tr>
		<td colspan="2" align="left">
			<input type="submit" value="입금">
		</td>
	</tr>
</table>
</form>


</body>
</html>