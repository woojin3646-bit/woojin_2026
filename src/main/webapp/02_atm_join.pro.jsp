<%@page import="java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
 h1 {
	text-align: center;
}
</style>
</head>
<body>
<jsp:include page="00_atm.jsp"></jsp:include>
 
<%
	request.setCharacterEncoding("UTF-8");
    
    
	String id = request.getParameter("id");
	String pw = request.getParameter("pw");
	String name = request.getParameter("name");
	String account = "1002-" + ((int)(Math.random()*9000)+1000);
	
	
	

	ArrayList<String> idList =
		(ArrayList<String>)session.getAttribute("idList");

	ArrayList<String> pwList =
		(ArrayList<String>)session.getAttribute("pwList");

	ArrayList<String> nameList =
		(ArrayList<String>)session.getAttribute("nameList");
	ArrayList<String> accountList =
	    (ArrayList<String>)session.getAttribute("accountList");
	ArrayList<Integer> moneyList =
		    (ArrayList<Integer>)session.getAttribute("moneyList");
	

	if(idList == null){
		idList = new ArrayList<String>();
		pwList = new ArrayList<String>();
		nameList = new ArrayList<String>();
		accountList = new ArrayList<String>();
		moneyList = new ArrayList<Integer>();
	}

	if(idList.contains(id)){
		out.println("<h1>중복 아이디</h1>");
	}else{

		idList.add(id);
		pwList.add(pw);
		nameList.add(name);
		accountList.add(account);
		moneyList.add(0);

		session.setAttribute("idList", idList);
		session.setAttribute("pwList", pwList);
		session.setAttribute("nameList", nameList);
		session.setAttribute("accountList", accountList);
		session.setAttribute("moneyList", moneyList);

		out.println("<h1>회원가입 완료</h1>");
	}
%>


</body>
</html>
</body>
</html>