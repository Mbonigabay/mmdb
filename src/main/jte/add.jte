@import dev.mbonigabay.mmdb.model.dto.OmdbResponse
@import dev.mbonigabay.mmdb.model.entity.Location
@import java.util.List

@param List<Location> locations
@param List<OmdbResponse> suggestions = null
@param String query = null
@param OmdbResponse selectedMovie = null

@template.layout.main(
    title = "Add Movie",
    content = @`
        <div class="max-w-4xl mx-auto">
            <h2 class="text-4xl font-black uppercase tracking-tighter mb-8 border-b-4 border-black pb-2 italic">
                Add New Shot
            </h2>

            <!-- Search Section -->
            <div class="bg-[#BC95D4] border-4 border-black p-6 shadow-[8px_8px_0_0_rgba(0,0,0,1)] mb-10">
                <h3 class="text-xl font-black uppercase mb-3">Quick Search (OMDb)</h3>
                <form action="/add" method="get" class="flex flex-col md:flex-row gap-4">
                    <input type="text" name="query" value="${query}" placeholder="Find metadata..." class="flex-grow bg-white border-2 border-black p-3 text-lg font-bold focus:outline-none">
                    <button type="submit" class="bg-black text-white text-lg font-black uppercase px-6 py-3 brutalist-button whitespace-nowrap">Search</button>
                </form>

                @if(suggestions != null && !suggestions.isEmpty())
                    <div class="mt-6 grid grid-cols-1 md:grid-cols-2 gap-4">
                        @for(OmdbResponse s : suggestions)
                            <div class="flex justify-between items-center bg-white border-2 border-black p-3 shadow-[4px_4px_0_0_rgba(0,0,0,1)]">
                                <div>
                                    <h4 class="font-black text-md uppercase tracking-tight">${s.title()}</h4>
                                    <p class="text-[10px] font-bold text-gray-400">${s.year()} | ${s.director()}</p>
                                </div>
                                <a href="/add?imdbId=${s.imdbId()}" class="bg-[#A3E635] brutalist-button text-[9px] font-black uppercase px-2 py-1.5 ml-4">Select</a>
                            </div>
                        @endfor
                    </div>
                @elseif(query != null)
                    <p class="mt-4 text-lg font-black uppercase underline decoration-2 decoration-red-500">No signals found.</p>
                @endif
            </div>
            
            <form action="/add" method="post" class="space-y-10">
                <div class="bg-white border-4 border-black p-6 shadow-[8px_8px_0_0_rgba(0,0,0,1)]">
                    @if(selectedMovie != null)
                        <input type="hidden" name="imdbId" value="${selectedMovie.imdbId()}">
                        <div class="bg-[#FF90E8] border-2 border-black p-4 mb-6 shadow-[4px_4px_0_0_rgba(0,0,0,1)]">
                            <p class="text-[10px] font-black uppercase tracking-widest mb-1 border-b border-black inline-block">Confirmed Signal</p>
                            <h3 class="text-2xl font-black uppercase tracking-tight italic">${selectedMovie.title()} (${selectedMovie.year()})</h3>
                            <p class="text-lg font-bold mt-1">${selectedMovie.director()}</p>
                        </div>
                        <input type="hidden" name="title" value="${selectedMovie.title()}">
                    @else
                        <!-- Title Field -->
                        <div class="mb-6">
                            <label for="title" class="block text-xl font-black uppercase mb-3 italic">Film Title</label>
                            <input type="text" 
                                   id="title" 
                                   name="title" 
                                   required
                                   class="w-full bg-white border-2 border-black p-4 text-xl font-black focus:outline-none focus:bg-yellow-50"
                                   placeholder="e.g. BLADE RUNNER 2049">
                            <p class="mt-2 text-[10px] font-black uppercase text-gray-400 tracking-tighter">Enter manually or use the scanner above.</p>
                        </div>
                    @endif

                    <!-- Locations Field -->
                    <div>
                        <label class="block text-xl font-black uppercase mb-4 italic tracking-tight underline decoration-4 decoration-[#FEF202]">Station Access</label>
                        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                            @for(Location location : locations)
                                <label class="flex items-center space-x-3 p-3 border-2 border-black cursor-pointer hover:bg-[#A3E635] group transition-colors shadow-[4px_4px_0_0_rgba(0,0,0,1)] active:shadow-none active:translate-x-0.5 active:translate-y-0.5">
                                    <input type="checkbox" 
                                           name="locationIds" 
                                           value="${location.getId()}"
                                           class="w-6 h-6 border-2 border-black rounded-none appearance-none checked:bg-black transition-colors">
                                    <span class="text-lg font-black uppercase tracking-tight">${location.getName()}</span>
                                </label>
                            @endfor
                        </div>
                    </div>
                </div>

                <!-- Submit Button -->
                <div class="pt-4">
                    <button type="submit" 
                            class="w-full bg-[#FEF202] text-black text-2xl font-black uppercase py-4 border-4 border-black shadow-[8px_8px_0_0_rgba(0,0,0,1)] hover:shadow-[6px_6px_0_0_rgba(0,0,0,1)] hover:-translate-y-0.5 active:shadow-none active:translate-y-2 transition-all">
                        Commit to Database
                    </button>
                </div>
            </form>
        </div>
    `
)
