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

	<%
		// model안에 저장된 데이터 가져오기
		ArrayList<Board> list = (ArrayList<Board>)request.getAttribute("list");
	%>

	<div class="container">
	  <h2>Spring MVC Board</h2>
	  <div class="card">
	    <div class="card-header">게시글 목록</div>
	    <div class="card-body">
			<table class="table table-bordered table-hover">
				<thead> <!-- info, primary, warning, danger, success -->
					<tr class="table-warning">
						<td>번호</td>
						<td>제목</td>
						<td>작성자</td>
						<td>작성일</td>
						<td>조회수</td>
					</tr>
				</thead>
				
				<tbody>
					<!-- list안에 있는 데이터(게시글)를 표 형태로 보여주세요 -->
					<% for(int i = 0; i < list.size(); i++){ %>
						<tr>
							<td><%= list.get(i).getIdx() %> </td>						
							<td><a href="boardContent.do?idx=<%= list.get(i).getIdx() %>"><%= list.get(i).getTitle() %></a> </td>						
							<td><%= list.get(i).getWriter() %> </td>						
							<td><%= list.get(i).getIndate() %> </td>						
							<td><%= list.get(i).getCount() %> </td>						
						</tr>
					<%	} %>
					
					
					
				</tbody>
				
				
			</table>
			
			<a href="boardInsertForm.do">
				<button class="btn btn-primary">글쓰기</button>
			</a>
			
			
		</div> 
	    <div class="card-footer">LG DX School - 박병관</div>
	  </div>
	</div>
	
</body>
</html>













