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
		.user { font-size: 16px; color: #11998e; font-weight: 600; margin-bottom: 8px; }
		.token { font-size: 11px; color: #aaa; word-break: break-all; margin-bottom: 24px; }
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
		<div class="user"><span id="username">...</span> 님 환영합니다.</div>
		<div class="token" id="token-preview"></div>

		<button id="logout-btn" type="button">로그아웃</button>
	</div>

	<script>
		(function () {
			var TOKEN_KEY = "jwt-token";
			var token = localStorage.getItem(TOKEN_KEY);

			// 토큰이 없으면 즉시 로그인 페이지로
			if (!token) {
				location.href = "/login";
				return;
			}

			// JWT로 현재 사용자 조회 (서버 검증)
			fetch("/api/auth/me", {
				headers: { "Authorization": "Bearer " + token }
			}).then(function (res) {
				if (!res.ok) {
					// 토큰 만료/위조 → 제거 후 로그인으로
					localStorage.removeItem(TOKEN_KEY);
					location.href = "/login";
					return null;
				}
				return res.json();
			}).then(function (data) {
				if (data) {
					document.getElementById("username").textContent = data.username;
					document.getElementById("token-preview").textContent =
						"JWT: " + token.substring(0, 24) + "...";
				}
			});

			// 로그아웃: 토큰 삭제 (무상태이므로 클라이언트에서 폐기)
			document.getElementById("logout-btn").addEventListener("click", function () {
				localStorage.removeItem(TOKEN_KEY);
				location.href = "/login?logout";
			});
		})();
	</script>
</body>
</html>
