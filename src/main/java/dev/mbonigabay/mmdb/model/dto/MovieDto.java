package dev.mbonigabay.mmdb.model.dto;

import java.util.List;

public record MovieDto(Long id, String title, String year, String posterUrl, boolean watched, List<String> locationNames) {}
