@import dev.mbonigabay.mmdb.model.entity.Location
@param Location location
@param String error = null

@template.layout.main(
    title = "Edit Location",
    content = @`
        <div class="max-w-xl mx-auto">
            <h2 class="text-4xl font-black uppercase tracking-tighter mb-8 border-b-4 border-black pb-2 italic">
                Sync Station: ${location.getName()}
            </h2>
            
            <div class="bg-white border-4 border-black p-8 shadow-[12px_12px_0_0_rgba(0,0,0,1)]">
                @if(error != null)
                    <div class="bg-[#FF90E8] border-2 border-black p-3 text-sm text-black font-black uppercase mb-6 flex items-center gap-3">
                        <span>⚠️ ERROR: ${error}</span>
                    </div>
                @endif
                
                <form action="/locations/${location.getId()}/edit" method="post" class="space-y-6">
                    <div>
                        <label for="name" class="block text-xl font-black uppercase mb-2 italic tracking-tight">Access ID</label>
                        <input type="text" 
                               id="name" 
                               name="name" 
                               value="${location.getName()}" 
                               required 
                               class="w-full bg-white border-2 border-black p-4 text-xl font-black focus:outline-none focus:bg-yellow-50">
                    </div>
                    <div>
                        <label for="type" class="block text-xl font-black uppercase mb-2 italic tracking-tight">Module Config</label>
                        <select id="type" name="type" class="w-full bg-white border-2 border-black p-4 text-xl font-black focus:outline-none">
                            @for(Location.LocationType type : Location.LocationType.values())
                                <option value="${type}" selected="${type == location.getType()}">${type}</option>
                            @endfor
                        </select>
                    </div>
                    <div class="flex flex-col sm:flex-row gap-4 pt-4">
                        <button type="submit" class="flex-1 bg-[#A3E635] brutalist-button text-xl font-black uppercase py-4">
                            Commit Update
                        </button>
                        <a href="/locations" class="flex-1 bg-white brutalist-button text-xl font-black uppercase py-4 text-center">
                            Abort
                        </a>
                    </div>
                </form>
            </div>
        </div>
    `
)
