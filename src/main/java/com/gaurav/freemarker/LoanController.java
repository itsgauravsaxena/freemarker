package com.gaurav.freemarker;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class LoanController {

    @GetMapping("/loan/dashboard")
    public String loanPage(Model model) {
        model.addAttribute("title", "Loan Page");
        // Add more attributes as needed
        return "loan";
    }
}