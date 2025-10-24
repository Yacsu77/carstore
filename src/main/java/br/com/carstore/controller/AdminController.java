package br.com.carstore.controller;

import br.com.carstore.dto.CarDTO;
import br.com.carstore.service.CarServiceImpl;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final CarServiceImpl carService;

    public AdminController(CarServiceImpl carService) {
        this.carService = carService;
    }

    @GetMapping("/cars")
    public String listCars(Model model) {
        List<CarDTO> cars = carService.findAll();
        model.addAttribute("cars", cars);
        return "admin/cars-list";
    }

    @GetMapping("/cars/new")
    public String showCreateForm(Model model) {
        model.addAttribute("carDTO", new CarDTO());
        return "admin/car-form";
    }

    @PostMapping("/cars")
    public String createCar(@RequestParam String name, 
                           @RequestParam String color,
                           @RequestParam(required = false) String description,
                           @RequestParam(required = false) String imageUrl,
                           @RequestParam(required = false) Double price,
                           @RequestParam(required = false) String id) {
        CarDTO carDTO = new CarDTO();
        carDTO.setId(id);
        carDTO.setName(name);
        carDTO.setColor(color);
        carDTO.setDescription(description);
        carDTO.setImageUrl(imageUrl);
        carDTO.setPrice(price);
        
        if (id != null && !id.isEmpty()) {
            carService.update(id, carDTO);
        } else {
            carService.save(carDTO);
        }
        return "redirect:/admin/cars";
    }

    @GetMapping("/cars/edit/{id}")
    public String showEditForm(@PathVariable String id, Model model) {
        List<CarDTO> allCars = carService.findAll();
        CarDTO carToEdit = allCars.stream()
                .filter(car -> car.getId().equals(id))
                .findFirst()
                .orElse(new CarDTO());
        
        model.addAttribute("carDTO", carToEdit);
        return "admin/car-form";
    }

    @PostMapping("/cars/delete/{id}")
    public String deleteCar(@PathVariable String id) {
        carService.deleteById(id);
        return "redirect:/admin/cars";
    }
}
