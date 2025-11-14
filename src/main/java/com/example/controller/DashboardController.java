package com.example.controller;

import com.example.dao.AccountDAO;
import com.example.model.Account;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/dashboard")
public class DashboardController {

    @Autowired
    private AccountDAO accountDAO;

    @GetMapping
    public String showDashboard(@RequestParam(value = "status", required = false) Integer status,
                                @RequestParam(value = "searchType", required = false) String searchType,
                                @RequestParam(value = "searchValue", required = false) String searchValue,
                                HttpSession session,
                                Model model) {

        String role = (String) session.getAttribute("role");
        String username = (String) session.getAttribute("username");

        if ("maker".equalsIgnoreCase(role)) {
            // Maker sees only their originals (ref_id IS NULL).
            List<Account> makerAccounts = accountDAO.getAccountsByMaker(username);
            model.addAttribute("accounts", makerAccounts);
            return "dashboard";
        }

        List<Account> accounts;
        if (searchValue != null && !searchValue.trim().isEmpty()) {
            if ("id".equalsIgnoreCase(searchType)) {
                try {
                    int id = Integer.parseInt(searchValue.trim());
                    accounts = accountDAO.searchByIdAndStatus(id, status);
                } catch (NumberFormatException e) {
                    model.addAttribute("error", "Please enter a valid numeric ID.");
                    accounts = accountDAO.getAllAccountsForChecker();
                }
            } else {
                accounts = accountDAO.searchByNameAndStatus(searchValue.trim(), status);
            }
        } else if (status != null) {
            accounts = accountDAO.getAccountsByStatusForChecker(status);
        } else {
            accounts = accountDAO.getAllAccountsForChecker();
        }

        model.addAttribute("accounts", accounts);
        return "dashboard";
    }
}
