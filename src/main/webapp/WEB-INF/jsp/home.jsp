<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>홈</title>
	<style>
		* { box-sizing: border-box; }
		body {
			margin: 0;
			font-family: "Segoe UI", "Malgun Gothic", sans-serif;
			background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
			display: flex;
			align-items: center;
			justify-content: center;
			min-height: 100vh;
		}
		.card {
			background: #fff;
			padding: 40px;
			border-radius: 16px;
			box-shadow: 0 10px 40px rgba(0,0,0,0.2);
			width: 380px;
			text-align: center;
		}
		h1 { margin: 0 0 12px; font-size: 26px; color: #333; }
		.user { font-size: 16px; color: #11998e; font-weight: 600; margin-bottom: 28px; }
		button {
			padding: 11px 22px;
			background: #e74c3c;
			color: #fff;
			border: none;
			border-radius: 8px;
			font-size: 14px;
			cursor: pointer;
		}
		button:hover { background: #c0392b; }
	</style>
</head>
<body>
	<div class="card">
		<h1>🎉 로그인 성공!</h1>
		<div class="user"><%= request.getRemoteUser() %> 님 환영합니다.</div>

		<form action="${pageContext.request.contextPath}/logout" method="post">
			<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
			<button type="submit">로그아웃</button>
		</form>
	</div>
</body>
</html>
