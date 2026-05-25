/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package uef.edu.vn.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

/**
 *
 * @author ADMIN
 */
@Controller
public class HelloController {

    @GetMapping("/hi")
    public String sayhello(Model model) {
        model.addAttribute("message", "Welcome to Spring MVC!");
        model.addAttribute("year", "2026");
        return "hello";
    }
}
