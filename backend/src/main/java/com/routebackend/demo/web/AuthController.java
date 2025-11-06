package com.routebackend.demo.web;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Random;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.routebackend.demo.model.User;
import com.routebackend.demo.repository.UserRepository;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private UserRepository userRepository;

    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    @PostMapping("/anon")
    public ResponseEntity<?> createAnonymous() {
        String uname = "anon" + (1000 + new Random().nextInt(9000));
        String pwd = Long.toHexString(Double.doubleToLongBits(Math.random()));
        String hash = encoder.encode(pwd);

        User u = new User();
        u.setUsername(uname);
        u.setEmail(uname + "@anon.local");
        u.setPasswordHash(hash);
        u.setCreatedAt(LocalDateTime.now());
        userRepository.save(u);

        Map<String, String> resp = new HashMap<>();
        resp.put("username", uname);
        resp.put("password", pwd);
        return ResponseEntity.ok(resp);
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestParam String username, @RequestParam String password) {
        Optional<User> userOpt = userRepository.findByUsername(username);
        if (userOpt.isPresent() && encoder.matches(password, userOpt.get().getPasswordHash())) {
            Map<String, String> resp = new HashMap<>();
            resp.put("message", "Login successful");
            resp.put("username", username);
            return ResponseEntity.ok(resp);
        } else {
            return ResponseEntity.status(401).body(Map.of("error", "Invalid username or password"));
        }
    }
}
