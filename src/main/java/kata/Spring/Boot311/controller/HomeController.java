package kata.Spring.Boot311.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class HomeController {

    @GetMapping("/")
    @ResponseBody
    public String home() {
        return "Привет! Spring Boot работает успешно!";
    }

    @GetMapping("/test")
    @ResponseBody
    public String test() {
        return "Тестовая страница работает!";
    }
}