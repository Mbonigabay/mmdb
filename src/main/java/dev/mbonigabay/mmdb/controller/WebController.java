package dev.mbonigabay.mmdb.controller;

import dev.mbonigabay.mmdb.model.dto.AddMovieRequest;
import dev.mbonigabay.mmdb.service.MovieService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import dev.mbonigabay.mmdb.model.entity.Location;
import dev.mbonigabay.mmdb.model.entity.Movie;
import dev.mbonigabay.mmdb.repository.LocationRepository;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Controller
public class WebController {

    private final MovieService movieService;
    private final LocationRepository locationRepository;

    public WebController(MovieService movieService, LocationRepository locationRepository) {
        this.movieService = movieService;
        this.locationRepository = locationRepository;
    }

    @GetMapping("/")
    public String home(@RequestParam(required = false) String search,
            @RequestParam(required = false) String sort,
            @RequestParam(required = false) Long locationId,
            Model model) {
        model.addAttribute("movies", movieService.getAllMoviesAsDto(search, sort, locationId));
        model.addAttribute("search", search);
        model.addAttribute("sort", sort);
        model.addAttribute("locationId", locationId);
        model.addAttribute("locations", locationRepository.findAll());
        return "index";
    }

    @GetMapping("/movies/{id}")
    public String movieDetails(@PathVariable Long id, Model model) {
        Movie movie = movieService.getMovieById(id);
        model.addAttribute("movie", movie);
        return "movie";
    }

    @GetMapping("/movies/{id}/edit")
    public String editMoviePage(@PathVariable Long id, Model model) {
        Movie movie = movieService.getMovieById(id);
        List<Location> locations = locationRepository.findAll();
        model.addAttribute("movie", movie);
        model.addAttribute("locations", locations);
        return "edit_movie";
    }

    @PostMapping("/movies/{id}/edit")
    public String updateMovie(@PathVariable Long id,
            @RequestParam String title,
            @RequestParam(required = false) List<Long> locationIds,
            @RequestParam(required = false) Integer rating,
            @RequestParam(required = false) String notes) {
        Set<Location> selectedLocations = new HashSet<>();
        if (locationIds != null) {
            selectedLocations.addAll(locationRepository.findAllById(locationIds));
        }
        movieService.updateMovie(id, title, selectedLocations, rating, notes);
        return "redirect:/movies/" + id;
    }

    @PostMapping("/movies/{id}/delete")
    public String deleteMovie(@PathVariable Long id) {
        movieService.deleteMovie(id);
        return "redirect:/";
    }

    @GetMapping("/add")
    public String addPage(@RequestParam(required = false) String query,
            @RequestParam(required = false) String imdbId,
            Model model) {
        if (query != null && !query.isBlank()) {
            model.addAttribute("suggestions", movieService.searchMovies(query));
            model.addAttribute("query", query);
        }

        if (imdbId != null && !imdbId.isBlank()) {
            model.addAttribute("selectedMovie", movieService.getOmdbDetails(imdbId));
        }

        List<Location> locations = locationRepository.findAll();
        model.addAttribute("locations", locations);
        return "add";
    }

    @PostMapping("/add")
    public String submitMovie(AddMovieRequest request) {
        Set<Location> selectedLocations = new HashSet<>();
        if (request.locationIds() != null) {
            selectedLocations.addAll(locationRepository.findAllById(request.locationIds()));
        }
        movieService.saveMovieWithMetadata(request.title(), request.imdbId(), selectedLocations);
        return "redirect:/";
    }
}