package com.example.demo.controller;

import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.security.JwtTokenProvider;

/**
 * JWT 기반 인증 REST API.
 *  - POST /api/auth/login : 자격 증명 검증 후 JWT 발급
 *  - GET  /api/auth/me    : 현재 토큰의 사용자 정보 반환
 */
@RestController
@RequestMapping("/api/auth")
public class AuthController {

	private static final Logger log = LoggerFactory.getLogger(AuthController.class);

	private final AuthenticationManager authenticationManager;
	private final JwtTokenProvider tokenProvider;

	public AuthController(AuthenticationManager authenticationManager, JwtTokenProvider tokenProvider) {
		this.authenticationManager = authenticationManager;
		this.tokenProvider = tokenProvider;
	}

	public record LoginRequest(String username, String password) {
	}

	@PostMapping("/login")
	public ResponseEntity<?> login(@RequestBody LoginRequest request) {
		log.info("[로그인 시도] username={}", request.username());
		try {
			Authentication authentication = authenticationManager.authenticate(
					new UsernamePasswordAuthenticationToken(request.username(), request.password()));
			String token = tokenProvider.createToken(authentication.getName());
			log.info("[로그인 성공] username={}, JWT 발급 완료", authentication.getName());
			return ResponseEntity.ok(Map.of(
					"token", token,
					"username", authentication.getName()));
		} catch (BadCredentialsException e) {
			log.warn("[로그인 실패] username={} - 자격 증명이 일치하지 않습니다", request.username());
			return ResponseEntity.status(401)
					.body(Map.of("error", "아이디 또는 비밀번호가 올바르지 않습니다."));
		}
	}

	@GetMapping("/me")
	public ResponseEntity<?> me(Authentication authentication) {
		if (authentication == null || !authentication.isAuthenticated()) {
			log.warn("[사용자 조회 실패] 인증 정보 없음");
			return ResponseEntity.status(401).body(Map.of("error", "unauthorized"));
		}
		log.info("[사용자 조회] username={}", authentication.getName());
		return ResponseEntity.ok(Map.of("username", authentication.getName()));
	}
}
