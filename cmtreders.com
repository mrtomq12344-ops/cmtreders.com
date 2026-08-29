[Uploading cm_trader_blog_platform.html…]()
# cmtreders.com
Core Topics: Trading Psychology, Risk Management, Price Action &amp; Market Strategies
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CM Trader Blog - Abubakar Khan | Trading Motivation & Guides</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            darkMode: 'class',
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Plus Jakarta Sans', 'sans-serif'],
                    },
                    colors: {
                        brand: {
                            gold: '#f0b90b',
                            green: '#00c087',
                            red: '#f6465d',
                            dark: '#0b0e11',
                            card: '#181a20',
                            accent: '#2563eb'
                        }
                    }
                }
            }
        }
    </script>
    <style>
        body {
            background-color: #0b0e11;
            color: #eaecef;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
        .custom-scrollbar::-webkit-scrollbar {
            width: 5px;
            height: 5px;
        }
        .custom-scrollbar::-webkit-scrollbar-track {
            background: #181a20;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb {
            background: #2b313a;
            border-radius: 4px;
        }
        .quote-card {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.08) 0%, rgba(24, 26, 32, 0.9) 100%);
            border: 1px solid rgba(240, 185, 11, 0.2);
        }
        .blog-card {
            transition: all 0.3s ease;
        }
        .blog-card:hover {
            transform: translateY(-4px);
            border-color: rgba(240, 185, 11, 0.4);
        }
    </style>
