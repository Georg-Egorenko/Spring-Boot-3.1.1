package kata.Spring.Boot311.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

public class TestController {
    @RestController
    public class testController {

        @GetMapping("/test")
        public String test() {
            return "Test OK!";
        }

        @GetMapping("/")
        public String home() {
            return "Application is running!";
        }
    }
}
