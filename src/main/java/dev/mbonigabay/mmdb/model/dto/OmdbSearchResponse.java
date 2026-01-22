package dev.mbonigabay.mmdb.model.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;

public record OmdbSearchResponse(
        @JsonProperty("Search") List<OmdbResponse> search,
        @JsonProperty("totalResults") String totalResults,
        @JsonProperty("Response") String response) {
}
