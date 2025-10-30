import SwiftUI

struct Episode: Identifiable, Hashable {
    let id = UUID()
    let episodeNumber: Int
    let title: String
    let duration: String
    let description: String
}

struct HomeImageItem: Identifiable, Hashable {
    let id = UUID()
    let imageName: String
    let posterImageName: String
    let title: String
    let description: String
    let cast: [String]
    let creator: String
    let genres: [String]
    let episodes: [Episode]
}

struct Category: Identifiable {
    let id = UUID()
    let title: String
}

let categories: [Category] = [
    Category(title: "Available for Download"),
    Category(title: "For Squid Game Fans"),
    Category(title: "WWE"),
    Category(title: "Hindi"),
    Category(title: "Tamil"),
    Category(title: "Telugu"),
    Category(title: "Malayalam"),
    Category(title: "Marathi"),
    Category(title: "English"),
    Category(title: "Action"),
    Category(title: "Sports"),
    Category(title: "Anime"),
    Category(title: "Award Winners"),
    Category(title: "Biographical"),
    Category(title: "Blockbusters"),
    Category(title: "Bollywood"),
    Category(title: "Kids & Family"),
    Category(title: "Comedies"),
    Category(title: "Documentaries"),
    Category(title: "Dramas"),
    Category(title: "Fantasy"),
    Category(title: "Hollywood"),
    Category(title: "Horror")
]

