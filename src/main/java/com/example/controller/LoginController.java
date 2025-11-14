package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.ui.Model;

@Controller
public class LoginController {

    @Autowired
    private UserDAO userDAO;

    @GetMapping("/login")
    public String showLoginForm(Model model) {
        model.addAttribute("user", new User());
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(@ModelAttribute("user") User user, HttpSession session, Model model) {

        boolean valid = userDAO.validateUser(user.getUsername(), user.getPassword());

        if (!valid) {
            model.addAttribute("error", "Invalid Username or Password!");
            return "login";
        }

        // Get full user data (to check role)
        User dbUser = userDAO.getUserByUsername(user.getUsername());

        session.setAttribute("username", dbUser.getUsername());
        session.setAttribute("role", dbUser.getRole());

        return "redirect:/dashboard";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
