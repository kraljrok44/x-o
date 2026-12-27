# Discovery and player growth for a new small Roblox racing game (state as of Dec 2026)

Scope: how a new formula or kart racing game (multiplayer with bots) gets discovered on Roblox in 2025–2026. Covers the algorithm and its signals, the official tools, thumbnail and metadata practice, update and event cadence, external marketing, and realistic numbers. Notes are in English; the final report will be in Slovenian. Dates are given for every finding. Anything older than 2025 is flagged.

---

## 1. How Roblox discovery works now, and which signals matter (with the 2024–2026 changes)

### Takeaway
Home, and its "Recommended For You" (RFY) sort, is where more than 90% of Roblox traffic begins. Since 15 June 2026, RFY ranks games on per-user signals averaged over 28 days, counting only players who joined organically from RFY. The four "most important" signals are play-through rate, first-play bounce rate (a negative signal), play days per user (D1, D2–7, D8–28) and playtime per user (capped at 60 minutes a day). Co-play with friends, qualified sessions and spending come next. Qualified play-through rate (QPTR) was removed in June 2026. Size does not count in itself, because the signals are averages, so a small game whose players stay can win. Charts and Search are secondary surfaces.

### Cited Findings
**Surfaces and scale**
- Home is where "over 90% of platform traffic begins". Discovery served "more than 10.5 billion impressions per day, up from 7.5 billion just a year ago" (posted 19 Mar 2025). — [Roblox DevForum: 2025 Discovery Roadmap](https://devforum.roblox.com/t/roblox%E2%80%99s-2025-discovery-roadmap-and-ways-to-reach-and-engage-your-audience/3557533)
- Home sorts listed in the current docs: Recommended for You, Continue Playing, Friends list, Standout Games (hand-curated), Live Events (games with limited-time events or quests), Sponsored (paid, through Ads Manager) and curated sorts. The Discover page, with Charts, shows "the best-performing content on Roblox". — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)
- RFY works in two stages. **Retrieval** picks games a user might like using signals such as engagement, retention and monetization. **Ranking** then personalizes and orders them. The system "explores" by testing a game on new groups of users and "expands" distribution when those groups engage well. — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)

**Current RFY signals (docs, as of the 15 June 2026 change)**
- Most important:
  - **Play-through rate**: how often users play after seeing the game in the sort.
  - **First-play bounce rate**: a negative signal, tracked for sessions under 60 seconds and 61–180 seconds.
  - **Play days per user**: tracked for D1, D2–7 and D8–28.
  - **Playtime per user**: "capped at 60 minutes per user, per game, per day".
- Important:
  - Intentional co-play days per user (friends joining, invites, private servers).
  - Qualified play sessions per user ("filters out accidental clicks or quick bounces").
  - Spend days per user.
  - Robux spent per user.
- "Each signal is based on users who joined organically from the Recommended for You sort."
- The signals are per-user averages, "so smaller games with engaged players are not disadvantaged."
- Source: [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)
- The 15 June 2026 change:
  - The window expanded from 7 to 28 days.
  - Retention is now measured in three windows: Day 1, Day 2–7 and Day 8–28.
  - "Removing QPTR and introducing PTR and first play bounce rates."
  - Thumbnail personalization "will be tested with PTR".
  - Source: [DevForum: RFY Algorithm Improvements That Better Value Long-Term Retention (15 Jun 2026)](https://devforum.roblox.com/t/recommended-for-you-algorithm-improvements-that-better-value-long-term-retention/4684575)
- Roblox's newsroom (Chief Growth Officer John Ciancutti, 15 Jun 2026) gives the reason. Overvaluing short-term engagement let games with "exciting thumbnails" push aside games with long-term value. The updated algorithm was "significantly better" at surfacing games that keep players, and Roblox says it raised DAU and engagement, without giving numbers. Platform size cited: 132M DAU (Q1 2026). — [Roblox Newsroom: Optimizing Discovery (15 Jun 2026)](https://about.roblox.com/newsroom/2026/06/optimizing-discovery-great-games-reach-millions-players-roblox)

**Engagement from other traffic sources**
- Ads, curation, search, charts, friends, teleports, notifications and social sharing "can accelerate your consideration" for RFY. However, the Ranking stage does not count engagement from non-recommendation sources. — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)

**History of the signals (for context; superseded)**
- 31 Mar 2025: the new RFY launched with 7-day signals: qPTR, playtime per user (60-minute daily cap), play days, spend days, Robux spent, and intentional co-play days. A "Home Recommendations" analytics tab was added under Analytics > Acquisition.
- 11 Dec 2025: sessions on reserved servers began to count as intentional co-play, and creator analytics moved to session-level qPTR.
- Source: [DevForum: Boost Your Discovery with the Improved RFY Algorithm (31 Mar 2025)](https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441)
- 9 Mar 2026: a "Deep play through rate" signal was added ("sustained interest and active participation").
- 26 Mar 2026: two more inputs were added. One is "7-day qualified play sessions per user". The other is "not interested" dismissals, which are being integrated as a signal.
- Roblox says weighting is moving to "dynamic and personalized", so it will not publish weights or thresholds.
- Source: [DevForum: How we are improving Home this year (9 Mar 2026, updated through 29 Jul 2026)](https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571)
- Conflict: the 15 June 2026 docs table does not list "deep play-through rate" by name. It was probably folded into PTR or bounce rate, or renamed. Unconfirmed.