struct HomeMockData {
    
    
    static let squidGameEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Red Light, Green Light", duration: "1h", description: "Gi-hun enters a deadly survival game."),
        Episode(episodeNumber: 2, title: "Hell", duration: "1h 3m", description: "Players vote on whether to leave."),
        Episode(episodeNumber: 3, title: "The Umbrella", duration: "55m", description: "The sugar game proves fatal."),
        Episode(episodeNumber: 4, title: "Stick to the Team", duration: "56m", description: "Tug-of-war with lives at stake."),
        Episode(episodeNumber: 5, title: "A Fair World", duration: "52m", description: "Chaos erupts after lights out."),
        Episode(episodeNumber: 6, title: "Gganbu", duration: "1h 2m", description: "Marbles test bonds and betrayal."),
        Episode(episodeNumber: 7, title: "VIPS", duration: "59m", description: "Masked men host wealthy guests."),
        Episode(episodeNumber: 8, title: "One Lucky Day", duration: "56m", description: "The final showdown begins.")
    ]

    static let theRookieEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Pilot", duration: "45m", description: "Nolan starts his career as a rookie cop."),
        Episode(episodeNumber: 2, title: "Crash Course", duration: "42m", description: "An intense pursuit teaches a hard lesson."),
        Episode(episodeNumber: 3, title: "The Roundup", duration: "44m", description: "The team tackles rising gang violence."),
        Episode(episodeNumber: 4, title: "Manhunt", duration: "43m", description: "A fugitive escapes custody."),
        Episode(episodeNumber: 5, title: "The Ride-Along", duration: "41m", description: "Civilians join cops on patrol."),
        Episode(episodeNumber: 6, title: "True Crime", duration: "45m", description: "A podcast host complicates an investigation."),
        Episode(episodeNumber: 7, title: "Breaking Point", duration: "46m", description: "A suspect threatens Nolan’s family."),
        Episode(episodeNumber: 8, title: "Officer Down", duration: "44m", description: "A tragedy rocks the station.")
    ]

    static let tsukimichiEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Moonlit Beginnings", duration: "24m", description: "Makoto is rejected by the goddess."),
        Episode(episodeNumber: 2, title: "Wasteland Welcome", duration: "25m", description: "He explores the edge world."),
        Episode(episodeNumber: 3, title: "A Dragon's Pact", duration: "23m", description: "A powerful dragon joins him."),
        Episode(episodeNumber: 4, title: "Village of Demis", duration: "26m", description: "Makoto builds a new society."),
        Episode(episodeNumber: 5, title: "Merchant's Dilemma", duration: "24m", description: "He starts trading with humans."),
        Episode(episodeNumber: 6, title: "Duel of Fates", duration: "25m", description: "Makoto faces a corrupt hero."),
        Episode(episodeNumber: 7, title: "Echoes of Earth", duration: "26m", description: "A glimpse into Makoto’s past."),
        Episode(episodeNumber: 8, title: "Balance Breaker", duration: "27m", description: "Makoto’s power stirs gods.")
    ]

    static let raid2Episodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Prison Entry", duration: "48m", description: "Rama enters Jakarta’s underworld."),
        Episode(episodeNumber: 2, title: "Family Ties", duration: "50m", description: "Loyalties are tested."),
        Episode(episodeNumber: 3, title: "The Pit", duration: "47m", description: "A trap goes horribly wrong."),
        Episode(episodeNumber: 4, title: "Blood Oath", duration: "49m", description: "An alliance is forged in violence."),
        Episode(episodeNumber: 5, title: "Behind the Mask", duration: "46m", description: "An old rival returns."),
        Episode(episodeNumber: 6, title: "Shadows", duration: "45m", description: "The syndicate plots revenge."),
        Episode(episodeNumber: 7, title: "The Ascent", duration: "51m", description: "Rama gains the boss’s trust."),
        Episode(episodeNumber: 8, title: "Final Strike", duration: "53m", description: "Everything explodes in chaos.")
    ]

    static let oldGuard2Episodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Wounds That Don’t Heal", duration: "50m", description: "The immortals face a new threat."),
        Episode(episodeNumber: 2, title: "Old Enemies", duration: "49m", description: "A familiar face reappears."),
        Episode(episodeNumber: 3, title: "Shifting Lines", duration: "51m", description: "The group questions its future."),
        Episode(episodeNumber: 4, title: "Betrayal", duration: "52m", description: "A team member switches sides."),
        Episode(episodeNumber: 5, title: "Codename Phoenix", duration: "50m", description: "A weapon to end immortality."),
        Episode(episodeNumber: 6, title: "Run and Gun", duration: "48m", description: "An ambush forces them to flee."),
        Episode(episodeNumber: 7, title: "The Vault", duration: "47m", description: "Secrets buried for centuries."),
        Episode(episodeNumber: 8, title: "Immortal End", duration: "53m", description: "A final battle across the world.")
    ]

    static let kapilShowEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Bollywood Madness", duration: "52m", description: "The biggest stars bring chaos."),
        Episode(episodeNumber: 2, title: "Sports Special", duration: "48m", description: "Athletes take the hot seat."),
        Episode(episodeNumber: 3, title: "Retro Rewind", duration: "49m", description: "Skits from the golden era."),
        Episode(episodeNumber: 4, title: "Comedy Face-Off", duration: "50m", description: "Stand-up guests roast the host."),
        Episode(episodeNumber: 5, title: "Festive Frenzy", duration: "51m", description: "A Diwali-themed laughter riot."),
        Episode(episodeNumber: 6, title: "Crime and Chai", duration: "47m", description: "Detective characters steal the show."),
        Episode(episodeNumber: 7, title: "Drama Queens", duration: "49m", description: "TV bahus show their real side."),
        Episode(episodeNumber: 8, title: "Musical Masti", duration: "53m", description: "A night of song, dance, and jokes.")
    ]

    static let ranaNaiduEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "The Fixer", duration: "46m", description: "Rana solves a scandal for a superstar."),
        Episode(episodeNumber: 2, title: "Daddy’s Out", duration: "44m", description: "His father returns from prison."),
        Episode(episodeNumber: 3, title: "Old Ties", duration: "45m", description: "The past resurfaces violently."),
        Episode(episodeNumber: 4, title: "Underworld Heat", duration: "47m", description: "New clients, new problems."),
        Episode(episodeNumber: 5, title: "Power Play", duration: "48m", description: "Rana becomes a target."),
        Episode(episodeNumber: 6, title: "The Leak", duration: "49m", description: "A betrayal causes chaos."),
        Episode(episodeNumber: 7, title: "Family Matters", duration: "46m", description: "His brother crosses the line."),
        Episode(episodeNumber: 8, title: "No Loose Ends", duration: "50m", description: "Rana ties up unfinished business.")
    ]
    static let blackCloverEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Asta's Oath", duration: "24m", description: "Asta dreams big."),
        Episode(episodeNumber: 2, title: "Yuno’s Gift", duration: "23m", description: "The rival receives a rare grimoire."),
        Episode(episodeNumber: 3, title: "Knight’s Test", duration: "25m", description: "Asta takes the Magic Knights exam."),
        Episode(episodeNumber: 4, title: "Dungeon Duel", duration: "26m", description: "Asta faces rival magic squads."),
        Episode(episodeNumber: 5, title: "Frost and Fire", duration: "24m", description: "A dangerous mission in the north."),
        Episode(episodeNumber: 6, title: "Beasts Below", duration: "27m", description: "Creatures emerge from dungeons."),
        Episode(episodeNumber: 7, title: "Sibling Swords", duration: "25m", description: "Noelle trains with Asta."),
        Episode(episodeNumber: 8, title: "Kingdoms Collide", duration: "26m", description: "War threatens the Clover realm.")
    ]

    static let darkEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Secrets", duration: "53m", description: "A boy vanishes in a German town."),
        Episode(episodeNumber: 2, title: "Lies", duration: "55m", description: "The mystery deepens."),
        Episode(episodeNumber: 3, title: "Past and Present", duration: "57m", description: "Winden's timelines blur."),
        Episode(episodeNumber: 4, title: "Double Lives", duration: "52m", description: "Affairs and deception unfold."),
        Episode(episodeNumber: 5, title: "Truths", duration: "56m", description: "Jonas finds a hidden passage."),
        Episode(episodeNumber: 6, title: "The Door", duration: "59m", description: "The past returns through time."),
        Episode(episodeNumber: 7, title: "Crossroads", duration: "58m", description: "Characters meet their younger selves."),
        Episode(episodeNumber: 8, title: "Alpha and Omega", duration: "61m", description: "The beginning is the end.")
    ]

    static let aliceInBorderlandEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "The Game Begins", duration: "48m", description: "Arisu wakes up in an empty Tokyo."),
        Episode(episodeNumber: 2, title: "Stay Alive", duration: "49m", description: "Each game becomes deadlier."),
        Episode(episodeNumber: 3, title: "Wired Trap", duration: "50m", description: "The group uncovers game secrets."),
        Episode(episodeNumber: 4, title: "Safehouse", duration: "47m", description: "A brief moment of peace."),
        Episode(episodeNumber: 5, title: "Hearts and Minds", duration: "48m", description: "The group faces betrayal."),
        Episode(episodeNumber: 6, title: "Crossfire", duration: "51m", description: "Teams battle for survival."),
        Episode(episodeNumber: 7, title: "Last Card", duration: "53m", description: "A deadly final round begins."),
        Episode(episodeNumber: 8, title: "Borderless", duration: "54m", description: "The truth about the games is revealed.")
    ]

    static let arcaneEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Welcome to Piltover", duration: "41m", description: "Vi and Jinx’s origins unfold."),
        Episode(episodeNumber: 2, title: "Different Worlds", duration: "43m", description: "Science clashes with magic."),
        Episode(episodeNumber: 3, title: "The Undercity", duration: "44m", description: "Silco’s forces rise."),
        Episode(episodeNumber: 4, title: "Truce", duration: "42m", description: "Tensions build between the cities."),
        Episode(episodeNumber: 5, title: "The Monster You Created", duration: "45m", description: "Jinx spirals into chaos."),
        Episode(episodeNumber: 6, title: "Echoes", duration: "47m", description: "Old friends reunite."),
        Episode(episodeNumber: 7, title: "Power Shift", duration: "48m", description: "Weapons and alliances shift."),
        Episode(episodeNumber: 8, title: "The Fall", duration: "49m", description: "Fates collide in the finale.")
    ]

    static let mindhunterEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Criminal Profiling", duration: "60m", description: "Ford interviews a killer."),
        Episode(episodeNumber: 2, title: "Patterns", duration: "58m", description: "The team identifies a trend."),
        Episode(episodeNumber: 3, title: "Code of Silence", duration: "59m", description: "The FBI faces internal friction."),
        Episode(episodeNumber: 4, title: "The Interview", duration: "61m", description: "They confront a notorious inmate."),
        Episode(episodeNumber: 5, title: "Crossed Wires", duration: "57m", description: "Local police resist the new methods."),
        Episode(episodeNumber: 6, title: "Case Study", duration: "56m", description: "An open case mimics old ones."),
        Episode(episodeNumber: 7, title: "In the Mind", duration: "59m", description: "A chilling conversation unfolds."),
        Episode(episodeNumber: 8, title: "Breakthrough", duration: "62m", description: "They finally crack the case.")
    ]

    static let peakyBlindersEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "The Beginning", duration: "57m", description: "Tommy Shelby consolidates power."),
        Episode(episodeNumber: 2, title: "Black Market", duration: "55m", description: "The gang’s grip tightens."),
        Episode(episodeNumber: 3, title: "The Bookmaker", duration: "56m", description: "Illegal betting becomes dangerous."),
        Episode(episodeNumber: 4, title: "Enemies", duration: "58m", description: "Rivals take aim at the Shelbys."),
        Episode(episodeNumber: 5, title: "The Factory", duration: "54m", description: "Labor disputes boil over."),
        Episode(episodeNumber: 6, title: "A Broken Line", duration: "56m", description: "Family matters rise to the surface."),
        Episode(episodeNumber: 7, title: "The Coup", duration: "59m", description: "Political ambitions escalate."),
        Episode(episodeNumber: 8, title: "The Finale", duration: "61m", description: "A war looms over Birmingham.")
    ]

    static let cyberpunkEpisodes: [Episode] = [
        Episode(episodeNumber: 1, title: "Let You Down", duration: "32m", description: "David’s world is shattered."),
        Episode(episodeNumber: 2, title: "Like a Boy", duration: "30m", description: "He implants illegal tech."),
        Episode(episodeNumber: 3, title: "Smooth Criminal", duration: "31m", description: "The underworld calls."),
        Episode(episodeNumber: 4, title: "Edgerunner", duration: "33m", description: "David joins a cyber crew."),
        Episode(episodeNumber: 5, title: "Phantom Link", duration: "32m", description: "Memory glitches strike."),
        Episode(episodeNumber: 6, title: "Neon Drift", duration: "34m", description: "The crew pulls off a heist."),
        Episode(episodeNumber: 7, title: "Breach", duration: "35m", description: "An ambush goes wrong."),
        Episode(episodeNumber: 8, title: "My Moon My Man", duration: "36m", description: "Lucy takes the lead.")
    ]

    static let nextWatch: [HomeImageItem] = [
        HomeImageItem(
            imageName: "squid_game",
            posterImageName: "squid_game_poster",
            title: "Squid Game",
            description: "Hundreds of cash-strapped contestants accept an invitation to compete in children's games for a tempting prize, but the stakes are deadly.",
            cast: ["Lee Jung-jae", "Park Hae-soo", "Wi Ha-jun"],
            creator: "Hwang Dong-hyuk",
            genres: ["Thriller", "Drama", "Survival"],
            episodes: squidGameEpisodes
        ),
        HomeImageItem(
            imageName: "the_rookie",
            posterImageName: "the_rookie_poster",
            title: "The Rookie",
            description: "Starting over isn't easy, especially for small-town guy John Nolan who, after a life-altering incident, is pursuing his dream of joining the LAPD.",
            cast: ["Nathan Fillion", "Alyssa Diaz", "Richard T. Jones"],
            creator: "Alexi Hawley",
            genres: ["Crime", "Drama", "Action"],
            episodes: theRookieEpisodes
        ),
        HomeImageItem(
            imageName: "tsukimichi",
            posterImageName: "tsukimichi_poster",
            title: "Tsukimichi: Moonlit Fantasy",
            description: "A boy is transported to a fantasy world as a hero, only to be rejected by the goddess and banished to the edge of the world.",
            cast: ["Natsuki Hanae", "Ayane Sakura", "Akari Kitō"],
            creator: "Kei Azumi",
            genres: ["Anime", "Fantasy", "Adventure"],
            episodes: tsukimichiEpisodes
        ),
        HomeImageItem(
            imageName: "raid_2",
            posterImageName: "raid_2_poster",
            title: "The Raid 2",
            description: "After surviving the events of the first raid, a cop goes undercover in a brutal crime syndicate to protect his family and uncover corruption.",
            cast: ["Iko Uwais", "Arifin Putra", "Julie Estelle"],
            creator: "Gareth Evans",
            genres: ["Action", "Thriller", "Crime"],
            episodes: raid2Episodes
        ),
        HomeImageItem(
            imageName: "old_guard_2",
            posterImageName: "old_guard_2_poster",
            title: "The Old Guard 2",
            description: "A team of immortal mercenaries reunite to face new enemies who seek to exploit their powers.",
            cast: ["Charlize Theron", "KiKi Layne", "Matthias Schoenaerts"],
            creator: "Greg Rucka",
            genres: ["Superhero", "Action", "Fantasy"],
            episodes: oldGuard2Episodes
        ),
        HomeImageItem(
            imageName: "kapil_show",
            posterImageName: "kapil_show_poster",
            title: "The Kapil Sharma Show",
            description: "A lighthearted comedy talk show featuring celebrity interviews and hilarious sketches.",
            cast: ["Kapil Sharma", "Kiku Sharda", "Krushna Abhishek"],
            creator: "Kapil Sharma",
            genres: ["Comedy", "Talk Show", "Entertainment"],
            episodes: kapilShowEpisodes
        )
    ]


    static let newOnNetflix: [HomeImageItem] = [
        HomeImageItem(
            imageName: "raid_2",
            posterImageName: "raid_2_poster",
            title: "The Raid 2",
            description: "After surviving the events of the first raid, a cop goes undercover in a brutal crime syndicate to protect his family and uncover corruption.",
            cast: ["Iko Uwais", "Arifin Putra", "Julie Estelle"],
            creator: "Gareth Evans",
            genres: ["Action", "Thriller", "Crime"],
            episodes: raid2Episodes
        ),
        HomeImageItem(
            imageName: "old_guard_2",
            posterImageName: "old_guard_2_poster",
            title: "The Old Guard 2",
            description: "A team of immortal mercenaries reunite to face new enemies who seek to exploit their powers.",
            cast: ["Charlize Theron", "KiKi Layne", "Matthias Schoenaerts"],
            creator: "Greg Rucka",
            genres: ["Superhero", "Action", "Fantasy"],
            episodes: oldGuard2Episodes
        ),
        HomeImageItem(
            imageName: "kapil_show",
            posterImageName: "kapil_show_poster",
            title: "The Kapil Sharma Show",
            description: "A lighthearted comedy talk show featuring celebrity interviews and hilarious sketches.",
            cast: ["Kapil Sharma", "Kiku Sharda", "Krushna Abhishek"],
            creator: "Kapil Sharma",
            genres: ["Comedy", "Talk Show", "Entertainment"],
            episodes: kapilShowEpisodes
        ),
        HomeImageItem(
            imageName: "squid_game",
            posterImageName: "squid_game_poster",
            title: "Squid Game",
            description: "Hundreds of cash-strapped contestants accept an invitation to compete in children's games for a tempting prize, but the stakes are deadly.",
            cast: ["Lee Jung-jae", "Park Hae-soo", "Wi Ha-jun"],
            creator: "Hwang Dong-hyuk",
            genres: ["Thriller", "Drama", "Survival"],
            episodes: squidGameEpisodes
        ),
        HomeImageItem(
            imageName: "the_rookie",
            posterImageName: "the_rookie_poster",
            title: "The Rookie",
            description: "Starting over isn't easy, especially for small-town guy John Nolan who, after a life-altering incident, is pursuing his dream of joining the LAPD.",
            cast: ["Nathan Fillion", "Alyssa Diaz", "Richard T. Jones"],
            creator: "Alexi Hawley",
            genres: ["Crime", "Drama", "Action"],
            episodes: theRookieEpisodes
        ),
        HomeImageItem(
            imageName: "tsukimichi",
            posterImageName: "tsukimichi_poster",
            title: "Tsukimichi: Moonlit Fantasy",
            description: "A boy is transported to a fantasy world as a hero, only to be rejected by the goddess and banished to the edge of the world.",
            cast: ["Natsuki Hanae", "Ayane Sakura", "Akari Kitō"],
            creator: "Kei Azumi",
            genres: ["Anime", "Fantasy", "Adventure"],
            episodes: tsukimichiEpisodes
        )
    ]

    static let top10India: [HomeImageItem] = [
        HomeImageItem(
            imageName: "rana_naidu",
            posterImageName: "rana_naidu_poster",
            title: "Rana Naidu",
            description: "A celebrity fixer who solves problems for the rich and famous finds his life turned upside down when his estranged father is released from prison.",
            cast: ["Rana Daggubati", "Venkatesh Daggubati", "Surveen Chawla"],
            creator: "Karan Anshuman",
            genres: ["Crime", "Drama", "Thriller"],
            episodes: ranaNaiduEpisodes
        ),
        HomeImageItem(
            imageName: "black_clover",
            posterImageName: "black_clover_poster",
            title: "Black Clover",
            description: "Asta, a boy born without magic in a world where magic is everything, aims to become the Wizard King.",
            cast: ["Gakuto Kajiwara", "Nobunaga Shimazaki", "Kana Yūki"],
            creator: "Yūki Tabata",
            genres: ["Anime", "Action", "Fantasy"],
            episodes: blackCloverEpisodes
        ),
        HomeImageItem(
            imageName: "squid_game",
            posterImageName: "squid_game_poster",
            title: "Squid Game",
            description: "Hundreds of cash-strapped contestants accept an invitation to compete in children's games for a tempting prize, but the stakes are deadly.",
            cast: ["Lee Jung-jae", "Park Hae-soo", "Wi Ha-jun"],
            creator: "Hwang Dong-hyuk",
            genres: ["Thriller", "Drama", "Survival"],
            episodes: squidGameEpisodes
        ),
        HomeImageItem(
            imageName: "the_rookie",
            posterImageName: "the_rookie_poster",
            title: "The Rookie",
            description: "Starting over isn't easy, especially for small-town guy John Nolan who, after a life-altering incident, is pursuing his dream of joining the LAPD.",
            cast: ["Nathan Fillion", "Alyssa Diaz", "Richard T. Jones"],
            creator: "Alexi Hawley",
            genres: ["Crime", "Drama", "Action"],
            episodes: theRookieEpisodes
        ),
        HomeImageItem(
            imageName: "tsukimichi",
            posterImageName: "tsukimichi_poster",
            title: "Tsukimichi: Moonlit Fantasy",
            description: "A boy is transported to a fantasy world as a hero, only to be rejected by the goddess and banished to the edge of the world.",
            cast: ["Natsuki Hanae", "Ayane Sakura", "Akari Kitō"],
            creator: "Kei Azumi",
            genres: ["Anime", "Fantasy", "Adventure"],
            episodes: tsukimichiEpisodes
        ),
        HomeImageItem(
            imageName: "raid_2",
            posterImageName: "raid_2_poster",
            title: "The Raid 2",
            description: "After surviving the events of the first raid, a cop goes undercover in a brutal crime syndicate to protect his family and uncover corruption.",
            cast: ["Iko Uwais", "Arifin Putra", "Julie Estelle"],
            creator: "Gareth Evans",
            genres: ["Action", "Thriller", "Crime"],
            episodes: raid2Episodes
        ),
        HomeImageItem(
            imageName: "old_guard_2",
            posterImageName: "old_guard_2_poster",
            title: "The Old Guard 2",
            description: "A team of immortal mercenaries reunite to face new enemies who seek to exploit their powers.",
            cast: ["Charlize Theron", "KiKi Layne", "Matthias Schoenaerts"],
            creator: "Greg Rucka",
            genres: ["Superhero", "Action", "Fantasy"],
            episodes: oldGuard2Episodes
        ),
        HomeImageItem(
            imageName: "kapil_show",
            posterImageName: "kapil_show_poster",
            title: "The Kapil Sharma Show",
            description: "A lighthearted comedy talk show featuring celebrity interviews and hilarious sketches.",
            cast: ["Kapil Sharma", "Kiku Sharda", "Krushna Abhishek"],
            creator: "Kapil Sharma",
            genres: ["Comedy", "Talk Show", "Entertainment"],
            episodes: kapilShowEpisodes
        )
    ]


    static let recommendedForYou: [HomeImageItem] = [
        HomeImageItem(
            imageName: "dark_thumb",
            posterImageName: "dark_poster",
            title: "Dark",
            description: "A German town's past and future are uncovered when two kids go missing, revealing a time-travel mystery across generations.",
            cast: ["Louis Hofmann", "Lisa Vicari", "Andreas Pietschmann"],
            creator: "Baran bo Odar & Jantje Friese",
            genres: ["Sci-Fi", "Mystery", "Thriller"],
            episodes: darkEpisodes
        ),
        HomeImageItem(
            imageName: "alice_in_borderland",
            posterImageName: "alice_borderland_poster",
            title: "Alice in Borderland",
            description: "A gamer and his friends are transported to a deserted Tokyo where they must compete in deadly games to survive.",
            cast: ["Kento Yamazaki", "Tao Tsuchiya", "Nijiro Murakami"],
            creator: "Shinsuke Sato",
            genres: ["Thriller", "Sci-Fi", "Survival"],
            episodes: aliceInBorderlandEpisodes
        ),
        HomeImageItem(
            imageName: "arcane_thumb",
            posterImageName: "arcane_poster",
            title: "Arcane",
            description: "In a divided city, two sisters are caught in a power struggle between magic and science, risking everything to survive.",
            cast: ["Hailee Steinfeld", "Ella Purnell", "Kevin Alejandro"],
            creator: "Christian Linke & Alex Yee",
            genres: ["Animation", "Fantasy", "Action"],
            episodes: arcaneEpisodes
        )
    ]


    static let trendingNow: [HomeImageItem] = [
        HomeImageItem(
            imageName: "mindhunter_thumb",
            posterImageName: "mindhunter_poster",
            title: "Mindhunter",
            description: "Two FBI agents develop criminal profiling by interviewing serial killers in prison to solve ongoing cases.",
            cast: ["Jonathan Groff", "Holt McCallany", "Anna Torv"],
            creator: "Joe Penhall",
            genres: ["Crime", "Drama", "Thriller"],
            episodes: mindhunterEpisodes
        ),
        HomeImageItem(
            imageName: "peaky_blinders_thumb",
            posterImageName: "peaky_blinders_poster",
            title: "Peaky Blinders",
            description: "A ruthless gang led by Tommy Shelby rises to power in post-WWI Birmingham through violence, strategy, and politics.",
            cast: ["Cillian Murphy", "Helen McCrory", "Paul Anderson"],
            creator: "Steven Knight",
            genres: ["Crime", "Drama", "Historical"],
            episodes: peakyBlindersEpisodes
        )
    ]

    static let editorPicks: [HomeImageItem] = [
        HomeImageItem(
            imageName: "stranger_things_thumb",
            posterImageName: "stranger_things_poster",
            title: "Stranger Things",
            description: "In a small town, a boy’s disappearance leads to secret experiments, supernatural forces, and a strange little girl.",
            cast: ["Millie Bobby Brown", "Finn Wolfhard", "David Harbour"],
            creator: "The Duffer Brothers",
            genres: ["Sci-Fi", "Horror", "Mystery"],
            episodes: darkEpisodes
        ),
        HomeImageItem(
            imageName: "cyberpunk_thumb",
            posterImageName: "cyberpunk_poster",
            title: "Cyberpunk: Edgerunners",
            description: "In a dystopian city, a street kid becomes an edgerunner to survive the high-tech underworld.",
            cast: ["Kenn", "Aoi Yūki", "Hiroki Touchi"],
            creator: "Rafał Jaki",
            genres: ["Anime", "Sci-Fi", "Action"],
            episodes: cyberpunkEpisodes
        )
    ]
}

