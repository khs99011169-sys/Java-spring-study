<%@page import="com.lgdx.entity.Board"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>

	<div class="container">
	  <h2>Spring MVC Board</h2>
	  <div class="card">
	    <div class="card-header">게시글 쓰기</div>
	    <div class="card-body">
	    	<!-- action : Data를 전달할 위치 -->
	    	<!--  
	    		데이터를 전송하기 위한 조건 3가지 3개 중에 하나만 없어도 에러남
	    		action : 데이터를 보낼 주소
	    		name : 데이터에 이름 붙여주기
	    		submit : 데이터를 보내는 시점
	    		 -->
	    		 
	    	<!-- 
	    	데이터를 전송하는 2가지 방식
	    	GET : URL 뒤에 데이터를 전달하는 방식(QueryString), web 기본전송방식으로 사용  예)URL?key=value
	    	특징 : 데이터가 노출된다(보안 취약), 전달된 데이터의 양이 정해져있다(한번에 최대 1024byte)
	    	기본 채택 이유: 조금 더 빠름(체감 안됨), URL 공유할라고, url 뒤로 넘어가니까 encoding을 해준다 그래서 한글쓸 수 있음
	    	POST : 패킷 바디안에 데이터를 넣어서 전달하는 방식 
	    	특징 : 데이터가 비노출(보안 강력), 많은 양의 데이터를 보낼 수 있다
	    	 -->
	    	<form action="boardInsert.do" method="post">
			<table class="table table-bordered table-hover">
				<tr>
					<td>제목</td>
					<td><input name="title" placeholder="제목을 입력하세요." class="form-control" type="text" ></td>
				</tr>
				<tr>
					<td>내용</td>
					<td><textarea name="content" placeholder="내용을 입력하세요." class="form-control" rows="7" cols=""></textarea></td>
				</tr>
				<tr>
					<td>작성자</td>
					<td><input name="writer" placeholder="작성자를 입력하세요." class="form-control" type="text" ></td>
				</tr>
				
				<tr>
					<td align="center" colspan="2">
						<a href="boardList.do"><button type="button" class="btn btn-info">돌아가기</button></a>
						<button type="reset" class="btn btn-danger">초기화</button>
						<button type="submit" class="btn btn-success">작성</button>
					</td>
				</tr>
				
			</table>
			</form>

			
			
		</div> 
	    <div class="card-footer">LG DX School - 박병관</div>
	  </div>
	</div>
	
</body>
</html>