</head>
<body class="min-h-screen flex flex-col justify-between bg-[#0b0e11] text-gray-200 custom-scrollbar">

    <!-- TOP HEADER -->
    <header class="sticky top-0 z-40 border-b border-gray-800 bg-[#14151a]/90 backdrop-blur-md px-4 lg:px-8 py-3.5 flex items-center justify-between">
        <!-- Logo & Branding -->
        <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-yellow-500 to-amber-300 flex items-center justify-center font-black text-black text-xl shadow-lg shadow-yellow-500/20">
                CM
            </div>
            <div>
                <div class="flex items-center gap-2">
                    <h1 class="font-bold text-lg tracking-wide text-white leading-none">CM TRADER BLOG</h1>
                    <span class="bg-yellow-500/10 text-yellow-400 text-[10px] px-2 py-0.5 rounded border border-yellow-500/20 font-semibold">MOTIVATION & TIPS</span>
                </div>
                <p class="text-xs text-gray-400 font-medium mt-0.5">Founder & Head Author: <span class="text-white font-semibold">Abubakar Khan</span></p>
            </div>
        </div>

        <!-- Navigation Links (Desktop) -->
        <nav class="hidden md:flex items-center gap-6 text-sm font-semibold">
            <a href="#hero" class="text-yellow-400 hover:text-yellow-300 transition-colors">Home</a>
            <a href="#quotes" class="text-gray-300 hover:text-white transition-colors">Motivational Quotes</a>
            <a href="#blogs" class="text-gray-300 hover:text-white transition-colors">Trading Blogs</a>
            <a href="#contact" class="text-gray-300 hover:text-white transition-colors">Contact Abubakar</a>
        </nav>

        <!-- Quick Contact Button -->
        <div class="flex items-center gap-3">
            <a href="https://wa.me/923710203509" target="_blank" class="flex items-center gap-2 bg-gradient-to-r from-emerald-600 to-teal-600 hover:from-emerald-500 hover:to-teal-500 text-white text-xs font-bold px-4 py-2.5 rounded-xl shadow-lg shadow-emerald-600/20 transition-all">
                <i class="fa-brands fa-whatsapp text-sm"></i> WhatsApp Support
            </a>
        </div>
    </header>

    <!-- MOTIVATION TICKER -->
    <div class="bg-gradient-to-r from-yellow-950/40 via-amber-900/30 to-yellow-950/40 border-b border-yellow-500/20 py-2 px-4 flex items-center justify-between text-xs overflow-hidden">
        <div class="flex items-center gap-2 text-yellow-400 font-bold shrink-0">
            <i class="fa-solid fa-bolt text-yellow-500 animate-pulse"></i>
            <span>DAILY MINDSET:</span>
        </div>
        <div class="overflow-hidden relative w-full ml-3">
            <div id="tickerQuote" class="whitespace-nowrap font-medium text-gray-300 italic transition-all duration-500">
                "Patience in waiting for the setup, discipline in executing the trade. — Abubakar Khan"
            </div>
        </div>
        <button onclick="nextTickerQuote()" class="text-gray-400 hover:text-white shrink-0 ml-2">
            <i class="fa-solid fa-rotate"></i>
        </button>
    </div>

    <!-- HERO BANNER SECTION -->
    <section id="hero" class="relative py-12 px-4 lg:px-8 bg-gradient-to-b from-[#14151a] to-[#0b0e11] border-b border-gray-800">
        <div class="max-w-6xl mx-auto grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            
            <div class="lg:col-span-7 space-y-5">
                <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-yellow-500/10 border border-yellow-500/20 text-yellow-400 text-xs font-semibold">
                    <i class="fa-solid fa-fire text-yellow-500"></i> CM Trader Knowledge Hub
                </div>
                <h2 class="text-3xl sm:text-4xl lg:text-5xl font-extrabold text-white leading-tight">
                    Master Trading Psychology & Build a <span class="text-transparent bg-clip-text bg-gradient-to-r from-yellow-400 via-amber-300 to-yellow-500">Winning Mindset</span>
                </h2>
                <p class="text-gray-300 text-sm sm:text-base leading-relaxed">
                    Welcome to the official blog of <strong class="text-white">Abubakar Khan (CM Trader)</strong>. Discover high-probability trading strategies, golden risk management rules, and motivational wisdom to turn your losses into long-term market success.
                </p>
                <div class="flex flex-wrap gap-3 pt-2">
                    <a href="#blogs" class="bg-yellow-500 hover:bg-yellow-400 text-black font-bold px-6 py-3 rounded-xl text-xs sm:text-sm transition-all shadow-lg shadow-yellow-500/20">
                        Read Latest Diffs & Guides <i class="fa-solid fa-arrow-right ml-1"></i>
                    </a>
                    <a href="#quotes" class="bg-[#1e2329] hover:bg-[#2b313a] text-white font-semibold px-6 py-3 rounded-xl text-xs sm:text-sm border border-gray-700 transition-all">
                        Daily Quotes Hub
                    </a>
                </div>
            </div>

            <!-- Profile Spotlight Card -->
            <div class="lg:col-span-5">
                <div class="bg-gradient-to-br from-[#181a20] to-[#1e2329] border border-gray-800 rounded-3xl p-6 shadow-2xl relative overflow-hidden">
                    <div class="absolute -right-8 -top-8 w-32 h-32 bg-yellow-500/10 rounded-full blur-2xl"></div>
                    <div class="flex items-center gap-4 mb-4">
                        <div class="w-16 h-16 rounded-2xl bg-gradient-to-tr from-yellow-500 to-amber-300 p-1 shadow-lg shrink-0">
                            <div class="w-full h-full rounded-xl bg-[#14151a] flex items-center justify-center font-black text-2xl text-yellow-400">
                                AK
                            </div>
                        </div>
                        <div>
                            <h3 class="font-bold text-lg text-white">Abubakar Khan</h3>
                            <p class="text-xs text-yellow-400 font-semibold">CM Trader Founder & Author</p>
                            <span class="inline-block mt-1 bg-emerald-500/10 text-emerald-400 text-[10px] px-2 py-0.5 rounded font-bold border border-emerald-500/20">
                                <i class="fa-solid fa-circle text-[7px] mr-1"></i> Active Mentor
                            </span>
                        </div>
                    </div>

                    <p class="text-xs text-gray-300 italic mb-4 leading-relaxed bg-[#14151a] p-3 rounded-xl border border-gray-800">
                        "Markets move on human emotions. Master your feelings, obey your risk plan, and profits will automatically follow."
                    </p>

                    <div class="space-y-2 text-xs border-t border-gray-800 pt-3">
                        <div class="flex items-center justify-between text-gray-300">
                            <span class="text-gray-400"><i class="fa-solid fa-phone text-yellow-500 w-4"></i> Phone:</span>
                            <a href="tel:03710203509" class="font-mono font-bold hover:text-yellow-400">03710203509</a>
                        </div>
                        <div class="flex items-center justify-between text-gray-300">
                            <span class="text-gray-400"><i class="fa-solid fa-envelope text-yellow-500 w-4"></i> Email:</span>
                            <a href="mailto:Abubakkarllc5@gmail.com" class="font-mono font-semibold text-[11px] hover:text-yellow-400 truncate max-w-[180px]">Abubakkarllc5@gmail.com</a>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </section>

    <!-- MOTIVATIONAL QUOTES SECTION -->
    <section id="quotes" class="py-12 px-4 lg:px-8 max-w-6xl mx-auto w-full">
        <div class="text-center max-w-2xl mx-auto mb-8">
            <span class="text-xs font-bold text-yellow-400 uppercase tracking-widest">Trader Psychology</span>
            <h2 class="text-2xl sm:text-3xl font-bold text-white mt-1">Motivational Lines by Abubakar Khan</h2>
            <p class="text-xs sm:text-sm text-gray-400 mt-2">Read these golden quotes before taking any trade to keep your emotions in check.</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-5">
            
            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Sabr (Patience) trading ka sab se bara weapon hai. Market jaldbazi karne walon se paisa cheen kar sabr karne walon ko deti hai."
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #1</span>
                </div>
            </div>

            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Risk Management hi farq paida karti hai ek Gambler aur ek Professional CM Trader me. Stop Loss lagana seekho."
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #2</span>
                </div>
            </div>

            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Kabhi bhi market se badla (Revenge Trade) lene ki koshish mat karo. Market hamesha aap se badi hoti hai."
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #3</span>
                </div>
            </div>

            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Loss trading ka ek natural hissa hai. Par ek bada loss aapki ghalti hoti hai. Manage your capital wisely!"
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #4</span>
                </div>
            </div>

            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Trading is 80% Psychology and 20% Strategy. Chart dekhne se pehle apne mind ko control karna seekho."
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #5</span>
                </div>
            </div>

            <div class="quote-card p-5 rounded-2xl flex flex-col justify-between">
                <div>
                    <div class="text-yellow-400 text-2xl mb-2"><i class="fa-solid fa-quote-left"></i></div>
                    <p class="text-sm text-gray-200 font-medium leading-relaxed">
                        "Ek din me ameer banne ke khwab mat dekho. Consistency aur daily chote profits hi long term wealth banate hain."
                    </p>
                </div>
                <div class="mt-4 pt-3 border-t border-yellow-500/10 flex items-center justify-between text-xs">
                    <span class="text-yellow-400 font-semibold">— Abubakar Khan</span>
                    <span class="text-[10px] text-gray-500">CM Trader Rule #6</span>
                </div>
            </div>

        </div>
    </section>

    <!-- TRADING BLOG ARTICLES SECTION -->
    <section id="blogs" class="py-12 px-4 lg:px-8 bg-[#14151a]/50 border-t border-b border-gray-800">
        <div class="max-w-6xl mx-auto">
            
            <div class="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4">
                <div>
                    <span class="text-xs font-bold text-yellow-400 uppercase tracking-widest">Educational Articles</span>
                    <h2 class="text-2xl sm:text-3xl font-bold text-white mt-1">CM Trader Guides & Strategies</h2>
                </div>
                
                <!-- Category Filter Pills -->
                <div class="flex flex-wrap gap-2 text-xs">
                    <button onclick="filterBlogs('all')" class="cat-btn bg-yellow-500 text-black font-bold px-3.5 py-1.5 rounded-lg">All Posts</button>
                    <button onclick="filterBlogs('risk')" class="cat-btn bg-[#1e2329] text-gray-300 font-semibold hover:text-white px-3.5 py-1.5 rounded-lg border border-gray-800">Risk Management</button>
                    <button onclick="filterBlogs('psychology')" class="cat-btn bg-[#1e2329] text-gray-300 font-semibold hover:text-white px-3.5 py-1.5 rounded-lg border border-gray-800">Psychology</button>
                    <button onclick="filterBlogs('strategy')" class="cat-btn bg-[#1e2329] text-gray-300 font-semibold hover:text-white px-3.5 py-1.5 rounded-lg border border-gray-800">Strategies</button>
                </div>
            </div>

            <!-- Blog Grid -->
            <div id="blogGrid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <!-- Dynamic blogs inserted by JS -->
            </div>

        </div>
    </section>

    <!-- CONTACT & PROFILE SECTION -->
    <section id="contact" class="py-12 px-4 lg:px-8 max-w-6xl mx-auto w-full">
        <div class="bg-gradient-to-r from-[#181a20] via-[#1e2329] to-[#181a20] border border-gray-800 rounded-3xl p-6 sm:p-10 shadow-2xl relative overflow-hidden">
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
                
                <div class="lg:col-span-7 space-y-4">
                    <span class="bg-yellow-500/10 text-yellow-400 text-xs font-bold px-3 py-1 rounded-full border border-yellow-500/20">
                        DIRECT MENTORSHIP
                    </span>
                    <h2 class="text-2xl sm:text-3xl font-bold text-white">Have Questions About Trading? Connect with Abubakar Khan</h2>
                    <p class="text-xs sm:text-sm text-gray-300 leading-relaxed">
                        Agar aapko trading seekhni hai, VIP trading signals ya mentorship guide chahiye, toh Abubakar Khan se direct contact karein.
                    </p>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 pt-2 text-xs">
                        <div class="bg-[#14151a] p-4 rounded-2xl border border-gray-800 flex items-center gap-3">
                            <div class="w-10 h-10 rounded-xl bg-emerald-500/10 text-emerald-400 flex items-center justify-center text-lg shrink-0">
                                <i class="fa-solid fa-phone"></i>
                            </div>
                            <div>
                                <span class="text-[10px] text-gray-400 block font-semibold uppercase">Phone / Calls</span>
                                <a href="tel:03710203509" class="text-white font-mono font-bold hover:text-yellow-400">03710203509</a>
                            </div>
                        </div>

                        <div class="bg-[#14151a] p-4 rounded-2xl border border-gray-800 flex items-center gap-3">
                            <div class="w-10 h-10 rounded-lg bg-blue-500/10 text-blue-400 flex items-center justify-center text-lg shrink-0">
                                <i class="fa-solid fa-envelope"></i>
                            </div>
                            <div>
                                <span class="text-[10px] text-gray-400 block font-semibold uppercase">Email Support</span>
                                <a href="mailto:Abubakkarllc5@gmail.com" class="text-white font-mono font-bold hover:text-yellow-400 text-[11px] truncate block max-w-[170px]">Abubakkarllc5@gmail.com</a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-5 flex flex-col items-center justify-center text-center bg-[#14151a] p-6 rounded-2xl border border-gray-800">
                    <div class="w-20 h-20 rounded-full bg-gradient-to-tr from-yellow-500 to-amber-300 p-1 mb-3 shadow-lg">
                        <div class="w-full h-full rounded-full bg-[#181a20] flex items-center justify-center font-black text-2xl text-yellow-400">
                            AK
                        </div>
                    </div>
                    <h3 class="font-bold text-lg text-white">Abubakar Khan</h3>
                    <p class="text-xs text-yellow-400 font-medium mb-4">CM Trader Founder</p>
                    
                    <a href="https://wa.me/923710203509" target="_blank" class="w-full bg-emerald-600 hover:bg-emerald-500 text-white font-bold py-3 rounded-xl text-xs flex items-center justify-center gap-2 shadow-lg shadow-emerald-600/20 transition-all">
                        <i class="fa-brands fa-whatsapp text-base"></i> Chat on WhatsApp (03710203509)
                    </a>
                </div>

            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="bg-[#14151a] border-t border-gray-800 py-6 px-4 text-center text-xs text-gray-400">
        <div class="max-w-6xl mx-auto flex flex-col sm:flex-row items-center justify-between gap-4">
            <div class="flex items-center gap-2">
                <div class="w-6 h-6 rounded-lg bg-yellow-500 text-black font-black flex items-center justify-center text-xs">CM</div>
                <span class="font-bold text-white">CM TRADER BLOG</span>
            </div>
            <p>© 2026 CM Trader — Managed by <strong class="text-white">Abubakar Khan</strong>. All Rights Reserved.</p>
            <div class="flex items-center gap-4">
                <a href="mailto:Abubakkarllc5@gmail.com" class="hover:text-yellow-400">Email</a>
                <a href="tel:03710203509" class="hover:text-yellow-400">Phone</a>
            </div>
        </div>
    </footer>

    <!-- MOBILE BOTTOM NAVIGATION -->
    <nav class="h-14 border-t border-gray-800 bg-[#14151a] flex lg:hidden items-center justify-around shrink-0 sticky bottom-0 z-40 text-xs">
        <a href="#hero" class="flex flex-col items-center gap-1 text-yellow-400 font-semibold">
            <i class="fa-solid fa-house text-base"></i>
            <span>Home</span>
        </a>
        <a href="#quotes" class="flex flex-col items-center gap-1 text-gray-400 hover:text-white">
            <i class="fa-solid fa-quote-left text-base"></i>
            <span>Quotes</span>
        </a>
        <a href="#blogs" class="flex flex-col items-center gap-1 text-gray-400 hover:text-white">
            <i class="fa-solid fa-newspaper text-base"></i>
            <span>Blogs</span>
        </a>
        <a href="#contact" class="flex flex-col items-center gap-1 text-gray-400 hover:text-white">
            <i class="fa-solid fa-address-book text-base"></i>
            <span>Contact</span>
        </a>
    </nav>

    <!-- ARTICLE READER MODAL -->
    <div id="blogModal" class="fixed inset-0 bg-black/80 backdrop-blur-md z-50 flex items-center justify-center p-4 hidden">
        <div class="bg-[#181a20] border border-gray-800 w-full max-w-2xl rounded-3xl p-6 sm:p-8 max-h-[90vh] flex flex-col relative overflow-hidden">
            <button onclick="closeBlogModal()" class="absolute right-5 top-5 text-gray-400 hover:text-white text-xl">
                <i class="fa-solid fa-xmark"></i>
            </button>
            
            <div id="modalContent" class="overflow-y-auto custom-scrollbar pr-2 space-y-4 text-xs sm:text-sm text-gray-300">
                <!-- Dynamically filled article -->
            </div>
        </div>
    </div>

    <!-- JAVASCRIPT APP LOGIC -->
    <script>
        const blogArticles = [
            {
                id: 1,
                category: 'risk',
                title: 'Trading Risk Management: The 2% Golden Rule',
                author: 'Abubakar Khan',
                date: 'Aug 24, 2026',
                readTime: '4 min read',
                tag: 'Risk Management',
                desc: 'Boht se traders account wash kar dete hain kyun ke unke paas risk plan nahi hota. Sikhein 2% rule se apne balance ko safe kaise rakhein.',
                content: `
                    <span class="text-xs text-yellow-400 font-bold uppercase">CM Trader Essential Guide</span>
                    <h2 class="text-xl sm:text-2xl font-bold text-white mt-1 mb-3">Trading Risk Management: The 2% Golden Rule</h2>
                    <p class="text-gray-300">Trading me kamyabi ka raaz indicator me nahi, balke **Risk Control** me hai. Abubakar Khan hamesha yeh baat kehte hain ke jab tak aap apne loss ko limit nahi karenge, aap profit me nahi reh sakte.</p>
                    <h3 class="text-base font-bold text-white mt-4 mb-2">Rule #1: Single Trade Risk Limit</h3>
                    <p>Apne total account balance ka 2% se zyada kisi bhi ek single trade me risk par mat lagayein. Agar aapka balance $1,000 hai, toh ek trade me maximum $20 ka loss hona chahiye.</p>
                    <h3 class="text-base font-bold text-white mt-4 mb-2">Rule #2: Always Set Stop Loss</h3>
                    <p>Bina Stop Loss ke trade lagana aisi gaadi chalana hai jisme brakes na ho. Stop Loss aapke capital ka muhafiz (protector) hota hai.</p>
                    <div class="bg-yellow-500/10 border-l-4 border-yellow-500 p-3 rounded text-yellow-300 my-4 italic">
                        "Market me survive karna seekho, profit apne aap banega." — Abubakar Khan
                    </div>
                `
            },
            {
                id: 2,
                category: 'psychology',
                title: 'How to Control FOMO & Fear While Trading',
                author: 'Abubakar Khan',
                date: 'Aug 22, 2026',
                readTime: '5 min read',
                tag: 'Psychology',
                desc: 'FOMO (Fear Of Missing Out) trading me aapka sab se bada dushman hai. Janiye ise kaise control karein.',
                content: `
                    <span class="text-xs text-yellow-400 font-bold uppercase">Trading Mindset</span>
                    <h2 class="text-xl sm:text-2xl font-bold text-white mt-1 mb-3">How to Control FOMO & Fear While Trading</h2>
                    <p>Jab koi candle tez bhagne lagti hai, toh aksar new traders dar ke maare running trade me ghus jaate hain. Ise **FOMO** kehte hain aur yeh ziada tar loss ka sabab banta hai.</p>
                    <h3 class="text-base font-bold text-white mt-4 mb-2">Abubakar Khan's Advice on FOMO:</h3>
                    <ul class="list-disc pl-5 space-y-2 text-gray-300">
                        <li>Hamesha Retreatment aur Retest ka wait karein.</li>
                        <li>Chuti hui trade ke peeche mat bhago, market hamesha doosra mauka deti hai.</li>
                        <li>Daily target set karein aur target achieve hote hi market close kar dein.</li>
                    </ul>
                `
            },
            {
                id: 3,
                category: 'strategy',
                title: 'Price Action & Breakout Trading Strategy',
                author: 'Abubakar Khan',
                date: 'Aug 18, 2026',
                readTime: '6 min read',
                tag: 'Strategy',
                desc: 'Chart patterns aur Support/Resistance breakout ko accurately confirm karne ka simple tariqa.',
                content: `
                    <span class="text-xs text-yellow-400 font-bold uppercase">Technical Analysis</span>
                    <h2 class="text-xl sm:text-2xl font-bold text-white mt-1 mb-3">Price Action & Breakout Trading Strategy</h2>
                    <p>Indicators aksar lag karte hain, lekin Price Action real-time price movement batata hai. Abubakar Khan ki pasandida strategy breakout trading par mabni hai.</p>
                    <h3 class="text-base font-bold text-white mt-4 mb-2">Breakout Confirmation Steps:</h3>
                    <ol class="list-decimal pl-5 space-y-2 text-gray-300">
                        <li>Strong Key Support & Resistance levels mark karein.</li>
                        <li>High volume candle ki closing ka wait karein.</li>
                        <li>Fakeout se bachne ke liye retest par entry lein.</li>
                    </ol>
                `
            }
        ];

        const tickerQuotes = [
            "Patience in waiting for the setup, discipline in executing the trade. — Abubakar Khan",
            "Risk comes from not knowing what you're doing. Master your chart. — CM Trader",
            "Never risk more than 2% of your account on a single trade. — Abubakar Khan",
            "Trading is 80% Psychology and 20% Execution."
        ];

        let tickerIdx = 0;

        window.onload = function() {
            renderBlogCards(blogArticles);
        };

        function nextTickerQuote() {
            tickerIdx = (tickerIdx + 1) % tickerQuotes.length;
            const elem = document.getElementById('tickerQuote');
            elem.style.opacity = 0;
            setTimeout(() => {
                elem.innerText = `"${tickerQuotes[tickerIdx]}"`;
                elem.style.opacity = 1;
            }, 300);
        }

        function renderBlogCards(articles) {
            const container = document.getElementById('blogGrid');
            container.innerHTML = '';

            articles.forEach(item => {
                const html = `
                    <div class="blog-card bg-[#181a20] border border-gray-800 rounded-2xl p-5 flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between text-[11px] mb-3">
                                <span class="bg-yellow-500/10 text-yellow-400 px-2.5 py-1 rounded-md font-bold border border-yellow-500/20">${item.tag}</span>
                                <span class="text-gray-400">${item.readTime}</span>
                            </div>
                            <h3 class="font-bold text-base text-white hover:text-yellow-400 transition-colors leading-snug mb-2">${item.title}</h3>
                            <p class="text-xs text-gray-400 line-clamp-3 leading-relaxed mb-4">${item.desc}</p>
                        </div>

                        <div class="pt-4 border-t border-gray-800 flex items-center justify-between text-xs">
                            <div class="flex items-center gap-2">
                                <div class="w-7 h-7 rounded-full bg-yellow-500 text-black font-bold flex items-center justify-center text-[10px]">AK</div>
                                <span class="text-gray-300 font-medium">${item.author}</span>
                            </div>
                            <button onclick="openArticle(${item.id})" class="text-yellow-400 hover:text-yellow-300 font-bold flex items-center gap-1">
                                Read <i class="fa-solid fa-arrow-right text-[10px]"></i>
                            </button>
                        </div>
                    </div>
                `;
                container.innerHTML += html;
            });
        }

        function filterBlogs(cat) {
            document.querySelectorAll('.cat-btn').forEach(btn => {
                btn.className = 'cat-btn bg-[#1e2329] text-gray-300 font-semibold hover:text-white px-3.5 py-1.5 rounded-lg border border-gray-800';
            });
            event.target.className = 'cat-btn bg-yellow-500 text-black font-bold px-3.5 py-1.5 rounded-lg';

            if(cat === 'all') {
                renderBlogCards(blogArticles);
            } else {
                const filtered = blogArticles.filter(b => b.category === cat);
                renderBlogCards(filtered);
            }
        }

        function openArticle(id) {
            const found = blogArticles.find(b => b.id === id);
            if(found) {
                document.getElementById('modalContent').innerHTML = found.content;
                document.getElementById('blogModal').classList.remove('hidden');
            }
        }

        function closeBlogModal() {
            document.getElementById('blogModal').classList.add('hidden');
        }
    </script>
</body>
</html>