**Home sorts and tests in 2026**
- "Today's Picks" was renamed **Standout Games**: a hand-picked sort for novel games, with a nomination form.
- Roblox is exploring genre-focused sorts, "Because you played X" sorts and sorts for first-time players.
- An Avatar sort was added on 2 Apr 2026, and a larger promotional tile is being tested.
- Ads are now "blended" throughout RFY instead of sitting in one row. Roblox says the behaviour of users who arrive from ads should not affect organic ranking.
- Source: [DevForum: How we are improving Home this year](https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571)

**Video previews (2026)**
- Standout Games will "primarily feature video previews" (2 Apr 2026). In tests there, video gave "+47% quality plays and +1.09% playtime".
- 29 Jul 2026: gameplay videos autoplay in RFY, on hover on desktop or when scrolling stops on mobile. Games with video saw "up to +39% increase in playtime from RFY" (tests run May–Jul 2026).
- Videos must show real, current gameplay. Trailers, voice-overs, music with lyrics and promotional text are not allowed. Upload them in Creator Hub > Place settings > Videos.
- Source: [DevForum: How we are improving Home this year](https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571)

**Custom thumbnail now required (19 Oct 2026)**
- "Only games with a custom thumbnail will receive impressions from homepage recommendations." — [DevForum: Homepage recommendation eligibility now requires a custom thumbnail (19 Oct 2026)](https://devforum.roblox.com/t/homepage-recommendation-eligibility-now-requires-a-custom-thumbnail/4945086)

**Charts (Discover page)**
- "Top Playing Now" (ranked by concurrent users) went live globally on 5 Mar 2025. The thread's URL slug is "introducing-hot-right-now-on-charts", and the post was edited on 29 Apr 2025 "to reflect the latest product terminology", so the chart was apparently renamed from "Hot Right Now". In March 2025 a commenter said Up-and-Coming "currently features games with anywhere from 10K to over 200K CCU". Roblox has not published official ranking rules or thresholds for each chart. — [DevForum: Introducing "Top Playing Now" on Charts (5 Mar 2025)](https://devforum.roblox.com/t/introducing-top-playing-now-on-charts/3529809)
- A 2024 Roblox test of an enhanced Discover page brought top charts and new sorts, among them Top Trending, Top Revisited and Fun with Friends. [Older, 2024] — [DevForum: Testing an Enhanced Discover Page: Top Charts and New Sorts](https://devforum.roblox.com/t/testing-an-enhanced-discover-page-top-charts-and-new-sorts/2954676)
- The March 2025 roadmap planned genre filters, console and VR support, and event sorts for Charts. — [2025 Discovery Roadmap](https://devforum.roblox.com/t/roblox%E2%80%99s-2025-discovery-roadmap-and-ways-to-reach-and-engage-your-audience/3557533)
- Docs: the "Trending Events in Experiences" chart requires at least 1,000 RSVPs and an event that started within the last 7 days. — [Creator Docs: Experience Events](https://create.roblox.com/docs/production/promotion/experience-events)

**Search**
- Search now supports semantic search "for all of our officially supported languages", so queries like "food games" work. Mismatched metadata makes a game "less visible in search results." — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)

**Effect on the market (Dubit analysis)**
- RFY was activated globally in March 2025. Of the July 2024 Top 20 games by visits, 13 had dropped out by December 2025. Median tenure in the Top 20 fell from 14 to 7 months.
- Brand-new games (under 6 months of data) went from 1.3% to 60.7% of Top 20 visits.
- Mature games kept roughly 4–6B visits a month in absolute terms.
- Total Top 20 visits grew from 8.0B (July 2024) to 28.7B (August 2025).
- This is a third-party analysis, and it still refers to QPTR, which is now outdated.
- Source: [Dubit: Roblox Rebuilt Its Discovery Algorithm. 13 of the Top 20 Turned Over in 9 Months](https://dubit.io/blog/roblox-top-20-rfy)

**Factors outside the game, and what is not a factor**
- Impressions depend on four things: the game's own updates, algorithm changes, total traffic and seasonality, and how well competing games engage players. Weekly traffic usually peaks on Saturday, with further peaks in summer, at back-to-school and over the holidays. — [DevForum, 15 Jun 2026](https://devforum.roblox.com/t/recommended-for-you-algorithm-improvements-that-better-value-long-term-retention/4684575)
- Benchmarks in Creator Analytics are for comparison only and do not affect recommendations. — [DevForum, 31 Mar 2025](https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441)
- RFY impressions may fall after a curation feature or an ad campaign, because users who played move to "Continue" and stop seeing the game in RFY. — [DevForum: How we are improving Home this year](https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571)
- Roblox is reducing the visibility of games with misleading titles or thumbnails (roadmap, Mar 2025). — [2025 Discovery Roadmap](https://devforum.roblox.com/t/roblox%E2%80%99s-2025-discovery-roadmap-and-ways-to-reach-and-engage-your-audience/3557533)

### Inferences
- What this means for a kart or formula racer:
  - **The first 60–180 seconds decide everything.** First-play bounce is a top negative signal, so a new player should be driving in a race within seconds. Avoid long lobbies, long loading and long forced tutorials; use bots to fill races immediately and teach the controls during the first race.
  - **Give players a reason to come back on D1, D2–7 and D8–28.** Play days in all three windows are "most important". Options include daily challenges or a daily cup, login streaks, weekly time-trial leaderboards, and progression that takes weeks (car parts, upgrades).
  - **Sessions longer than 60 minutes a day do not help ranking**, because playtime is capped. Several short sessions on different days are worth more than one marathon.
  - **Co-play is a signal.** Racing with friends through party join, invites and private or reserved servers counts as intentional co-play. Friend-party races and private lobbies earn signal, not just fun.
  - **Spend days count separately from Robux spent.** Cheap, frequent purchases (small cosmetics, a daily offer) can help more than one large purchase.
- Charts thresholds are not public, and Up-and-Coming appears to show games already in the 10K+ CCU range. For a small game, Charts are a result of growth, not a launch channel. Realistic early channels are RFY (through good signals), search (through good metadata), Sponsored ads, and friend and social sharing.
- Since 19 Oct 2026 the game will get no Home impressions without a custom thumbnail. Since 29 Jul 2026, a gameplay video can noticeably raise RFY playtime. Racing footage suits short autoplay clips well.

### Gaps
- Roblox does not publish exact weights or thresholds for RFY signals (it says weighting is "dynamic and personalized"). The 15 June 2026 importance chart is an image I could not read; the docs table gives priority tiers only.
- How a brand-new game is cold-started in the "explore" phase (cohort size, number of test impressions) is undocumented. Forum commenters asked and got no answer.
- No official ranking definitions exist for Top Trending, Up-and-Coming, Top Rated, Fun with Friends or Top Revisited. Whether likes-based sorts were formally removed could not be confirmed. Only "Top Playing Now" (by CCU) is officially defined.
- I found no official figure for the share of RFY impressions that goes to new or small games.

---

## 2. Official tools: Events, Notifications, Invites and referrals, Thumbnail Personalization, Ads Manager, ad credits, curation, maturity labels, Creator Rewards

### Takeaway
A free toolkit exists, and each tool has a small entry threshold:
- Thumbnail personalization: 2–5 thumbnails tested automatically.
- Experience Events: Notify-Me RSVPs, plus a Trending Events chart at 1,000 RSVPs.
- Experience Notifications: available from 100 visits, at most one per user per day.
- Friend Referral System and Share Links.
- Standout Games: a nomination form.

Sponsored ads (Home plus Search) are the main paid lever. Roblox's average cost per play is about $0.007–0.019 (Nov 2025), with a 10-credit campaign minimum. Completing the Maturity & Compliance questionnaire is mandatory: since 30 Sep 2025, unrated games are not publicly playable.

### Cited Findings
**Thumbnail Personalization (thumbnail A/B testing)**
- Live since November 2024. It appears as GA in the weekly recap for 11–15 Nov 2024, and it was announced at RDC 2024. It uses a multi-armed bandit, which reaches results faster than a classic A/B test. — [DevForum: [Live now] Personalize your thumbnails](https://devforum.roblox.com/t/live-now-personalize-your-thumbnails-to-attract-more-users/3257233); [Weekly Recap Nov 11–15, 2024](https://devforum.roblox.com/t/weekly-recap-november-11-november-15-2024/3260818)
- It starts only when 2 or more thumbnails are active; up to 5 can be active. Testing showed an "average increase of +8.5%" in QPTR, with some games at +50%. The docs advise keeping several thumbnails active and testing new ones with each major update. — [Creator Docs: Thumbnails](https://create.roblox.com/docs/production/publishing/thumbnails)
- 13 Feb 2025:
  - More than 8,000 experiences had adopted it.
  - Average relative lift in qPTR was +12%, up to +56%.
  - Tips: don't restart tests within 7 days; keep up to 5 active; show new content; avoid thumbnails that look alike; expect a temporary qPTR dip after a traffic surge; avoid clickbait, which "can trigger low-quality content warnings".
  - Source: [DevForum: 5 Tips From Roblox Staff on Thumbnail Personalization (13 Feb 2025)](https://devforum.roblox.com/t/5-tips-from-roblox-staff-to-get-the-most-out-of-thumbnail-personalization/3471689)
- A later update lets the system remember existing winning thumbnails and send most traffic to the winner while new ones are tested (exact date not confirmed). — [DevForum: Thumbnail personalization now remembers your existing winning thumbnails](https://devforum.roblox.com/t/thumbnail-personalization-now-remembers-your-existing-winning-thumbnails/3793665)
- Since June 2026, personalization will be tested against PTR, because QPTR was removed. — [DevForum, 15 Jun 2026](https://devforum.roblox.com/t/recommended-for-you-algorithm-improvements-that-better-value-long-term-retention/4684575)

**Experience Events**
- Where events appear:
  - an Events section on the game page, with "Join Event" or "Notify Me" buttons;
  - a shareable event details page;
  - the "Trending Events in Experiences" chart, which needs at least 1,000 RSVPs, an event started within the last 7 days, and public visibility;
  - the group page's Events tab.
- Limits: at most 10 ongoing or upcoming events at once.
- Players who RSVP get an inbox (stream) notification when the event starts and can opt into push notifications.
- **Off-Platform Featuring**: submit at least 7 days before the event; "the best events run for 7–30 days"; selection is based on DAU growth, playtime, retention and monetization.
- Update announcements: keep them to 60 characters and send no more than one every three days.
- Source: [Creator Docs: Experience Events](https://create.roblox.com/docs/production/promotion/experience-events)
- Events support up to 5 promotional thumbnails, and Home has a "Live Events" sort for games with limited-time events or quests. — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)

**Experience Notifications**
- Requirements:
  - the game needs "Minimum 100 visits since launch";
  - recipients must be opted in and aged 13+;
  - `ExperienceNotificationService:PromptOptIn()` is not shown again within 30 days of being seen.
- Limits: one notification per user per day per experience, and an aggregate daily cap across all experiences. Delivery "is not guaranteed".
- Message strings are up to 99 characters and accept parameters such as `{numRaces}` or `{userId-friend}`, plus up to 200 bytes of launch data, read with `Player:GetJoinData()`, which can drop the player straight into a mode.
- Analytics show opted-in users, impressions, clicks, CTR, turn-off rate and dismiss rate.
- Best practice: personalized, actionable messages; no fake urgency.
- Source: [Creator Docs: Experience Notifications](https://create.roblox.com/docs/production/promotion/experience-notifications)

**Friend invites, referrals and share links**
- The Friend Referral System launched on 23 Apr 2025. It lets creators reward both the inviter and the invitee, through invite prompts or the in-experience invite menu. One-time rewards per invitee are recommended, and the system tracks which players bring in new users. — [Creator Docs: Friend Invite Reward System](https://create.roblox.com/docs/production/promotion/referral-system); [DevForum: Announcing the new Friend Referral System](https://devforum.roblox.com/t/announcing-the-new-friend-referral-system-for-your-experiences/3623795); [Roblox Newsroom (Mar 2025, lists launch)](https://corp.roblox.com/newsroom/2025/03/unveiling-future-creation-native-3d-generation-collaborative-studio-tools-economy-expansion)
- The Share Link API (`SocialService:PromptLinkSharing`) makes customizable short deep links, which can expire and redirect to a fallback. Release date not confirmed (late 2025). Developers have reported bugs where these links were not attributed for Creator Rewards. — [DevForum: Introducing the Share Link API](https://devforum.roblox.com/t/introducing-the-share-link-api-deep-link-players-directly-into-the-action/3972678)

**Ads Manager: Sponsored Experiences on Home and Search**
- Format: a sponsored tile on Home and in Search, with up to 25 thumbnails per campaign. Ads are moderated, with a goal of under 24 hours.
- Goals (cannot be changed after publishing):
  - All plays;
  - Only longer plays (Beta), which costs more per play;
  - Earnings (optimized for ROAS);
  - "Roblox Kids and Select". The docs say this goal targets Highly Engaged Players toward a "threshold" and stops once it is met. Its exact meaning is unclear from the docs.
- Targeting: All, New, Recent (needs 10,000+ recent players) or Lapsed Players (needs 20,000+ lapsed players), plus location, age, gender, genre and device.
- Payment:
  - a card requires age 18+, with a $5 first charge;
  - users aged 13–17 and groups can pay only with ad credits converted from Robux, which is irreversible;
  - unused credits return when a campaign ends.
- Ad fraud checks run 14 days after a campaign ends, with any refund on day 16.
- Source: [Creator Docs: Ads Manager](https://create.roblox.com/docs/production/promotion/ads-manager)
- 20 Nov 2025:
  - Home and Search were combined into one campaign.
  - The classic flow was sunset in January 2026.
  - Average CPP (as of 11 Nov 2025): Maximize Plays $0.0073, Drive Retention $0.0113, Reactivate Users $0.011, Acquire New Users $0.0187.
  - Minimum ad credit purchase dropped from 10 to 1; minimum campaign is 10 Ad Credits.
  - Source: [DevForum: Ads Manager Updates (20 Nov 2025)](https://devforum.roblox.com/t/ads-manager-updates-home-search-combined-new-benchmarks-and-sunsetting-the-classic-flow/4084863)
- 10 Sep 2025 (RDC recap):
  - 1 Ad Credit = 263 Robux, down from 285.
  - CPP is "over 71% cheaper", with players for "less than $0.01".
  - Over 45,000 creators used Ads Manager in 2025 (+70% year on year).
  - In lift studies, a typical game running ads saw +150% impressions, +24% plays and +16% playtime.
  - "The 5 newest experiences to reach the top 20 by earnings all started with Sponsored Experience ads."
  - Rewarded Video (ad revenue for creators) launched in 2025.
  - Roadmap: an off-site co-marketing test with select creators (late 2025) and a "Maximize Spend" objective (early 2026).
  - Source: [DevForum: Ads for Creators: RDC Recap (10 Sep 2025)](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)
- No free ad-credit program for new creators was found in these posts. — [RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106); [Nov 2025 update](https://devforum.roblox.com/t/ads-manager-updates-home-search-combined-new-benchmarks-and-sunsetting-the-classic-flow/4084863)

**Curated sorts: Standout Games (formerly Today's Picks)**
- A nomination form is open, and nominations are reviewed on an ongoing basis.
- Roblox looks for distinctive gameplay, a distinctive visual style, or an underrepresented genre; the page names RPG, strategy, puzzle and shooter. A game that looks like a reskin of a popular title is "a hard sell".
- Optional recommendations: console and mobile optimization, R15 or custom rig, localization, and a gameplay trailer.
- Submit gameplay footage with the form, at survey.roblox.com/jfe/form/SV_b1QDMtBNrR0EUGG.
- Source: [Creator Docs: Standout Games](https://create.roblox.com/docs/creator-programs/standout-games)

**Maturity labels and the Maturity & Compliance questionnaire**
- 3 Dec 2024: unrated experiences were filtered out of search and of public and recommended sorts for users under 13. [Older, 2024] — [DevForum: Updating Experience Guideline Policies (update 3 Dec 2024)](https://devforum.roblox.com/t/updating-experience-guideline-policies-to-keep-our-younger-users-safe/3249079)
- August–September 2025: unrated experiences became restricted to the developer and collaborators. The deadline to complete the questionnaire was 30 Sep 2025. Completing it restores access. — [DevForum: Important Updates: Unrated Experiences (2025)](https://devforum.roblox.com/t/important-updates-unrated-experiences-and-changes-to-experience-pages/3899317); [PC Gamer](https://www.pcgamer.com/games/roblox-makes-unrated-games-inaccessible-starting-next-month-has-a-plan-for-old-favorites-to-ensure-these-cherished-classics-are-not-lost)

**Creator Rewards: Audience Expansion (paid for bringing new players)**
- Creators get a 35% revenue share on the first $100 of qualifying purchases that a new user, or a user returning after 60+ days of inactivity, makes anywhere on Roblox in their first 60 days.
- The player must spend at least 10 minutes in the game.
- The game must keep an average DAU of 100 during the 60-day holding period.
- It replaced the Creator Affiliate program and launched in mid-2025 (sources give 24 Jun or 24 Jul 2025).
- Source: [Creator Docs: Creator Rewards](https://create.roblox.com/docs/creator-rewards); [DevForum: Introducing Creator Rewards](https://devforum.roblox.com/t/introducing-creator-rewards-earn-more-by-growing-the-community/3777628)

### Inferences
- A practical stack at almost no cost, for the first weeks:
  1. Complete the maturity questionnaire. A kart racer with cartoon items such as a rocket or oil should aim for the lowest label possible, to keep the under-13 audience.
  2. Upload 3–5 different custom 16:9 thumbnails and turn on personalization.
  3. Upload a real gameplay video.
  4. Prompt for notification opt-in after a player's first finished race.
  5. Use the referral system to reward races with friends, for example a cosmetic for both players.
  6. Run a weekly "Grand Prix" event with "Notify Me" RSVPs.
  7. Nominate the game for Standout Games. The garage builder or custom car building is a plausible "novel" hook, since racing is not on Roblox's underrepresented list and a plain kart racer might read as a reskin.
- Ads: even a $10–20 test buys a meaningful number of first plays at the benchmark CPP (see section 6). Ad traffic is not counted in RFY ranking, but it "accelerates consideration" and builds the player base needed for notifications (100 visits), Audience Expansion (DAU 100) and the Recent or Lapsed targeting audiences (10K or 20K players).
- Do not expect lasting RFY gains from ads alone. Roblox notes that RFY impressions can drop after a campaign, as players move to Continue.

### Gaps
- No official data quantifies the uplift from notifications, events or friend referrals (no benchmark re-engagement rates were published).
- The meaning of the Ads Manager goal "Roblox Kids and Select" is unclear from the docs. It is possibly tied to new age-segmented Roblox products in 2026; this is unconfirmed.
- Details of the "Roblox Developer Awards" or Innovation Awards as a discovery lever were not researched. I found no evidence that they drive traffic for small games.
- I did not verify the exact maturity-label definitions (Minimal, Mild, Moderate, Restricted) for cartoon vehicle combat.

---

## 3. Thumbnail, icon, title and description practices for click-through

### Takeaway
Roblox's official guidance is to:
- use 16:9 thumbnails at 1920×1080;
- show accurate, distinctive gameplay with themed colours;
- keep important elements away from the bottom edge, where the player-count overlay sits;
- avoid clickbait, misrepresentation, weapons aimed at the viewer and promotional claims;
- test 2–5 clearly different concepts;
- add an authentic gameplay video.

Since June 2026, clickbait is directly punished. A misleading thumbnail raises the first-play bounce rate, which is now a top negative signal.

### Cited Findings
- Specs and rules:
  - 16:9, "ideally 1920×1080"; formats .jpg, .gif, .png, .tga, .bmp; under 3 MB for personalization thumbnails.
  - Up to 10 images or videos on the game detail page; 3 video uploads a month, and rejected uploads count.
  - Avoid essential text at the bottom, because the player-count metadata may cover it.
  - Express the theme through imagery and colours. "Ambiguous imagery or graphics" can confuse players.
  - Avoid: misrepresenting gameplay; "artificially enhanced graphics" beyond what players see in game; real-life footage; firearms aimed at the viewer; crosshairs; heavy gore; ads or discount claims.
  - Videos: authentic gameplay only; camera work, light post-processing, highlight sequences, in-game UI and catalog music are allowed; overlay text should be minimal and instructional only.
  - Source: [Creator Docs: Thumbnails](https://create.roblox.com/docs/production/publishing/thumbnails)
- Vary the concepts across thumbnails, for example different gameplay, characters, environments, or the motivation shown (competition, creativity, social play). Refresh thumbnails with updates to "signal an active game". — [DevForum: 5 Tips (13 Feb 2025)](https://devforum.roblox.com/t/5-tips-from-roblox-staff-to-get-the-most-out-of-thumbnail-personalization/3471689)
- The game page should have high-quality images and videos, and a clear, concise description that highlights what sets the game apart. Titles and thumbnails must not mislead. — [2025 Discovery Roadmap (19 Mar 2025)](https://devforum.roblox.com/t/roblox%E2%80%99s-2025-discovery-roadmap-and-ways-to-reach-and-engage-your-audience/3557533)
- Search is semantic, and mismatched metadata reduces search visibility. — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)
- For first-time players, Roblox recommends "high-quality thumbnails, videos, and metadata" (2026). — [DevForum: How we are improving Home this year](https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571)
- 16:9 thumbnails came to Home in April. [Older, 2024; post not opened, only its title seen] — [DevForum: 16:9 Experience Thumbnails Are Coming to Home in April](https://devforum.roblox.com/t/169-experience-thumbnails-are-coming-to-home-in-april-%E2%80%93-update-yours-now/2875237)
- Since June 2026, games with "exciting thumbnails" but poor long-term value were explicitly the problem Roblox set out to fix. — [Roblox Newsroom (15 Jun 2026)](https://about.roblox.com/newsroom/2026/06/optimizing-discovery-great-games-reach-millions-players-roblox)

### Inferences
- Thumbnail concepts worth A/B testing for a racer:
  - (a) a close race pack of 3–4 colourful karts in a tight corner, conveying speed and competition;
  - (b) an item moment, such as a rocket hitting a kart or a spin-out on oil, conveying chaos and fun;
  - (c) the garage or car builder with a custom car, conveying creativity;
  - (d) friends on a podium, conveying social play;
  - (e) a formula car on a scenic track.
- Keep each one true to real in-game graphics, because enhanced renders are against the rules and drive bounces.
- The title should contain the searchable genre words players actually type (for example "Kart Racing", "Racing", "Cars", "Formula"), because search is semantic and metadata-matched. The description should say in its first lines what the player does and what is unique.
- Racing videos (drifts, overtakes, item hits) fit the RFY autoplay format well.

### Gaps
- I did not retrieve the separate icon guideline page. Official icon guidance (512×512, text and safe-area rules) remains unverified. Icons also matter less now that Home shows 16:9 thumbnails.
- No official, quantified data was found on title or description practices (length, emoji, update tags in titles such as "[UPDATE]"). The older community practice of adding "[UPDATE]" or emoji to titles has no 2025–2026 primary-source support; Roblox's anti-misleading-title policy may penalize abuse of it.

---

## 4. Update cadence, update logs, timed events, countdowns, admin events, codes

### Takeaway
Roblox officially recommends adding content regularly, running limited-time events, and refreshing thumbnails with each update. It also limits update announcements to one every 3 days and 60 characters, and recommends events of 7–30 days for featuring. Community tactics such as countdown timers, "admin abuse" live events and codes are widespread, but specific uplift numbers come only from unverified guides.

### Cited Findings
- "Add new content regularly and host limited-time events or exclusive content to bring players back." Keep thumbnails for at least 7 days between changes and show new content. — [2025 Discovery Roadmap (19 Mar 2025)](https://devforum.roblox.com/t/roblox%E2%80%99s-2025-discovery-roadmap-and-ways-to-reach-and-engage-your-audience/3557533)
- Update announcements go to players who enabled notifications. Keep them to 60 characters and send no more than one every three days. Events used for Off-Platform Featuring should run 7–30 days and be submitted at least 7 days ahead. — [Creator Docs: Experience Events](https://create.roblox.com/docs/production/promotion/experience-events)
- Your own updates and gameplay changes are one of the four factors in Home impressions. — [Creator Docs: Discovery](https://create.roblox.com/docs/discovery)
- Countdown timers to the next update, sometimes with milestone rewards such as a server luck boost as the update approaches (Fisch's "hype timer"), and "Admin Abuse" live sessions are used by top games. These are secondary sources. — [PSU](https://www.psu.com/news/the-cheap-trick-roblox-devs-use-to-keep-dead-games-alive/); [Techwiser: Fisch countdown](https://techwiser.com/countdowns/fisch/)
- Codes often appear around updates and as make-goods after outages. Some games tie codes to like counts. — [FinalBoss: Prospecting](https://finalboss.io/prospecting-hits-80k-ccu-gets-rocked-by-exploits); [PSU](https://www.psu.com/news/the-cheap-trick-roblox-devs-use-to-keep-dead-games-alive/)
- One guide claims that games updating weekly or bi-weekly have 40–60% higher average CCU than monthly updaters, and that a healthy update gives a 20–50% spike. **Unverified; no primary source.** — [rolearn.dev: update cadence](https://rolearn.dev/guidance/update-cadence-content-planning)

### Inferences
- A sensible rhythm for a small team:
  - a small content drop weekly or every two weeks (a new track, car part or cosmetic set);
  - a bigger "season" monthly (a new cup or formula class);
  - a recurring weekly event every weekend, for example a "Saturday Grand Prix" timed to the Saturday traffic peak;
  - a fresh thumbnail set and an update announcement with each drop, within the limits above.
- A countdown or live "dev races" event, where the developers race players and give rewards, can concentrate CCU and co-play. A code or reward for joining the Roblox group or Discord builds an owned community.
- With RFY now measuring D8–28 retention, content that gives players a reason to return in weeks 2–4 (weekly leaderboards, season pass tiers) is directly aligned with ranking.

### Gaps
- I found no official Roblox data quantifying the effect of update logs, codes or countdowns on discovery. Whether a change log on the game page affects ranking is undocumented, and it is likely to have no direct effect.

---

## 5. External marketing: YouTube and TikTok creators, Discord, influencer codes, Roblox group, cross-promotion

### Takeaway
There is little reliable, non-vendor data. Marketing guides consistently recommend TikTok and YouTube Shorts for discovery spikes, Discord and the Roblox group for retention, and Roblox ads for on-platform reach. Claimed creator prices range from about $20–300 per video for micro-creators to $5,000+ for big Roblox YouTubers. These figures come from vendors and are unverified. Roblox itself is testing off-platform co-marketing and off-platform event featuring, but only for selected creators.

### Cited Findings
- Price claims (all from marketing vendors, unverified): micro-creators on Shorts and TikTok often cost under $100–300 per video; small creators from $50 up to $5,000+ for major Roblox YouTubers; micro-influencers with 1K–50K followers at $20–200 per video. Suggested starting budgets are $200–500, or $50–100 for a first paid test on Roblox Sponsored ads or TikTok Spark Ads. — [SocialSeed: How to Promote a Roblox Game](https://www.socialseed.com/guides/how-to-promote-a-roblox-game); [BLOXG: Roblox Marketing guide](https://bloxg.com/guides/roblox-marketing); [BLOXG: Free vs Paid promotion](https://bloxg.com/comparisons/free-vs-paid-promotion-roblox)
- Recommended channel split (vendor consensus): TikTok for discovery, YouTube for search and longer sessions, Discord for retention, Roblox ads for on-platform promotion. Track new players, traffic sources, Discord growth and D1/D7 retention. A cost per player under $0.10–0.50 is "performing well". — [BLOXG](https://bloxg.com/guides/roblox-marketing); [RobloxDevMatch: Roblox Game Marketing](https://robloxdevmatch.com/blog/roblox-game-marketing)
- Roblox's growth marketing team planned an off-site co-marketing test "with select creators" on major off-Roblox platforms for late 2025. — [DevForum: RDC Recap (10 Sep 2025)](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)
- Off-Platform Featuring of Experience Events: selection is based on DAU growth, playtime, retention and monetization. — [Creator Docs: Experience Events](https://create.roblox.com/docs/production/promotion/experience-events)
- Group-owned experiences can publish events to the group's Events tab, and group admins can run ads with the right permissions. — [Creator Docs: Experience Events](https://create.roblox.com/docs/production/promotion/experience-events); [Creator Docs: Ads Manager](https://create.roblox.com/docs/production/promotion/ads-manager)
- Dubit's view (agency): new games take off by building inside trending genres and internet culture ("evolution beats revolution") and must win players over in about 30 seconds. — [Dubit: What makes a new Roblox game take off?](https://dubit.io/library/what-makes-a-new-roblox-game-take-off)

### Inferences
- For a two-person team, the most cost-effective external plan is:
  - post your own short-form clips (chaotic item hits, photo finishes, the car builder) on TikTok and YouTube Shorts several times a week;
  - add a Share Link or deep link and a creator code (a cosmetic reward) so traffic can be attributed;
  - run a Discord server and a Roblox group for update pings and events;
  - pay micro-creators only after on-platform retention is solid, because paid traffic into a game with high bounce wastes money and, with the 28-day retention signals, will not convert into RFY distribution.
- Off-platform traffic still counts for Creator Rewards' Audience Expansion when it brings genuinely new or reactivated Roblox users who stay at least 10 minutes. That gives external marketing a direct payout component once the game reaches an average DAU of 100.

### Gaps
- I found no independent, non-vendor case studies with real CPI or ROI for YouTube or TikTok creator deals on small Roblox games. All price figures above are vendor claims.
- No 2025–2026 data was found on the effectiveness of Roblox group shouts or cross-promotion between games. Cross-promotion through teleports between your own games is mentioned in docs only as a signal that "can accelerate consideration".

---

## 6. Realistic numbers: CCU or visits needed for charts, typical ad spend versus results

### Takeaway
Charts are dominated by large games: Up-and-Coming reportedly shows games at 10K to 200K+ CCU, and Top 20 games get billions of visits a month. They are not a realistic first target. The useful small-game thresholds are the platform's own:
- 100 visits to unlock notifications;
- 100 average DAU for Audience Expansion rewards;
- 1,000 RSVPs for Trending Events;
- 10,000 or 20,000 players for Recent or Lapsed ad audiences.

At Roblox's November 2025 benchmarks, $10 buys roughly 535 new-user plays (at $0.0187) to about 1,370 plays (at $0.0073). Small creators report higher costs, about $0.024 per play or more.

### Cited Findings
- Up-and-Coming "currently features games with anywhere from 10K to over 200K CCU" (community comment, Mar 2025). Roblox publishes no chart thresholds. — [DevForum thread on Charts](https://devforum.roblox.com/t/introducing-top-playing-now-on-charts/3529809)
- Scale at the top: after RFY, the #1 game routinely gets more than 7B visits a month (Grow a Garden 8.1B in June 2025; Steal a Brainrot 9.9B in August 2025). Before RFY the #1 game peaked at 2.2B. — [Dubit](https://dubit.io/blog/roblox-top-20-rfy)
- Platform: 132M DAU (Q1 2026, Roblox newsroom); 123M DAU and 29B hours engaged (Q2 2026, per Dubit citing Roblox's shareholder letter of 30 Jul 2026). The Q1 and Q2 figures come from different sources and may reflect seasonality. — [Roblox Newsroom](https://about.roblox.com/newsroom/2026/06/optimizing-discovery-great-games-reach-millions-players-roblox); [Dubit](https://dubit.io/library/what-makes-a-new-roblox-game-take-off)
- Ad cost benchmarks (11 Nov 2025): Maximize Plays $0.0073, Drive Retention $0.0113, Reactivate $0.011, Acquire New Users $0.0187 per play. Minimum campaign is 10 ad credits. — [DevForum, 20 Nov 2025](https://devforum.roblox.com/t/ads-manager-updates-home-search-combined-new-benchmarks-and-sunsetting-the-classic-flow/4084863)
- 1 Ad Credit = 263 Robux (Sept 2025). — [RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)
- Secondhand reports put costs for smaller creators at about $0.024 per placement on the new Ads Manager, against about $0.01 on the classic one (RoWatcher). One developer reported $0.129 per play when targeting only users aged 18+ (forum anecdote). — summarized in search from [RoWatcher](https://rowatcher.com/news/inside-roblox-s-advertising-machine-the-1b-revenue-opportunity-taking-shape-in-2026) and [DevForum: Leveling Up Ads Manager](https://devforum.roblox.com/t/leveling-up-ads-manager-with-new-features/3587640?page=6). Anecdotal; not verified by opening the pages.
- A typical game running ads: +150% impressions, +24% plays, +16% playtime ("numbers can vary based on your level of spend"). — [RDC Recap (10 Sep 2025)](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)
- Thresholds:
  - notifications need 100 visits — [Docs](https://create.roblox.com/docs/production/promotion/experience-notifications);
  - Trending Events needs 1,000 RSVPs — [Docs](https://create.roblox.com/docs/production/promotion/experience-events);
  - Recent Players ad audience needs 10,000+ and Lapsed Players 20,000+ — [Docs](https://create.roblox.com/docs/production/promotion/ads-manager);
  - Audience Expansion needs an average DAU of 100 — [Docs](https://create.roblox.com/docs/creator-rewards).
- An older Play Together sort reportedly required one week at 50 CCU. [Old and for a different sort; do not rely on it] — [DevForum: Games Page (Up And Coming)](https://devforum.roblox.com/t/games-page-up-and-coming/696264)

### Inferences
- Worked examples using the official averages (actual costs for a small game are likely 1.5–3× higher, per the anecdotes):
  - $10 gives about 1,370 plays at $0.0073, or about 535 new-user plays at $0.0187.
  - $50 gives about 6,800 plays, or about 2,700 new users.
  - $200 gives about 27,000 plays, or about 10,700 new users.
  - Whether those plays turn into lasting CCU depends entirely on D1, D2–7 and D8–28 retention.
  - Assumption: an ad credit is priced around 1 USD, since benchmarks are quoted in USD. This is not directly confirmed in the sources.
- Stage the spend:
  - (1) organic soft launch with friends and Discord, to reach 100 visits and tune the first 3 minutes;
  - (2) $10–20 a day for 3–5 days of "Maximize Plays" ads, while watching bounce rate and D1 retention in Creator Analytics;
  - (3) scale ad spend only if retention signals are at or above the benchmarks for similar games in the Home Recommendations tab.
- Realistic milestones for a small racing game: the first 100 average DAU (unlocks Audience Expansion), then 10K+ players (unlocks Recent Players retargeting), then 1,000-RSVP weekly events for the Trending Events chart. Up-and-Coming or Top Trending would need sustained CCU in the thousands to tens of thousands.

### Gaps
- No official or verified data exists on the minimum CCU or visits needed to enter Top Trending, Up-and-Coming, Top Rated or Fun with Friends.
- No verified per-genre CPP benchmarks exist for racing games.
- I found no public case studies of a small racing game's ad spend against its results.
