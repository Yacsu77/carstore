package br.com.carstore.controller;

import br.com.carstore.dto.CarDTO;
import br.com.carstore.service.CarServiceImpl;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class HomeController {

    private final CarServiceImpl service;

    public HomeController(CarServiceImpl service) {
        this.service = service;
    }

    @GetMapping("/")
    public String index(Model model) {
        return "redirect:/user/cars";
    }

    @PostMapping("/cars")
    public String createCar(@RequestParam String name, 
                           @RequestParam String color,
                           @RequestParam(required = false) String description,
                           @RequestParam(required = false) String imageUrl,
                           @RequestParam Double price,
                           @RequestParam(required = false) String id) {
        CarDTO carDTO = new CarDTO();
        carDTO.setId(id);
        carDTO.setName(name);
        carDTO.setColor(color);
        carDTO.setDescription(description);
        carDTO.setImageUrl(imageUrl);
        carDTO.setPrice(price);
        
        if (id != null && !id.isEmpty()) {
            service.update(id, carDTO);
        } else {
            service.save(carDTO);
        }
        return "redirect:/cars";
    }

    @GetMapping("/cars")
    public String getCars(Model model) {
        List<CarDTO> allCars = service.findAll();
        model.addAttribute("cars", allCars);
        return "dashboard";
    }

    @GetMapping("/edit/{id}")
    public String editCar(@PathVariable String id, Model model) {
        List<CarDTO> allCars = service.findAll();
        CarDTO carToEdit = allCars.stream()
                .filter(car -> car.getId().equals(id))
                .findFirst()
                .orElse(new CarDTO());
        
        model.addAttribute("carDTO", carToEdit);
        return "index";
    }

    @PostMapping("/delete/{id}")
    public String deleteCar(@PathVariable String id) {
        service.deleteById(id);
        return "redirect:/cars";
    }
}
