@import dev.mbonigabay.mmdb.model.entity.Movie
@import dev.mbonigabay.mmdb.model.entity.Location

@param Movie movie

@template.layout.main(
    title = movie.getTitle(),
    content = @`
        <div class="max-w-5xl mx-auto bg-white border-4 border-black shadow-[12px_12px_0_0_rgba(0,0,0,1)] overflow-hidden">
            <div class="md:flex">
                <!-- Poster -->
                <div class="md:flex-shrink-0 border-r-4 border-black bg-black">
                    <img class="h-full w-full object-cover md:w-[320px]" src="${movie.getPosterUrl()}" alt="${movie.getTitle()} Poster">
                </div>
                
                <!-- Details -->
                <div class="p-8 w-full flex flex-col">
                    <div class="flex flex-col sm:flex-row justify-between items-start gap-4 mb-6">
                        <div>
                             <div class="bg-[#FF90E8] border-2 border-black px-2 py-0.5 text-xs font-black uppercase tracking-widest inline-block mb-3 shadow-[2px_2px_0_0_rgba(0,0,0,1)]">${movie.getGenre()}</div>
                             <h1 class="block text-4xl leading-none font-black uppercase tracking-tighter italic">${movie.getTitle()}</h1>
                             <p class="mt-2 text-xl font-black text-gray-400 uppercase italic">SIGNAL LOADED: ${movie.getYear()}</p>
                        </div>
                        @if(movie.getRating() != null)
                             <div class="bg-[#FEF202] border-4 border-black h-20 w-20 flex flex-col items-center justify-center shadow-[4px_4px_0_0_rgba(0,0,0,1)]">
                                 <span class="text-[10px] font-black uppercase tracking-tighter">Rating</span>
                                 <span class="text-3xl font-black italic tracking-tighter">${movie.getRating()}</span>
                             </div>
                        @endif
                    </div>

                    <div class="space-y-6 flex-grow">
                        <div class="grid grid-cols-1 gap-6 sm:grid-cols-2 bg-[#f0f0f0] border-2 border-black p-4 shadow-[4px_4px_0_0_rgba(0,0,0,1)]">
                            <div>
                                <dt class="text-[10px] font-black uppercase tracking-widest text-[#FF90E8] mb-1">Director</dt>
                                <dd class="text-lg font-black uppercase tracking-tight italic line-clamp-1">${movie.getDirector()}</dd>
                            </div>
                            <div>
                                <dt class="text-[10px] font-black uppercase tracking-widest text-[#FF90E8] mb-1">IMDb Index</dt>
                                <dd class="text-lg font-black uppercase tracking-tight italic">${movie.getImdbId()}</dd>
                            </div>
                             @if(movie.getNotes() != null && !movie.getNotes().isBlank())
                            <div class="sm:col-span-2 border-t border-black pt-3">
                                <dt class="text-[10px] font-black uppercase tracking-widest text-[#FF90E8] mb-1">System Notes</dt>
                                <dd class="text-md font-bold italic leading-relaxed">${movie.getNotes()}</dd>
                            </div>
                            @endif
                        </div>

                        <!-- Locations -->
                        <div class="bg-[#A3E635] border-4 border-black p-4 shadow-[4px_4px_0_0_rgba(0,0,0,1)]">
                            <h3 class="text-lg font-black uppercase mb-3 italic underline decoration-2 underline-offset-2">Active Deployments</h3>
                            <div class="flex flex-wrap gap-3">
                                 @if(movie.getLocations().isEmpty())
                                    <span class="text-lg font-black uppercase opacity-20 italic">Offline</span>
                                 @else
                                    @for(Location location : movie.getLocations())
                                        <div class="bg-white border-2 border-black px-3 py-1.5 shadow-[2px_2px_0_0_rgba(0,0,0,1)]">
                                            <span class="text-md font-black uppercase tracking-tight italic">${location.getName()}</span>
                                            <span class="block text-[8px] font-black uppercase tracking-widest text-gray-400 mt-1">Module: ${location.getType()}</span>
                                        </div>
                                    @endfor
                                 @endif
                            </div>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="mt-10 flex flex-wrap gap-4">
                        <a href="/" class="bg-white brutalist-button text-xl font-black uppercase px-8 py-3">
                            Back
                        </a>
                        <a href="/movies/${movie.getId()}/edit" class="bg-[#FEF202] brutalist-button text-xl font-black uppercase px-8 py-3">
                            Modify
                        </a>
                        <form action="/movies/${movie.getId()}/delete" method="post" onsubmit="return confirm('INITIATE FULL DATA WIPE?');" class="flex-grow sm:flex-grow-0">
                            <button type="submit" class="w-full bg-black text-white brutalist-button text-xl font-black uppercase px-8 py-3">
                                Purge
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    `
)
