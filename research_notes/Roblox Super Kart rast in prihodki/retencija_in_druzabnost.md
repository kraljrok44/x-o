# Retention, session length and social play on Roblox: what fits a multiplayer pixel formula racing game (2025–2026)

Context for the report writer: the game already has a lobby, online races of 6 with bot fill, 3 tracks, item boxes (turbo, rocket, oil, star, shield), part upgrades by random draw plus merge (grades 1–10, odds shown), and cosmetic skins, helmets and trails. Notes are in English; the final report is in Slovenian. Research date: late December 2026. Data older than 2025 is flagged.

## 1. Benchmarks for D1, D7, D30 retention, session length and playtime on Roblox

### Takeaway
The most reliable large dataset (GameAnalytics, 500+ Roblox titles with 1M+ MAU, Aug 2025 to Jul 2026) puts the median at about 10% D1, 1.6% D7 and 0.5% D30, with an average session of about 10 minutes per game. A "good" target is roughly p75–p90: about 13–16% D1, 12–15 minute sessions and 2–3 sessions per player per day. Roblox's own dashboard benchmarks use a different base and show much higher example D1 values (12–45%), so a game should compare itself to its own Creator Dashboard benchmark set and not to blog figures. Roblox's discovery algorithm rewards play days (D1, D2–7, D8–28), playtime up to 60 min per day, early bounce rate and intentional co-play with friends.

