<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="false" contentType="text/html; charset=UTF-8" %>
<html>
<head>
	<title>Home</title>
</head>
<body>
<h1>
	Hello world!  
</h1>

<P>  The time on the server is ${serverTime}. </P>


	<!-- JSP(Java Server Page) : 동적인 화면을 만들어주는 HTML 템플릿
		 HTML의 기반 Java코드 작성 
	 -->

	<%  
		// 스크립트릿 (JSP에서 Java코드를 작성할때 사용)
		String myName = "박병관";
	%>

	<!-- JSP에서 Java의 값을 웹페이지에서 사용하기위해서는 표현식 사용 -->
	<h2>나의 이름은 <%= myName %>  </h2>
	
	<%
		String menu = "한식";	
	%>
	
	
	<%	if(menu.equals("한식")){ %>
			<h3>김치찌개를 좋아합니다<h3>
	<%	}else if(menu.equals("중식")){  %>
			<h3>짜장면을 좋아합니다<h3>
	<%  }else if(menu.equals("일식")){  %>	
			<h3>초밥을 좋아합니다<h3>
	<%	} %>
	
	
	<%	
		if(menu.equals("한식")){ 
			out.print("<h3>김치찌개를 좋아합니다<h3>");
	   }else if(menu.equals("중식")){  
			out.print("<h3>짜장면을 좋아합니다<h3>");
	   }else if(menu.equals("일식")){  	
			out.print("<h3>초밥을 좋아합니다<h3>");
	   }
	%>

	
	<!-- 문제. 1부터 100까지의 합을 웹페이지에 출력하시오 
		예) 1부터 100까지의 합은 5050입니다.
	-->
	<% 
		int sum = 0; // 1부터 100까지의 합을 기록할 변수
	
		for(int i = 1; i <= 100; i++){
			sum += i;
		}
	%>
	
	1부터 100까지의 합은 <%= sum %>

	<br>
	
	<table border="1px solid black">
		<tr>
			<% for(int i = 1; i <= 10; i++){ %>
				<td><%= i %></td>	
			<%	} %>
		</tr>
	</table>
	
























	
	
	
	
	
	
	




</body>
</html>






