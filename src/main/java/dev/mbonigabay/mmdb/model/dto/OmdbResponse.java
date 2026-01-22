package dev.mbonigabay.mmdb.model.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record OmdbResponse(
        @JsonProperty("Title") String title,
        @JsonProperty("Year") String year,
        @JsonProperty("Genre") String genre,
        @JsonProperty("Director") String director,
        @JsonProperty("Poster") String poster,
        @JsonProperty("imdbID") String imdbId,
        @JsonProperty("Response") String response
) {}
