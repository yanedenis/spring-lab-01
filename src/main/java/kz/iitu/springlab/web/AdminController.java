package kz.iitu.springlab.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import kz.iitu.springlab.security.AppUserRepository;

@Controller 
public class AdminController {
    private final AppUserRepository users;

    public AdminController(AppUserRepository users) {
        this.users = users;
    }

    @GetMapping("/admin")
    public String admin(Model model) {
        model.addAttribute("users", users.findAll());
        return "admin";
    }
}
