@import dev.mbonigabay.mmdb.model.dto.MovieDto
@import dev.mbonigabay.mmdb.model.entity.Location
@import java.util.List
@param List<MovieDto> movies
@param List<Location> locations
@param String search = null
@param String sort = null
@param Long locationId = null

@template.layout.main(
    title = "My Collection",
    content = @`
        <div class="flex justify-between items-baseline mb-8 border-b-4 border-black pb-2">
            <h2 class="text-4xl font-black uppercase tracking-tighter">My Collection</h2>
            <p class="text-sm font-bold bg-white border-2 border-black px-3 py-0.5 shadow-[2px_2px_0_0_rgba(0,0,0,1)]">
                ${movies.size()} SHOTS
            </p>
        </div>

        <div class="bg-[#A3E635] border-4 border-black p-6 shadow-[8px_8px_0_0_rgba(0,0,0,1)] mb-12">
            <form action="/" method="get" class="flex flex-col lg:flex-row gap-6 items-end">
                <div class="flex-grow w-full">
                    <label for="search" class="block text-sm font-black uppercase mb-1">Search Library</label>
                    <input type="text" 
                           id="search" 
                           name="search" 
                           value="${search}" 
                           placeholder="Type to find..."
                           class="w-full bg-white border-2 border-black p-2 text-lg font-bold focus:outline-none focus:bg-yellow-50 placeholder:text-gray-400">
                </div>
                
                <div class="w-full lg:w-48">
                    <label for="locationId" class="block text-sm font-black uppercase mb-1">Location</label>
                    <select id="locationId" 
                            name="locationId" 
                            class="w-full bg-white border-2 border-black p-2 text-lg font-bold focus:outline-none">
                        <option value="">All Points</option>
                        @for(Location loc : locations)
                            <option value="${loc.getId()}" selected="${loc.getId().equals(locationId)}">${loc.getName()}</option>
                        @endfor
                    </select>
                </div>

                <div class="w-full lg:w-48">
                    <label for="sort" class="block text-sm font-black uppercase mb-1">Sort Order</label>
                    <select id="sort" 
                            name="sort" 
                            class="w-full bg-white border-2 border-black p-2 text-lg font-bold focus:outline-none">
                        <option value="id" selected="${"id".equals(sort)}">Newest</option>
                        <option value="title" selected="${"title".equals(sort)}">A-Z</option>
                        <option value="year" selected="${"year".equals(sort)}">Year</option>
                        <option value="rating" selected="${"rating".equals(sort)}">Rating</option>
                        <option value="location" selected="${"location".equals(sort)}">Location</option>
                    </select>
                </div>
                <button type="submit" class="w-full lg:w-auto bg-black text-white text-lg font-black uppercase px-8 py-2.5 brutalist-button whitespace-nowrap">
                    Update View
                </button>
            </form>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-8">
            @if(movies.isEmpty())
                <div class="col-span-full text-center py-20 bg-white border-4 border-black shadow-[6px_6px_0_0_rgba(0,0,0,1)]">
                    <p class="text-2xl font-black uppercase italic tracking-widest text-gray-300">Nothing here yet.</p>
                </div>
            @else
                @for(MovieDto movie : movies)
                    @template.components.movie-card(movie = movie)
                @endfor
            @endif
        </div>
    `
)