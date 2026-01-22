@import dev.mbonigabay.mmdb.model.entity.Movie
@import dev.mbonigabay.mmdb.model.entity.Location
@import java.util.List

@param Movie movie
@param List<Location> locations

@template.layout.main(
    title = "Edit Movie",
    content = @`
        <div class="max-w-4xl mx-auto">
            <h2 class="text-4xl font-black uppercase tracking-tighter mb-8 border-b-4 border-black pb-2 italic">
                Edit Signal: ${movie.getTitle()}
            </h2>
            
            <form action="/movies/${movie.getId()}/edit" method="post" class="space-y-10">
                <div class="bg-white border-4 border-black p-6 shadow-[8px_8px_0_0_rgba(0,0,0,1)]">
                    <!-- Title -->
                    <div class="mb-6">
                        <label for="title" class="block text-xl font-black uppercase mb-3 underline decoration-2 decoration-[#FEF202]">Signal Callsign</label>
                        <input type="text" id="title" name="title" value="${movie.getTitle()}" required class="w-full bg-white border-2 border-black p-4 text-xl font-black focus:outline-none focus:bg-yellow-50">
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <!-- Rating -->
                        <div>
                            <label for="rating" class="block text-xl font-black uppercase mb-3 italic">Integrity (1-10)</label>
                            <input type="number" id="rating" name="rating" min="1" max="10" value="${movie.getRating()}" class="w-full bg-white border-2 border-black p-4 text-xl font-black focus:outline-none">
                        </div>

                        <!-- Notes -->
                        <div>
                            <label for="notes" class="block text-xl font-black uppercase mb-3 italic">Field Notes</label>
                            <textarea id="notes" name="notes" rows="1" class="w-full bg-white border-2 border-black p-4 text-lg font-bold focus:outline-none focus:bg-pink-50">${movie.getNotes() != null ? movie.getNotes() : ""}</textarea>
                        </div>
                    </div>

                    <!-- Locations -->
                    <div>
                        <label class="block text-xl font-black uppercase mb-4 italic tracking-tight underline decoration-4 decoration-[#A3E635]">Deployment Zones</label>
                        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                            @for(Location location : locations)
                                <label class="flex items-center space-x-3 p-3 border-2 border-black cursor-pointer hover:bg-[#FEF202] group transition-colors shadow-[4px_4px_0_0_rgba(0,0,0,1)] active:shadow-none active:translate-x-0.5 active:translate-y-0.5">
                                    <input type="checkbox" 
                                           name="locationIds" 
                                           value="${location.getId()}"
                                           checked="${movie.getLocations().contains(location)}"
                                           class="w-6 h-6 border-2 border-black rounded-none appearance-none checked:bg-black transition-colors">
                                    <span class="text-lg font-black uppercase tracking-tight">${location.getName()}</span>
                                </label>
                            @endfor
                        </div>
                    </div>
                </div>

                <!-- Actions -->
                <div class="flex flex-col sm:flex-row gap-6 pt-2">
                    <button type="submit" class="flex-1 bg-black text-white text-2xl font-black uppercase py-6 brutalist-button shadow-[12px_12px_0_0_rgba(255,144,232,1)] hover:shadow-[8px_8px_0_0_rgba(255,144,232,1)]">
                        Commit Sync
                    </button>
                    <a href="/movies/${movie.getId()}" class="flex-1 bg-white text-black text-2xl font-black uppercase py-6 brutalist-button text-center shadow-[12px_12px_0_0_rgba(0,0,0,1)] hover:shadow-[8px_8px_0_0_rgba(0,0,0,1)]">
                        Abort
                    </a>
                </div>
            </form>
        </div>
    `
)
