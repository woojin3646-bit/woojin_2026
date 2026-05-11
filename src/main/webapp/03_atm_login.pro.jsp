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
request.setCharacterEncoding("UTF-8");

String id = request.getParameter("id");
String pw = request.getParameter("pw");

ArrayList<String> idList =
	(ArrayList<String>)session.getAttribute("idList");

ArrayList<String> pwList =
	(ArrayList<String>)session.getAttribute("pwList");
ArrayList<String> nameList =
   (ArrayList<String>)session.getAttribute("nameList");

// out.println("입력한 아이디 = " + id + "<br>");
// out.println("입력한 비번 = " + pw + "<br>");
// out.println("저장된 아이디들 = " + idList + "<br>");
// out.println("저장된 비번들 = " + pwList + "<br>"); 

boolean logincheck = false;

if(idList != null && pwList != null){
	for(int i = 0; i < idList.size(); i++){
		if(id.equals(idList.get(i)) && pw.equals(pwList.get(i))){
			logincheck = true;
			session.setAttribute("loginid", id);
			session.setAttribute("loginname", nameList.get(i));
			session.setAttribute("loginId", id);
			break;
		}
	}
}

if(logincheck){
	response.sendRedirect("03.5_atm_login.pro_suc.jsp");
}else{
	out.println("<h1>로그인을 실패했습니다</h1>");
	out.println("<h1>뒤로가주세요 ! </h1>");
}

%>
</body>
</html>