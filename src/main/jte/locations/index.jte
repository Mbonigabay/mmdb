@import dev.mbonigabay.mmdb.model.entity.Location
@import java.util.List
@param List<Location> locations
@param String error = null

@template.layout.main(
    title = "Manage Locations",
    content = @`
        <div class="flex justify-between items-baseline mb-8 border-b-4 border-black pb-2 italic">
            <h2 class="text-4xl font-black uppercase tracking-tighter">Access Points</h2>
            <p class="text-sm font-black bg-white border-2 border-black px-3 py-0.5 shadow-[2px_2px_0_0_rgba(0,0,0,1)] uppercase">
                ${locations.size()} Active
            </p>
        </div>

        @if(error != null)
            <div class="bg-[#FF90E8] border-4 border-black p-3 text-sm text-black font-black uppercase mb-10 shadow-[6px_6px_0_0_rgba(0,0,0,1)] flex items-center gap-3">
                <span class="text-xl">⚠️</span>
                <span>ERROR: ${error}</span>
            </div>
        @endif

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-10">
            <!-- List Locations -->
            <div class="lg:col-span-2 space-y-4">
                @if(locations.isEmpty())
                    <div class="bg-white border-4 border-black p-10 text-center shadow-[6px_6px_0_0_rgba(0,0,0,1)]">
                        <p class="text-xl font-black uppercase text-gray-300 italic tracking-widest">No stations configured.</p>
                    </div>
                @else
                    @for(Location location : locations)
                        <div class="brutalist-card p-4 flex justify-between items-center group hover:bg-[#A3E635]">
                            <div>
                                <h3 class="text-2xl font-black uppercase italic tracking-tighter leading-none mb-1">${location.getName()}</h3>
                                <span class="bg-white border text-[9px] border-black px-1.5 py-0.5 font-black uppercase shadow-[1px_1px_0_0_rgba(0,0,0,1)]">${location.getType()}</span>
                            </div>
                            <div class="flex items-center space-x-3">
                                <a href="/locations/${location.getId()}/edit" class="bg-white brutalist-button px-3 py-1.5 font-black uppercase text-xs">Edit</a>
                                <form action="/locations/${location.getId()}/delete" method="post" onsubmit="return confirm('ABORT STATION?');">
                                    <button type="submit" class="bg-black text-white brutalist-button px-3 py-1.5 font-black uppercase text-xs">Delete</button>
                                </form>
                            </div>
                        </div>
                    @endfor
                @endif
            </div>

            <!-- Add Location Form -->
            <div class="bg-[#FEF202] border-4 border-black p-6 shadow-[8px_8px_0_0_rgba(0,0,0,1)] h-fit sticky top-8">
                <h3 class="text-xl font-black uppercase mb-6 italic tracking-tight underline decoration-4 decoration-white">Deploy Station</h3>
                <form action="/locations" method="post" class="space-y-6">
                    <div>
                        <label for="name" class="block text-sm font-black uppercase mb-2">Callsign</label>
                        <input type="text" id="name" name="name" required class="w-full bg-white border-2 border-black p-3 text-lg font-bold focus:outline-none focus:bg-pink-50" placeholder="E.G. SECTOR 7">
                    </div>
                    <div>
                        <label for="type" class="block text-sm font-black uppercase mb-2">Module Type</label>
                        <select id="type" name="type" class="w-full bg-white border-2 border-black p-3 text-lg font-bold focus:outline-none">
                            @for(Location.LocationType type : Location.LocationType.values())
                                <option value="${type}">${type}</option>
                            @endfor
                        </select>
                    </div>
                    <button type="submit" class="w-full bg-black text-white text-lg font-black uppercase py-4 brutalist-button mt-2">
                        Initialize
                    </button>
                </form>
            </div>
        </div>
    `
)
