package dev.mbonigabay.mmdb.repository;

import dev.mbonigabay.mmdb.model.entity.Movie;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.JpaRepository;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface MovieRepository extends JpaRepository<Movie, Long> {
    List<Movie> findByTitleContainingIgnoreCase(String title, Sort sort);

    @Query("SELECT m FROM Movie m WHERE lower(m.title) LIKE lower(concat('%', :query, '%')) OR m.year LIKE concat('%', :query, '%') OR lower(m.genre) LIKE lower(concat('%', :query, '%'))")
    List<Movie> searchMovies(@Param("query") String query, Sort sort);
}