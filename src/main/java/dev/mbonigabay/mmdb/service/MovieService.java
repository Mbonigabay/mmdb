package dev.mbonigabay.mmdb.service;

import dev.mbonigabay.mmdb.model.dto.MovieDto;
import dev.mbonigabay.mmdb.model.dto.OmdbResponse;
import dev.mbonigabay.mmdb.model.entity.Location;
import dev.mbonigabay.mmdb.model.entity.Movie;
import dev.mbonigabay.mmdb.repository.MovieRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.List;
import java.util.Set;

@Service
public class MovieService {
    @Value("${omdb.api.key}")
    private String apiKey;

    private final RestTemplate restTemplate = new RestTemplate();
    private final MovieRepository movieRepository;

    public MovieService(MovieRepository movieRepository) {
        this.movieRepository = movieRepository;
    }

    public OmdbResponse searchExternalApi(String title) {
        String url = String.format("http://www.omdbapi.com/?t=%s&apikey=%s", title, apiKey);
        return restTemplate.getForObject(url, OmdbResponse.class);
    }

    public OmdbResponse getOmdbDetails(String imdbId) {
        String url = String.format("http://www.omdbapi.com/?i=%s&apikey=%s", imdbId, apiKey);
        return restTemplate.getForObject(url, OmdbResponse.class);
    }

    public List<OmdbResponse> searchMovies(String query) {
        String url = String.format("http://www.omdbapi.com/?s=%s&apikey=%s", query, apiKey);
        dev.mbonigabay.mmdb.model.dto.OmdbSearchResponse response = restTemplate.getForObject(url,
                dev.mbonigabay.mmdb.model.dto.OmdbSearchResponse.class);

        if (response != null && response.search() != null) {
            return response.search().stream()
                    .limit(5)
                    .map(item -> getOmdbDetails(item.imdbId())) // Fetch full details for Director
                    .toList();
        }
        return List.of();
    }

    public Movie saveMovieWithMetadata(String title, String imdbId, Set<Location> locations) {
        OmdbResponse data;
        if (imdbId != null && !imdbId.isBlank()) {
            data = getOmdbDetails(imdbId);
        } else {
            data = searchExternalApi(title);
        }

        Movie movie = new Movie();
        movie.setTitle(data.title());
        movie.setYear(data.year());
        movie.setGenre(data.genre());
        movie.setDirector(data.director());
        movie.setPosterUrl(data.poster());
        movie.setImdbId(data.imdbId());
        movie.setLocations(locations);

        return movieRepository.save(movie);
    }

    public Movie getMovieById(Long id) {
        return movieRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Movie not found"));
    }

    public void deleteMovie(Long id) {
        movieRepository.deleteById(id);
    }

    public void updateMovie(Long id, String title, Set<Location> locations, Integer rating, String notes) {
        Movie movie = getMovieById(id);
        movie.setTitle(title);
        movie.setLocations(locations);
        movie.setRating(rating);
        movie.setNotes(notes);
        movieRepository.save(movie);
    }

    public List<MovieDto> getAllMoviesAsDto(String search, String sortBy, Long locationId) {
        Sort sort = Sort.by(Sort.Direction.DESC, "id"); // Default
        if ("title".equals(sortBy)) {
            sort = Sort.by(Sort.Direction.ASC, "title");
        } else if ("year".equals(sortBy)) {
            sort = Sort.by(Sort.Direction.DESC, "year");
        } else if ("rating".equals(sortBy)) {
            sort = Sort.by(Sort.Direction.DESC, "rating");
        }

        List<Movie> movies;
        if (search != null && !search.isBlank()) {
            movies = movieRepository.searchMovies(search, sort);
        } else {
            movies = movieRepository.findAll(sort);
        }

        java.util.stream.Stream<Movie> stream = movies.stream()
                .filter(movie -> movie.getTitle() != null && !movie.getTitle().isBlank())
                .filter(movie -> !movie.getLocations().isEmpty());

        if (locationId != null) {
            stream = stream.filter(movie -> movie.getLocations().stream()
                    .anyMatch(l -> l.getId().equals(locationId)));
        }

        if ("location".equals(sortBy)) {
            stream = stream.sorted(java.util.Comparator.comparing(m -> m.getLocations().stream()
                    .map(Location::getName)
                    .sorted()
                    .findFirst()
                    .orElse("")));
        }

        return stream.map(movie -> new MovieDto(
                movie.getId(),
                movie.getTitle(),
                movie.getYear(),
                movie.getPosterUrl(),
                movie.isWatched(),
                movie.getLocations().stream().map(Location::getName).toList()))
                .toList();
    }
}