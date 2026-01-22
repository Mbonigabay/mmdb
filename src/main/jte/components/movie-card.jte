@import dev.mbonigabay.mmdb.model.dto.MovieDto
@param MovieDto movie

<a href="/movies/${movie.id()}" class="block brutalist-card hover:-translate-y-2 group overflow-hidden">
    <div class="aspect-[2/3] border-b-4 border-black overflow-hidden bg-black">
        <img src="${movie.posterUrl()}" alt="${movie.title()}" class="w-full h-full object-cover grayscale-0 group-hover:grayscale-0 transition-all">
    </div>
    <div class="p-4 bg-white">
        <h3 class="font-black text-lg leading-tight mb-1 uppercase italic tracking-tighter group-hover:bg-[#FEF202] inline-block px-1 transition-colors">
            ${movie.title()}
        </h3>
        <p class="text-sm font-black text-gray-400 mb-3">${movie.year()}</p>

        <div class="flex flex-wrap gap-2">
            @for(String loc : movie.locationNames())
                <span class="text-[10px] font-black uppercase bg-[#A3E635] border-2 border-black px-2 py-0.5 shadow-[2px_2px_0_0_rgba(0,0,0,1)]">
                    ${loc}
                </span>
            @endfor
        </div>
    </div>
</a>