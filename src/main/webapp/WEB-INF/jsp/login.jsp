<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>로그인</title>
	<style>
		* { box-sizing: border-box; }
		body {
			margin: 0;
			font-family: "Segoe UI", "Malgun Gothic", sans-serif;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
			width: 340px;
		}
		h1 { margin: 0 0 24px; font-size: 24px; text-align: center; color: #333; }
		label { display: block; margin-bottom: 6px; font-size: 13px; color: #555; }
		input[type=text], input[type=password] {
			width: 100%;
			padding: 11px 12px;
			margin-bottom: 16px;
			border: 1px solid #ddd;
			border-radius: 8px;
			font-size: 14px;
		}
		button {
			width: 100%;
			padding: 12px;
			background: #667eea;
			color: #fff;
			border: none;
			border-radius: 8px;
			font-size: 15px;
			cursor: pointer;
			transition: background .2s;
		}
		button:hover { background: #5568d3; }
		.msg { padding: 10px 12px; border-radius: 8px; font-size: 13px; margin-bottom: 16px; text-align: center; }
		.error { background: #fde8e8; color: #c0392b; }
		.logout { background: #e8f5e9; color: #2e7d32; }
		.hint { margin-top: 18px; font-size: 12px; color: #999; text-align: center; }
		.remember { display: flex; align-items: center; gap: 8px; margin: -4px 0 18px; font-size: 13px; color: #555; }
		.remember input { width: 16px; height: 16px; margin: 0; cursor: pointer; }
		.remember label { margin: 0; cursor: pointer; user-select: none; }
	</style>
</head>
<body>
	<div class="card">
		<h1>🔐 로그인</h1>

		<% if (request.getParameter("error") != null) { %>
			<div class="msg error">아이디 또는 비밀번호가 올바르지 않습니다.</div>
		<% } %>
		<% if (request.getParameter("logout") != null) { %>
			<div class="msg logout">정상적으로 로그아웃되었습니다.</div>
		<% } %>

		<form action="${pageContext.request.contextPath}/login" method="post">
			<label for="username">아이디</label>
			<input type="text" id="username" name="username" placeholder="admin" autofocus required />

			<label for="password">비밀번호</label>
			<input type="password" id="password" name="password" placeholder="••••" required />

			<div class="remember">
				<input type="checkbox" id="remember-id" />
				<label for="remember-id">아이디 저장</label>
			</div>

			<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
			<button type="submit">로그인</button>
		</form>

		<div class="hint">테스트 계정 — admin / 1234</div>
	</div>

	<script>
		(function () {
			var KEY = "saved-username";
			var form = document.querySelector("form");
			var usernameInput = document.getElementById("username");
			var rememberCheckbox = document.getElementById("remember-id");

			// 페이지 로드 시: 저장된 아이디가 있으면 채우고 체크박스 활성화
			var saved = localStorage.getItem(KEY);
			if (saved) {
				usernameInput.value = saved;
				rememberCheckbox.checked = true;
				document.getElementById("password").focus();
			}

			// 로그인 제출 시: 체크 상태에 따라 아이디 저장 또는 삭제
			form.addEventListener("submit", function () {
				if (rememberCheckbox.checked) {
					localStorage.setItem(KEY, usernameInput.value);
				} else {
					localStorage.removeItem(KEY);
				}
			});

			// 체크 해제 시 즉시 저장된 아이디 삭제
			rememberCheckbox.addEventListener("change", function () {
				if (!rememberCheckbox.checked) {
					localStorage.removeItem(KEY);
				}
			});
		})();
	</script>
</body>
</html>
