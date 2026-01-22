@import gg.jte.Content
@param String title
@param Content content

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} | MovieDB</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Public Sans', sans-serif; }
        .brutalist-card { 
            border: 4px solid black; 
            box-shadow: 8px 8px 0px 0px rgba(0,0,0,1);
            background-color: white;
            transition: all 0.2s;
        }
        .brutalist-button {
            border: 3px solid black;
            box-shadow: 4px 4px 0px 0px rgba(0,0,0,1);
            transition: all 0.1s;
        }
        .brutalist-button:active {
            box-shadow: 0px 0px 0px 0px rgba(0,0,0,1);
            transform: translate(4px, 4px);
        }
    </style>
</head>
<body class="bg-[#f0f0f0] text-black min-h-screen pb-12">
    <nav class="bg-[#FEF202] border-b-4 border-black p-3 mb-10 shadow-[0_4px_0_0_rgba(0,0,0,1)]">
        <div class="container mx-auto flex flex-col md:flex-row justify-between items-center gap-4">
            <a href="/" class="flex items-center gap-3 group">
                <div class="w-12 h-12 border-4 border-black shadow-[3px_3px_0_0_rgba(0,0,0,1)] group-hover:shadow-none group-hover:translate-x-0.5 group-hover:translate-y-0.5 transition-all overflow-hidden bg-black">
                    <img src="/images/logo.png" alt="Logo" class="w-full h-full object-cover">
                </div>
                <h1 class="text-xl font-black uppercase tracking-tighter italic">MMDB</h1>
            </a>
            <div class="flex items-center space-x-6 text-sm font-bold">
                <a href="/" class="hover:underline underline-offset-4 decoration-4">Library</a>
                <a href="/locations" class="hover:underline underline-offset-4 decoration-4">Locations</a>
                <a href="/add" class="bg-[#FF90E8] brutalist-button px-4 py-1.5 uppercase tracking-wide text-xs">
                    Add Movie
                </a>
            </div>
        </div>
    </nav>

    <main class="container mx-auto px-4 max-w-7xl">
        ${content}
    </main>
</body>
</html>