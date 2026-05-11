<%@ page import="java.util.ArrayList" %>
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
 border-collapse: collapse;
 margin-left: auto;
 margin-right: auto;
}
.list{
 border: 1px solid black;
 padding: 5px 10px;
 width: 100px;
 height: 50px;
 text-align: center;
 border-radius: 20px;
}
h3{
text-align: center;
}
div{
border-radius: 20px;
}
</style>

</head>
<body>
<jsp:include page="00_atm.jsp"></jsp:include>


<%

ArrayList<String> accountList =
  (ArrayList<String>) session.getAttribute("accountList");
ArrayList<String> idList =
  (ArrayList<String>) session.getAttribute("idList");
ArrayList<String> pwList =
  (ArrayList<String>) session.getAttribute("pwList");
ArrayList<String> nameList = 
  (ArrayList<String>) session.getAttribute("nameList");
ArrayList<Integer> moneyList =
  (ArrayList<Integer>) session.getAttribute("moneyList");



%>







 <h3>전체목록</h3>
 <br>
  <table>
	<tr>
		<td class = "list">번호</td>
		<td class = "list">계좌번호</td>
		<td class = "list">아이디</td>
		<td class = "list">비밀번호</td>
		<td class = "list">회원이름</td>
		<td class = "list">예금액</td>
	</tr>
<%
if(idList != null){
	for(int i = 0; i < idList.size(); i++) {
		%>
     <tr>
       <td class = "list"><%= i + 1 %></td>
	   <td class = "list"><%= accountList.get(i) %></td>
	   <td class = "list"><%= idList.get(i) %></td>
	   <td class = "list"><%= pwList.get(i) %></td>
	   <td class = "list"><%= nameList.get(i) %></td>
	   <td class = "list"><%= moneyList.get(i) %></td>
     </tr>
<%  }
}
%>	
</table>
</body>
</html>