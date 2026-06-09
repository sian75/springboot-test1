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
		.msg { padding: 10px 12px; border-radius: 8px; font-size: 13px; margin-bottom: 16px; text-align: center; display: none; }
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

		<div id="error-msg" class="msg error"></div>
		<div id="logout-msg" class="msg logout">정상적으로 로그아웃되었습니다.</div>

		<form id="login-form">
			<label for="username">아이디</label>
			<input type="text" id="username" name="username" placeholder="admin" autofocus required />

			<label for="password">비밀번호</label>
			<input type="password" id="password" name="password" placeholder="••••" required />

			<div class="remember">
				<input type="checkbox" id="remember-id" />
				<label for="remember-id">아이디 저장</label>
			</div>

			<button type="submit">로그인</button>
		</form>

		<div class="hint">테스트 계정 — admin / 1234</div>
	</div>

	<script>
		(function () {
			var ID_KEY = "saved-username";
			var TOKEN_KEY = "jwt-token";

			var form = document.getElementById("login-form");
			var usernameInput = document.getElementById("username");
			var passwordInput = document.getElementById("password");
			var rememberCheckbox = document.getElementById("remember-id");
			var errorMsg = document.getElementById("error-msg");

			// 로그아웃 후 진입 시 안내 메시지 표시
			if (new URLSearchParams(location.search).has("logout")) {
				document.getElementById("logout-msg").style.display = "block";
			}

			// 저장된 아이디 복원
			var savedId = localStorage.getItem(ID_KEY);
			if (savedId) {
				usernameInput.value = savedId;
				rememberCheckbox.checked = true;
				passwordInput.focus();
			}
			rememberCheckbox.addEventListener("change", function () {
				if (!rememberCheckbox.checked) {
					localStorage.removeItem(ID_KEY);
				}
			});

			// 로그인: REST API 호출 → JWT 저장 → 홈 이동
			form.addEventListener("submit", async function (e) {
				e.preventDefault();
				errorMsg.style.display = "none";

				// 아이디 저장 처리
				if (rememberCheckbox.checked) {
					localStorage.setItem(ID_KEY, usernameInput.value);
				} else {
					localStorage.removeItem(ID_KEY);
				}

				try {
					var res = await fetch("/api/auth/login", {
						method: "POST",
						headers: { "Content-Type": "application/json" },
						body: JSON.stringify({
							username: usernameInput.value,
							password: passwordInput.value
						})
					});

					if (res.ok) {
						var data = await res.json();
						localStorage.setItem(TOKEN_KEY, data.token);
						location.href = "/home";
					} else {
						var err = await res.json().catch(function () { return {}; });
						errorMsg.textContent = err.error || "로그인에 실패했습니다.";
						errorMsg.style.display = "block";
					}
				} catch (ex) {
					errorMsg.textContent = "서버에 연결할 수 없습니다.";
					errorMsg.style.display = "block";
				}
			});
		})();
	</script>
</body>
</html>
