package dev.mbonigabay.mmdb.controller;

import dev.mbonigabay.mmdb.model.entity.Location;
import dev.mbonigabay.mmdb.repository.LocationRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/locations")
public class LocationController {

    private final LocationRepository locationRepository;

    public LocationController(LocationRepository locationRepository) {
        this.locationRepository = locationRepository;
    }

    @GetMapping
    public String listLocations(@RequestParam(required = false) String error, Model model) {
        List<Location> locations = locationRepository.findAll();
        model.addAttribute("locations", locations);
        if (error != null) {
            model.addAttribute("error", error);
        }
        return "locations/index";
    }

    @PostMapping
    public String addLocation(@RequestParam String name, @RequestParam Location.LocationType type) {
        if (locationRepository.findByNameIgnoreCase(name.trim()).isPresent()) {
            return "redirect:/locations?error=Location already exists";
        }
        try {
            Location location = new Location();
            location.setName(name.trim());
            location.setType(type);
            locationRepository.saveAndFlush(location);
        } catch (org.springframework.dao.DataIntegrityViolationException e) {
            return "redirect:/locations?error=Location already exists";
        }
        return "redirect:/locations";
    }

    @GetMapping("/{id}/edit")
    public String editLocationPage(@PathVariable Long id, @RequestParam(required = false) String error, Model model) {
        Location location = locationRepository.findById(id).orElseThrow();
        model.addAttribute("location", location);
        if (error != null) {
            model.addAttribute("error", error);
        }
        return "locations/edit";
    }

    @PostMapping("/{id}/edit")
    public String updateLocation(@PathVariable Long id, @RequestParam String name,
            @RequestParam Location.LocationType type) {
        // Check if name is taken by another location (case-insensitive)
        if (locationRepository.findByNameIgnoreCase(name.trim())
                .filter(l -> !l.getId().equals(id))
                .isPresent()) {
            return "redirect:/locations/" + id + "/edit?error=Location name already taken";
        }

        try {
            Location location = locationRepository.findById(id).orElseThrow();
            location.setName(name.trim());
            location.setType(type);
            locationRepository.saveAndFlush(location);
        } catch (org.springframework.dao.DataIntegrityViolationException e) {
            return "redirect:/locations/" + id + "/edit?error=Location name already taken";
        }
        return "redirect:/locations";
    }

    @PostMapping("/{id}/delete")
    public String deleteLocation(@PathVariable Long id) {
        locationRepository.deleteById(id);
        return "redirect:/locations";
    }
}
