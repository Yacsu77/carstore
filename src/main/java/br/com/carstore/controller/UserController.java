package br.com.carstore.controller;

import br.com.carstore.dto.CarDTO;
import br.com.carstore.service.CarServiceImpl;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/user")
public class UserController {

    private final CarServiceImpl carService;

    public UserController(CarServiceImpl carService) {
        this.carService = carService;
    }

    @GetMapping("/cars")
    public String viewCars(Model model) {
        List<CarDTO> cars = carService.findAll();
        model.addAttribute("cars", cars);
        return "user/cars-catalog";
    }

    @GetMapping("/cars/{id}")
    public String viewCarDetails(@PathVariable String id, Model model) {
        List<CarDTO> allCars = carService.findAll();
        CarDTO car = allCars.stream()
                .filter(c -> c.getId().equals(id))
                .findFirst()
                .orElse(null);
        
        if (car == null) {
            return "redirect:/user/cars";
        }
        
        model.addAttribute("car", car);
        return "user/car-details";
    }
}
