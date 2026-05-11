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
 border-collapse: collapse;
 }
 td{
 border: 1px solid black;
 padding: 5px 10px;
 }
</style>
</head>
<body>
<jsp:include page="00_atm.jsp"></jsp:include>
 <form action="03_atm_login.pro.jsp">
  <table>
    <tr>
      <td>아이디</td>
      <td><input type = "text" name = "id"></td>
    </tr>
    <tr>
      <td>비밀번호</td>
      <td><input type = "password" name = "pw"></td>
    </tr>
      <td colspan="2"><input type = "submit" vaule = "로그인"></td>
  </table>
  </form>
</body>
</html>