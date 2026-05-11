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
.account1{
 width: 180px;
 height: 20px;

}
</style>
</head>
<body>
<jsp:include page="login.menu.jsp"></jsp:include>

<%
ArrayList<String> accountList =
(ArrayList<String>)session.getAttribute("accountList");
ArrayList<String> idList =
(ArrayList<String>)session.getAttribute("idList");
ArrayList<String> pwList =
(ArrayList<String>)session.getAttribute("pwList");
ArrayList<String> nameList =
(ArrayList<String>)session.getAttribute("nameList");
ArrayList<Integer> moneyList =
(ArrayList<Integer>)session.getAttribute("moneyList");

%>




<table border="1">
<tr>
<td class = "account1">번호</td>
<td class = "account1">계좌번호</td>
<td class = "account1">아이디</td>
<td class = "account1">비밀번호</td>
<td class = "account1">회원이름</td>
<td class = "account1">예금액</td>
</tr>
<% 
if(idList != null){
	for(int i = 0; i < idList.size(); i++){ %>

<tr>
<td class = "account1"><%= i + 1 %></td>
<td class = "account1"><%=accountList.get(i) %></td>
<td class = "account1"><%=idList.get(i) %></td>
<td class = "account1"><%=pwList.get(i) %></td>
<td class = "account1"><%=nameList.get(i) %></td>
<td class = "account1"><%=moneyList.get(i) %></td>
</tr>
<% }}%>

</table>





</body>
</html>