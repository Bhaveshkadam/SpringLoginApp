package com.example.controller;

import com.example.dao.AccountDAO;
import com.example.model.Account;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.ui.Model;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/checker")
public class CheckerController {

    @Autowired
    private AccountDAO accountDAO;

    // ✅ Show pending approvals
    @GetMapping("/pending")
    public String viewPendingAccounts(@RequestParam(value = "error", required = false) String error,
                                      @RequestParam(value = "msg", required = false) String msg,
                                      HttpSession session,
                                      Model model) {

        if (!"checker".equals(session.getAttribute("role"))) return "redirect:/login";

        model.addAttribute("accounts", accountDAO.getPendingAccounts());
        if (error != null) model.addAttribute("error", error);
        if (msg != null) model.addAttribute("msg", msg);

        return "pending_list";
    }

    // ✅ Checker edit (only non-pending)
    @GetMapping("/edit/{id}")
    public String checkerEdit(@PathVariable("id") int id,
                              HttpSession session,
                              RedirectAttributes ra,
                              Model model) {

        if (!"checker".equals(session.getAttribute("role"))) return "redirect:/login";

        Account acc = accountDAO.getById(id);
        if (acc.getStatus() != null && acc.getStatus() == 0) {
            ra.addAttribute("error", "Pending entries cannot be edited here.");
            return "redirect:/dashboard";
        }

        model.addAttribute("account", acc);
        return "maker_form";
    }

    // ✅ Update by Checker (creates pending & blocks self-approval)
    @PostMapping("/update")
    public String checkerUpdate(@ModelAttribute("account") Account account,
                                HttpSession session,
                                RedirectAttributes ra) {

        if (!"checker".equals(session.getAttribute("role"))) return "redirect:/login";

        String checker = (String) session.getAttribute("username");
        if (checker == null || checker.isBlank()) checker = "CheckerUser";

        int n = accountDAO.checkerUpdate(account, checker);

        if (n > 0)
            ra.addAttribute("msg", "Updated #" + account.getId() + ". Another checker must approve.");
        else
            ra.addAttribute("error", "Nothing updated.");

        return "redirect:/dashboard";
    }

    // ✅ Bulk Approve / Reject (works for single or multiple)
    @PostMapping("/bulkAction")
    public String bulkAction(@RequestParam(value = "selectedIds", required = false) int[] ids,
                             @RequestParam("action") String action,
                             HttpSession session,
                             jakarta.servlet.http.HttpServletRequest request,
                             RedirectAttributes ra) {

        if (!"checker".equals(session.getAttribute("role"))) return "redirect:/login";

        if (ids == null || ids.length == 0) {
            ra.addAttribute("error", "Please select at least one record to proceed.");
            return "redirect:/checker/pending";
        }

        String checker = (String) session.getAttribute("username");
        if (checker == null || checker.isBlank()) checker = "CheckerUser";

        // ✅ Approve flow
        if ("approve".equalsIgnoreCase(action)) {
            for (int id : ids) {
                Account acc = accountDAO.getById(id);

                // prevent self-approval
                if (acc.getLastEditedByChecker() != null &&
                        acc.getLastEditedByChecker().equalsIgnoreCase(checker)) {
                    ra.addAttribute("error", "You edited #" + id + ". Another checker must approve it.");
                    return "redirect:/checker/pending";
                }

                // approve clone or normal record
                if (acc.getRefId() != null) {
                    accountDAO.approveUpdateRequest(id, checker);
                } else {
                    accountDAO.approveAccount(id, checker);
                }
            }
            ra.addAttribute("msg", "Selected record(s) approved successfully.");
        }

        // ✅ Reject flow
        else if ("reject".equalsIgnoreCase(action)) {
            for (int id : ids) {
                String remark = request.getParameter("remark_" + id);
                if (remark == null || remark.trim().isEmpty()) {
                    ra.addAttribute("error", "Remark required for record #" + id);
                    return "redirect:/checker/pending";
                }

                Account acc = accountDAO.getById(id);
                if (acc.getRefId() != null) {
                    accountDAO.rejectUpdateRequest(id, checker, remark.trim());
                } else {
                    accountDAO.rejectAccount(id, checker, remark.trim());
                }
            }
            ra.addAttribute("msg", "Selected record(s) rejected successfully.");
        }

        return "redirect:/checker/pending";
    }
}