### Cited Findings
**GameAnalytics 2026 Roblox Benchmark Report (most rigorous source found; period Aug 1, 2025 to Jul 31, 2026; 500+ titles with ≥1M MAU, 4.76B sessions)** — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)
- D1 retention per game: p25 8.4%, **median 10.3%**, p99 22.2%. The report calls 12.9–15.9% D1 a "realistic climb" (this appears to be p75–p90).
- D7: p25 1.0%, **median 1.6%**, p99 9.1%.
- D30: p25 0.3%, **median 0.5%**, p99 4.7%.
- Average session length per game (minutes): p25 7.3 / **p50 9.8** / p75 12.0 / p90 14.7 / p95 16.6 / p99 21.1.
- Average daily sessions per player per game: p25 1.34 / **p50 1.56** / p75 2.07 / p90 3.22 / p99 8.30.
- Player level, across all Roblox games a player plays: median 3 sessions per day, median session 7.3 min, **median total daily playtime 22.4 min** (p75 58.7, p90 123.9).
- Monetization: 3.80% of tracked players paid anything during the period. Median spend per paying player was $0.81 (p90 $8.88, p99 $86.36). ARPPU per game had a median of $0.70 and a p90 of $2.33.
- No genre-level data (no racing or driving split).
- The report's own recommendations: show progress within the first 2 minutes (FTUE is "the most fixable point in the funnel"); live-ops, seasonal events and deep progression support D30; offline progression, timers and idle rewards correlate with high session counts; clear near-term goals and "one more" hooks lengthen sessions; co-op, social and competitive loops hold players.
- The 2025 edition reported D7 of about 1–3% at the middle, rising to almost 5% at the top — [GameAnalytics 2025](https://www.gameanalytics.com/reports/2025-roblox-report)

**Roblox's own benchmarks (Creator Dashboard / Analytics API)**
- The Benchmarks API offers three comparison sets: genre, "similar experiences" (experiences with similar players) and top experiences. Percentiles are 10, 50 and 90. The documentation's example value for `ForwardD1Retention` (genre, 2026-01-01) is 0.30 at p50 and 0.45 at p90. This is an illustrative example from the docs, not a published live benchmark. The API is marked Experimental — [Roblox Benchmarks API docs](https://create.roblox.com/docs/cloud/guides/analytics/benchmarks.md)
- An older announcement (2023, older data) gave an example similar-experience D1 range of 12.4% (p50) to 24.1% (p90). The scorecards require 100+ DAU. Benchmarks update daily and are not a direct discovery signal — [DevForum: Similar experience benchmarks](https://devforum.roblox.com/t/analytics-similar-experience-benchmarks-broader-access/2210285)
- Since October 2025 the dashboard can show D1/D7/D30 retention by acquisition source and lets creators pick their benchmark set — [DevForum: retention by acquisition source](https://devforum.roblox.com/t/analytics-view-retention-by-acquisition-source-and-select-your-benchmark-set/4010157)
- **Conflict:** GameAnalytics' median D1 (10.3%) is far below Roblox's example genre D1 (30% p50). The likely cause is a different base: Roblox benchmarks count only experiences with 100+ DAU and use their own retention definition, while GameAnalytics measures per game across its SDK sample. Neither source explains the gap. Blog sources (Endsights: D1 45–60% and D7 25–35% for the top 100; BLOXG genre tables) give no dataset and should not be used — [Endsights](https://endsights.com/roblox-games-fail), [BLOXG](https://bloxg.com/statistics/roblox-retention-benchmarks)

**Which metrics Roblox's discovery algorithm uses (Recommended For You, "RFY")** — [Roblox Discovery docs](https://create.roblox.com/docs/discovery)
- "Most important" signals: play-through rate from RFY impressions; **first-play bounce rate** (measured under 60 s and at 61–180 s, a negative signal); **play days per user** (Day 1, Days 2–7, Days 8–28); and playtime per user, capped at **60 minutes per user per game per day**.
- "Important" signals: **intentional co-play days per user**, qualified play sessions, spend days per user, and Robux spent per user.
- Signals are per-user averages computed only on users who joined from the RFY sort. Retention from players who came through friends, ads, search or social media is not counted at the ranking stage.
- A custom thumbnail is required for homepage recommendations. Weekly demand usually peaks on Saturday. Notifications, events and friend activity "can accelerate your consideration for organic discovery."
- March 31, 2025 algorithm update: the intentional co-play signal was added, defined as "frequency of users intentionally playing with friends over the last 7 days" through join, invites or private servers, **"rather than through a matchmaking."** Roblox's testing found that "users with higher frequency of play, spend, and interaction with friends have a higher likelihood of long-term retention" (no figures given). From December 11, 2025, sessions in reserved servers also count as intentional co-play — [DevForum: RFY algorithm](https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441)

### Inferences
- Realistic targets for a new racing game: D1 ≥ 12–15%, D7 ≥ 3–5% and D30 ≥ 1–2% against the GameAnalytics distribution. Against its own Creator Dashboard set, the game should aim to pass the p50 of "similar experiences".
- A race of about 2–3 minutes plus lobby time means a median session (9.8 min) is about 3 races. To reach p75–p90 (12–15 min), a player needs 4–6 races per session: chains of "one more race" are key (quick re-queue, rewards after each race, quests that need 3–5 races).
- Because RFY caps playtime at 60 min per day but rewards play days (D2–7, D8–28), systems that bring the player back on more days (daily streak, weekly leaderboard, timers) are worth more than making single sessions very long.
- The bounce signal at under 60 s and 61–180 s means the first race must start within about 30–60 s of joining. A lobby with no clear call to action before the first race directly hurts discovery.
- Random matchmaking does not count as co-play. Party, friend-join and private-server systems are needed to earn the co-play signal.

### Gaps
- No public Roblox benchmark split by genre (racing or driving) was found. GameAnalytics does not split by genre.
- Roblox does not publish live benchmark percentiles. The values in its docs are examples only.
- No public retention or session-length data was found for any specific Roblox racing game (Driving Empire, Midnight Racing: Tokyo, Formula Apex). Only third-party trackers such as RoMonitor and Rivalducks show player counts — [Rivalducks: Formula Apex Racing](https://rivalducks.com/apps/radar/games/2153167977-formula-apex-racing) — and these were not fetched.

## 2. Which systems most reliably improve retention, session length and social spread

### Takeaway
Roblox's own guidance and algorithm point most strongly to three things: a strong core loop with a fast first session (bounce rate), more return days, and play with friends (intentional co-play). Events and notifications help reach and re-engage players and have Roblox data behind them (for example +139% to +278% event RSVPs from larger tiles). Daily rewards, battle passes and similar "amplifiers" have no reliable Roblox data. Developer evidence is mixed: they work when they tie into gameplay (for example an exclusive vehicle) and do nothing when the core loop is weak.

### Cited Findings
**FTUE and the first session**
- GameAnalytics: show progress within the first 2 minutes. Early drop-off is "the most fixable point in the funnel" — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)
- The RFY algorithm penalizes bounces under 60 s and at 61–180 s — [Roblox Discovery docs](https://create.roblox.com/docs/discovery)
- Roblox advises creators to check the onboarding funnel when playtime or play days are below benchmark — [DevForum: RFY algorithm](https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441)
- A DevForum reply (2025) on improving D1 argued that daily rewards are only "amplifiers" and that "most of the D1 retention is solely based on your core loop" — [DevForum: improve D1 retention](https://devforum.roblox.com/t/suggestions-on-how-to-improve-d1-retention/4369566)

**Daily login rewards and streaks (mixed evidence)**
- DevForum thread, March 2025: a developer (Bad Cat) ran an A/B test of daily rewards and saw **no rise in playtime per player**. Possible harms they listed: an extra dialog before play, free rewards replacing paid purchases, and an impression of lower quality. Other developers said rewards work when tied to gameplay (for example a login streak that unlocks an exclusive vehicle) and combined with playtime rewards. Suggestions: start with a 5–7 day streak rather than 30 days; allow a missed day ("a month is a long time to obsessively log in"); a "streak of streaks" (prestige) with a bonus for each completed 5–7 day streak; rewards should catch attention but not become the main source of income — [DevForum: Do daily rewards keep retention?](https://devforum.roblox.com/t/do-daily-rewards-actually-keep-players-retention/3556728)
- A 30–50% D7 lift from an escalating 7-day streak is claimed by rolearn.dev. The methodology is unverified, so do not use it as fact — [rolearn.dev](https://rolearn.dev/insights/player-retention-7day-cliff/)
- Offline progression, timers and idle rewards correlate with more daily sessions — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)

**Events, live-ops and time-limited content (has Roblox data)**
- Experience Events (Dec 2024 announcement, global rollout Feb 14, 2025): larger event tiles raised RSVPs and joins by **+139% on web and +278% in the app**. The winter event reached 1.5M+ RSVPs. Twin Atlas: "Our Roblox events get 5–10x the signups after being featured on the experience page." Users who RSVP get an in-app notification and a mobile push when the event starts. Followers get automatic notifications about events and updates. Notifications are auto-localized. `GetJoinData` exposes the event ID for in-game actions — [DevForum: Events & Updates](https://devforum.roblox.com/t/capture-the-holiday-rush-new-ways-to-engage-users-with-events-updates/3299455)
- Up to 5 thumbnails per event. Events can speed up discovery — [Roblox Discovery docs](https://create.roblox.com/docs/discovery)
- GameAnalytics: live-ops and seasonal events support D30 — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)

**Experience notifications (re-engagement)**
- Only for opted-in users **aged 13 and over**, at most **1 notification per day per user per experience** (loosened in 2024 from 1 per 3 days). `PromptOptIn()` shows a standard modal that does not appear for under-13 users, for users who have already opted in, or if the prompt was shown in the last 30 days. Check eligibility first with `CanPromptOptInAsync()`. Open Cloud can check opt-in status server-side — [Experience notifications docs](https://create.roblox.com/docs/production/promotion/experience-notifications), [DevForum: rate limits](https://devforum.roblox.com/t/updates-to-notification-rate-limits/3007106)
- Roblox suggests notifications for milestones, high scores and friend activity, and to "resurrect lapsed users" — [Roblox Discovery docs](https://create.roblox.com/docs/discovery)
- Notifications can mention users ("User Mentions", 2024) — [DevForum: User mentions](https://devforum.roblox.com/t/user-mentions-in-experience-notifications/2980675)
- No public data was found on the effect of experience notifications on retention.

**Friends, parties, private servers (social spread)**
- Intentional co-play is an "important" RFY signal. Roblox recommends designing play that "naturally motivates users to spend time together", plus invite prompts and private servers. Reserved-server sessions count from December 2025 — [DevForum: RFY algorithm](https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441)
- RDC 2025 (September 2025): **Moments** (short gameplay clips shared to friends, who can join directly) launched in beta, and Moments APIs (late 2025) let creators build their own capture and share systems. **Robux subscriptions** were announced for early 2026, and "managed pricing" (price tests plus regional pricing) for mid 2026 — [DevForum: Creator Roadmap 2025 RDC](https://devforum.roblox.com/t/creator-roadmap-2025-rdc-update/3961527)
- RDC 2025: Creator Rewards were expanded to reward experiences that "sustain user time and return visits" — [Roblox IR, RDC 2025](https://ir.roblox.com/news/news-details/2025/Roblox-Unveils-AI-Monetization-and-Performance-Innovations-for-Creators/default.aspx) (press release summarized via search, not fetched in full)
- A developer can invite up to 10 friends as early testers, each with an in-app notification — [DevForum: invite early testers](https://devforum.roblox.com/t/a-simpler-path-to-publish-plus-invite-early-testers/4930524)

**Season or battle pass, monetization and retention**
- No Roblox-specific study of battle pass retention was found. One anonymous tycoon case study (moving to a pricing ladder, developer products and seasonal limited offers) reports revenue roughly tripling in under 8 weeks with retention flat (D1 20%→21%, D7 19%→19%). It is a blog with no named game, so treat it with caution — [rolearn.dev case study](https://rolearn.dev/case-studies/tycoon-monetization-overhaul/)
- Anecdote: a Roblox building game removed its season pass after backlash because it paywalled previously free items — [Discord topic](https://discord.com/topics/1383994157353275434/1566120884576460931)
- A Google Play article (general mobile, not Roblox): repeat battle-pass purchases follow a similar curve across top games, and each season must stay attractive — [Google Play Dev on Medium](https://medium.com/googleplaydev/how-battle-passes-can-boost-engagement-and-monetization-in-your-game-d296dee6ddf8)

**Achievements, levels, collections, trading, UGC, spectating**
- No Roblox-specific data or official guidance was found within this research budget on the retention effect of badges, XP or levels, trading, a track editor or spectating. GameAnalytics only mentions "deep progression systems" and "competitive/grind loops" in general — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)

### Inferences (applied to the racing game)
Suggested priority order, from the strongest to the weakest evidence:
1. **FTUE:** for a first-time player, skip the lobby and start the first race against bots within about 30 s, with item tutorial cues, then give a free part draw and a cosmetic right after the first race. Measure the funnel (join, first race start, first race finish, second race) with Roblox funnel analytics.
2. **Chained session:** "Race again" with one click, a reward after every race (XP, coins, a chance at a part), and a level/XP bar with a clear next goal. Daily quests of about 3 races each ("finish in the top 3 on track X", "hit 3 opponents with a rocket", "use 2 oil slicks"). Such quests also make hits clearly visible, which matches the user's request for clearer hit and kill feedback.
3. **Return days:** a 7-day login streak with one grace day, where day 7 is a gameplay reward (for example an exclusive trail or a draw ticket for a higher part grade), plus a "streak prestige". Add timed gifts (playtime rewards) and a daily "free draw" timer, which match GameAnalytics' link between timers and session counts.
4. **Weekly live-ops:** a weekly "featured track" or rule-set (only rockets, mirrored track, night), published through Experience Events (RSVP, push), timed around Saturday peaks. Limited-time cosmetics with a clear end date.
5. **Social:** party/friends join into the same race, private servers (counted as co-play since Dec 2025), rewards for inviting friends (`SocialService` invite prompts), and a friends leaderboard. A podium or photo-finish moment fits the Moments API.
6. **Notifications (13+ only):** "Your track record was beaten by @friend", "Daily streak ready", "New weekly event". Under-13 players must be reached through in-game timers and streaks instead.
7. **Season pass:** add only once the core loop holds D1 and D7. Never paywall previously free content. Cosmetics on the paid track, gameplay currency on the free track.
8. **Robux subscription (2026):** a "VIP racer" option (daily draw ticket, 2x XP), weighing how upgrades might be seen as pay-to-win (see section 3).

### Gaps
- No Roblox-published quantitative effect sizes for daily rewards, battle passes, achievements, trading or UGC. Only anecdotes and blogs.
- No data on notification opt-in rates or click-through rates.
- RDC 2025 talk recordings (for example sessions on retention) were not fetched. Only the roadmap and press release were used.

## 3. What works for Roblox racing and driving games specifically, and the pitfalls

### Takeaway
The successful Roblox car games win mainly on a social sandbox, collecting and events (Driving Empire, Car Dealership Tycoon) or on competitive depth with skill rating, time trials and community leagues (Formula Apex Racing, Formula ROBLOX, Roblox Formula 1 World Series). Race Clicker shows that a simple, instantly understood progression (upgrade then faster race, rebirth with permanent multipliers) works for younger players. Risks: gacha frustration (Midnight Racing: Tokyo), pay-to-win perception, and empty or stiff races at low CCU.

### Cited Findings
- **Driving Empire** is described as an open-world driving sandbox first and a racing game second, combining racing with collecting and car meets. It regularly reaches tens of thousands of concurrent players (blog sources) — [TheSpike](https://www.thespike.gg/roblox/best-roblox-games/games-like-driving-empire), [Earnaldo: MRT vs Driving Empire](https://earnaldo.com/blog/midnight-racing-tokyo-vs-driving-empire)
- Driving Empire uses licensed and themed events, for example the NASCAR update (Aug 23, 2024, older) with a new event and a 2023 NASCAR Camaro — [Sportskeeda](https://sportskeeda.com/roblox-news/driving-empire-nascar-update-2023-nascar-camaro-new-event)
- **Midnight Racing: Tokyo:** a sim-cade street racer (180+ cars, tuning, 7 maps). Reviewers describe the **gacha as the main source of frustration**, and the developer labels the game an alpha — [Earnaldo](https://earnaldo.com/blog/midnight-racing-tokyo-vs-driving-empire), [Dungeonpath](https://dungeonpath.com/posts/pillar/roblox-racing-games-compared/)
- **Car Dealership Tycoon:** a milestone event (2B visits, Aug 31, 2024, older) with a Limited Shop, returning cars and a "Weekly Challenge Limited" car (Lamborghini SC20). A drift event collected drift points. Players can drive with friends and race on race tracks — [Sportskeeda](https://sportskeeda.com/roblox-news/car-dealership-tycoon-2b-event-new-update-limited-shop-more), [Itemlevel](https://itemlevel.net/car-dealership-tycoon-how-to-complete-new-drift-event-fast-guide/)
- **Race Clicker:** each upgrade speeds up the next race, so progress feels immediate. Rebirth resets progress for permanent multipliers, and each rebirth costs more. Reviewers praise that there is "zero confusion about what you should be doing" — [Earnaldo: Race Clicker](https://earnaldo.com/blog/anime-racing-clicker-vs-race-clicker), [DevForum: clicker games](https://devforum.roblox.com/t/how-do-clicker-simulator-games-work/286665)
- **Formula Apex Racing:** practice, Race Mode against other players worldwide with **Skill Rating** (points based on performance, not only placement), Time Trial for the fastest lap, and qualifying for the starting grid (guide about a year old) — [Deltia's Gaming](https://deltiasgaming.com/roblox-how-to-play-formula-apex-racing/). Community leagues (PACL, PFL, IWC, AEC) run inside the game, organized by the community — [RoRacing leagues](https://roracing.com/leagues)
- **Formula ROBLOX:** Time Trial with leaderboards and an Unranked mode that does not affect Skill Rating. Time-trial leaderboards are periodically reset — [Formula ROBLOX (Roblox page)](https://www.roblox.com/games/4656030186/Formula-ROBLOX), [Formula Roblox Wiki: Time trial](https://formula-roblox.fandom.com/wiki/Time_trial)
- **Roblox Formula 1 World Series:** a ranked ladder and a **weekly time-trial leaderboard** — [Roblox page](https://www.roblox.com/games/102392568205560/Roblox-Formula-1-World-Series)
- Pay-to-win and monetization: only 3.8% of players pay. Median spend per paying player is $0.81, so most revenue comes from a small share of players — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)
- Season-pass backlash when previously free items were paywalled (anecdote) — [Discord topic](https://discord.com/topics/1383994157353275434/1566120884576460931)

### Inferences
- The game sits between "arcade kart" and "formula". The best fit for a mixed young audience is likely a **dual structure**: (a) casual item races with progression (Race Clicker-style "upgrade, then you are faster" feeling and quests); (b) a separate **"Fair/Ranked"** or time-trial mode where part grades are **normalized** (everyone has equal stats; only skill and cosmetics count), as in Formula Apex and Formula ROBLOX. This defuses the pay-to-win perception of the random part draw (grades 1–10).
- Random draw plus merge is a gacha mechanic. Midnight Racing: Tokyo shows that gacha frustration is a main criticism. Shown odds are good. Also consider pity/guarantee mechanics and a way to earn draws through play.
- Weekly track rotation with a **weekly time-trial leaderboard** (reset every week, rewards for the top 1%, 10% and 50%) is a proven pattern in Roblox formula games and costs little to build.
- Driving Empire and Car Dealership Tycoon show that a **social lobby** (showing off cars, a photo spot, minigames) and limited-time cars or cosmetics keep players even when they are not racing. The current lobby can be turned into a "car meet" area.
- A milestone event (for example "1M visits") with limited cosmetics is a cheap, repeatable live-ops pattern.

### Gaps
- No D1/D7 data, revenue data or developer interviews for Driving Empire, Midnight Racing: Tokyo, Car Dealership Tycoon, Race Clicker or Formula Apex were found.
- Current (2025–2026) Driving Empire event and season-pass structure could not be confirmed from sources. Results were only from 2024.
- No relevant data was found on Roblox kart-specific games (Mario Kart-style item racers).

## 4. Mobile, console and controller, low-end devices, mobile session length and the under-13 audience

### Takeaway
GameAnalytics data (Aug 2025 to Jul 2026) shows that 57% of players use mobile at least some of the time, but "mobile only" is just 11.6%. The largest groups are mobile + PC (44%) and PC only (40.8%). Console is about 3.7%. Under-13s make up about 35% of age-checked DAU (Roblox, Feb 2026), and their share is falling as 13+ grows faster. Under-13s cannot receive experience notifications, which changes how the game should bring them back.

### Cited Findings
- Device combinations (GameAnalytics, 17,000+ games, Aug 2025 to Jul 2026): Mobile + PC 44.00%, PC only 40.76%, Mobile only 11.55%, Mobile + PC + Console 1.62%, PC + Console 1.61%, Console only 0.43%. Total console exposure is 3.69%. In 2025, Mobile + PC was 48.39% and PC only 37.56% — [GameAnalytics 2026](https://www.gameanalytics.com/reports/2026-roblox-report)
- **Conflict:** aggregator sites claim "80% of users access Roblox from mobile, 17% desktop, 3% console" with no date or source. This conflicts with the GameAnalytics split. GameAnalytics is preferred (it is a measured dataset), but it covers only its SDK sample — [search summary of aggregator sites, e.g. DemandSage](https://www.demandsage.com/how-many-people-play-roblox/)
- Age: among age-checked DAU (Roblox, Feb 2026), **35% are under 13, 38% are 13–17 and 27% are 18+** — [Roblox Newsroom: Moving beyond self-reported age](https://about.roblox.com/newsroom/2026/02/moving-beyond-self-reported-age)
- Q2 2025: about 39.7M under-13 DAU out of a total of about 111M — [Statista](https://www.statista.com/statistics/1190309/daily-active-users-worldwide-roblox). The 13+ segment grew 54% in Q2 2025, under-13 22% — [Newzoo summary](https://gamedevreports.substack.com/p/newzoo-roblox-as-a-platform-in-2025?open=false)
- Roblox had 151M DAU in Q3 2025 — [GamesBeat](https://gamesbeat.com/roblox-had-151m-daily-active-users-in-q3-2025/). A headline that cites "a record 144M DAU in Q4 2025" contradicts this — [Outlook Respawn](https://respawn.outlookindia.com/gaming/gaming-news/roblox-daily-users-jump-69-to-record-144-million-in-q4-2025). Not checked; do not use without verification.
- Experience notifications reach only users aged 13+. The opt-in modal does not appear for under-13s — [Experience notifications docs](https://create.roblox.com/docs/production/promotion/experience-notifications)
- Age-based chat affects grouping: Roblox staff published a guide on custom matchmaking for age-based chat (2025/2026) — [DevForum: Custom matchmaking for age-based chat](https://devforum.roblox.com/t/optimizing-your-experience-for-age-based-chat-a-guide-to-custom-matchmaking/4164379) (title only, not fetched)

### Inferences
- Controls must work on touch (large buttons for gas, brake, item; optional auto-gas), keyboard and gamepad. Because 44% of players switch between mobile and PC, progress must be fully server-side (it already is in DataStore). The user's complaint about abrupt steering (100% turn on key press) is especially important for keyboard and mobile: input smoothing and steering curves raise the "feel" for all inputs.
- Sessions on mobile are probably shorter and more often interrupted. Short races (2–3 min), quick re-queue and progress saved after every race fit the medians (9.8 min per session).
- Pixel style is an advantage for low-end phones (few polygons, small textures). Keep effects (trails, explosions) lightweight with a "low graphics" option.
- Since about 35% of players are under 13 and cannot get notifications, retention for them must come from in-game hooks (streak, timers, "come back tomorrow for a free draw"), and from friends and parties.
- Age-based chat and matchmaking: party and friends systems must respect chat age groups. Quick chat with preset messages ("GG!", "Nice!") works for all ages.

### Gaps
- No measured data on session length per device (mobile vs PC) on Roblox.
- No official Roblox figure for the platform's device split (Roblox does not publish it regularly).
- No sources were fetched on Roblox low-end performance (memory limits, StreamingEnabled) within this research budget.

## 5. How to make races fun with few players (bots, quick races, time trials, ghosts, asynchronous leaderboards)

### Takeaway
With low CCU, the most reliable approach is: bots as the first filler (DevForum consensus), a low minimum player count, cross-server queuing and asynchronous competition (time trials with ghosts and weekly leaderboards), which needs no other players online. Bots must feel "human" (mistakes, item use, varied pace), or they feel stiff.

### Cited Findings
- DevForum (round-based game): bots are "a good first option" to fill gaps in player numbers, followed by friend-invite rewards — [DevForum: preventing players leaving round-based game](https://devforum.roblox.com/t/how-do-you-prevent-players-from-leaving-a-round-based-game/4671460)
- Another developer (a round needing 6 players): a bot system can feel "very stiff" and misrepresent real play. Suggestions: lobby minigames and a prize wheel during waiting — [DevForum: minimum players to start a round](https://devforum.roblox.com/t/how-to-handle-the-problem-of-minimum-players-to-start-a-round/4614349)
- A developer of a 5–20 player game lowered the minimum to 3 so rounds still run with few players. Commenters agree that a high minimum makes a launch harder — [DevForum: minimum players](https://devforum.roblox.com/t/how-to-handle-the-problem-of-minimum-players-to-start-a-round/4614349)
- A cross-server queue with MemoryStoreService and MessagingService (tutorial) collects players across servers when one server cannot fill a round — [DevForum: cross-server matchmaking tutorial](https://devforum.roblox.com/t/how-to-make-a-cross-server-matchmaking-system-full-tutorial/2707983)
- Feature request: mark servers as "unpreferred" mid-round so new players do not land in a race already under way. Roblox matchmaking customization was in beta at the time — [DevForum: unpreferred servers](https://devforum.roblox.com/t/allow-developers-to-mark-servers-as-unpreferred-for-new-player-joins/3680997)
- For exclusively multiplayer games, gaining a first player base is a known problem — [DevForum: playerbase for multiplayer game](https://devforum.roblox.com/t/how-to-gain-a-playerbase-for-an-exclusively-multiplayer-game/2799434)
- November 2026: Roblox is removing bot accounts, so player counts may fluctuate — [DevForum: actioning bot accounts](https://devforum.roblox.com/t/actioning-against-bot-accounts-on-roblox/4820656)
- Roblox formula games use Time Trial with leaderboards and weekly time-trial leaderboards (Formula ROBLOX, Roblox Formula 1 World Series), which are inherently asynchronous — [Formula ROBLOX](https://www.roblox.com/games/4656030186/Formula-ROBLOX), [Roblox Formula 1 World Series](https://www.roblox.com/games/102392568205560/Roblox-Formula-1-World-Series)
- "Games that have even a small number of people playing can signal to the system that the game is worth considering" — so a small but retained player base already helps discovery — [Roblox Discovery docs](https://create.roblox.com/docs/discovery)

### Inferences
- Keep and improve the current bot fill (up to 6): start a race no later than 15–20 s after the first player joins and fill the rest with bots. Bots should have names, cosmetic skins, mistakes and items, and difficulty should scale with the player's level (beginners win more often, which supports D1).
- Clearly label bots (for example a small "BOT" icon) for honesty, while keeping them visually close to real players. Avoid deceiving players.
- **Ghost racing:** time trial on each track against your own best ghost, a friend's ghost or the ghost of the weekly No. 1 (save input or position samples in DataStore). This gives competition without other players online and fits the weekly leaderboard.
- **Asynchronous goals:** weekly leaderboards (global, friends, country), "beat your record" medals (bronze, silver, gold, author time) per track. These are good D7 hooks because records are short and replayable.
- **Cross-server matchmaking** with MemoryStore when CCU grows: one central queue for "Ranked/Fair" mode, while the casual mode keeps bot fill within one server.
- Lobby minigames and prize wheels during waiting (DevForum suggestion) — for example a drift ring or a short parkour course in the lobby.
- Do not drop players into a race already in progress: let them spectate the current race, then join the next one (spectating also teaches the tracks).

### Gaps
- No Roblox data on how bots affect retention (for example whether bot-filled races lower D7).
- No published Roblox case studies of ghost racing or asynchronous leaderboards with metrics.
- The status of Roblox matchmaking customization (beta) in 2026 was not confirmed.
