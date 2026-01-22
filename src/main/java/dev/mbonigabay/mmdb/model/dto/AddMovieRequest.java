package dev.mbonigabay.mmdb.model.dto;

import java.util.List;

public record AddMovieRequest(
        String title,
        List<Long> locationIds,
        String imdbId) {
}
