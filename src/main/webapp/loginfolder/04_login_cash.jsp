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
<%
String loginId =
(String)session.getAttribute("loginId");

ArrayList<String> idList =
(ArrayList<String>)session.getAttribute("idList");

ArrayList<String> accountList =
(ArrayList<String>)session.getAttribute("accountList");

ArrayList<Integer> moneyList =
(ArrayList<Integer>)session.getAttribute("moneyList");

String receiveAccount =
request.getParameter("receiveAccount");

String Money =
request.getParameter("money");

if(receiveAccount != null && Money != null){

int money = Integer.parseInt(Money);

int myIndex = idList.indexOf(loginId);

int receiveIndex =
    accountList.indexOf(receiveAccount);

if(receiveIndex == -1){

    out.println("없는 계좌입니다.");

} else if(myIndex == receiveIndex){

    out.println("본인 계좌입니다.");

} else if(moneyList.get(myIndex) < money){

    out.println("잔액 부족");

} else {

    moneyList.set(
        myIndex,
        moneyList.get(myIndex) - money
    );

    moneyList.set(
        receiveIndex,
        moneyList.get(receiveIndex) + money
    );

    session.setAttribute(
        "moneyList",
        moneyList
    );

    response.sendRedirect("01.balance.jsp");
}
}
%>




<jsp:include page="login.menu.jsp"></jsp:include>
<h1 align="center">송금</h1>
<br>

<form action="">
<table border="1">
	<tr>
		<td>보내는 계좌번호</td>
		<td>
			<input type="text" name="receiveAccount">
		</td>
	</tr>
	<tr>
		<td>금액</td>
		<td>
			<input type="number" name="money">
		</td>
	</tr>
	<tr>
		<td colspan="2" align="left">
			<input type="submit" value="송금">
		</td>
	</tr>
</table>
</form>

</body>
</html>