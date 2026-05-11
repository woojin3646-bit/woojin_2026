<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <style>
    *{
     margin: 0px;
}
    table {
	margin-left: auto;
	margin-right: auto;
	border-collapse: collapse;
}
    td {
	border: 1px solid black;
	padding: 5px 10px;
}
 </style>
</head>
<body>

<jsp:include page="00_atm.jsp"></jsp:include>

 <h2 class = "had"> 회원가입 </h2>
 <br>
 <form action="02_atm_join.pro.jsp">
  <div>
   <table>
     <tbody>
       <tr>
         <td>아이디</td>
         <td>
          <input type = "text" name = "id">
         </td>
       </tr>
       <tr>
         <td>비밀번호</td>
         <td>
          <input type = "password" name = "pw">
         </td>
       </tr>
       <tr>
         <td>이름</td>
         <td>
          <input type = "text" name = "name">
         </td>
       </tr>
       <tr>
         <td colspan = "2">
           <input type = "submit" value = "제출">
         </td>
       </tr>
     </tbody>
   </table>
  </div>
 </form>
</body>
</html>