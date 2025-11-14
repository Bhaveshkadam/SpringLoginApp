package com.example.controller;

import com.example.dao.AccountDAO;
import com.example.model.Account;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/maker")
public class MakerController {

    @Autowired
    private AccountDAO accountDAO;

    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("account", new Account());
        return "maker_form";
    }

    @PostMapping("/save")
    public String saveAccount(@ModelAttribute("account") Account account, HttpSession session) {
        account.setCreatedBy((String) session.getAttribute("username"));
        account.setStatus(0); // Pending
        accountDAO.save(account);
        return "redirect:/dashboard";
    }

    @GetMapping("/edit/{id}")
    public String editAccount(@PathVariable("id") int id, Model model) {
        Account acc = accountDAO.getById(id);
        model.addAttribute("account", acc);
        return "maker_form";
    }

    // Maker edits APPROVED/REJECTED → create PENDING clone with ref_id = original.id
    @PostMapping("/update")
    public String makerUpdate(@ModelAttribute("account") Account account,
                              HttpSession session,
                              RedirectAttributes ra) {
        account.setCreatedBy((String) session.getAttribute("username"));
        accountDAO.makerUpdateCreatePending(account);
        ra.addFlashAttribute("msg", "Update request created. Waiting for checker approval.");
        return "redirect:/dashboard";
    }
}
