# Roblox monetizacija in pravila za razvijalce (stanje 2025–2026)

Research date: 2026-12-27. All notes in English; final report will be in Slovenian.
Context for the writer: the game is a formula/kart racer with part upgrades via a random "Draw Part" mechanic, merge, and cosmetics sold for Robux. Several findings below (paid random items, Kids & Select publishing, dynamic pricing) directly constrain that design.

## 1. Current monetization options and their mechanics

### Takeaway
In late 2026 a Roblox game can earn through: passes (one-time), developer products (repeatable), experience subscriptions (Robux or local currency), private servers, paid access (Robux or local currency), Creator Rewards (replaced Premium Payouts in July 2025), Roblox Plus payouts (new April 2026), Rewarded Video ads and immersive ads, avatar-item commissions, and physical-goods commerce (Shopify). Managed Pricing (regional pricing plus price optimization) sits on top of passes and developer products.

### Cited Findings

**Overview (official)**
- Roblox's "Earn on Roblox" page lists these income routes: in-game items (developer products) at 70% of Robux sales; developer subscriptions at 70%, payable in Robux or local currency; paid access at "up to 90% for real-money purchases"; Creator Rewards; Roblox Plus; avatar items (70% when sold in your game, 30% on Marketplace); Creator Store models and plugins; ads (Rewarded Video, billboards/immersive ads); and commerce (physical goods through native checkout) — [Roblox Creator Hub: Earn on Roblox](https://create.roblox.com/docs/production/earn-on-roblox)
- The monetization hub lists these product types: immersive ads, Roblox Plus, subscriptions, passes, developer products, managed pricing, price optimization, paid access in Robux, paid access in local currency, private servers, catalog fees and commissions, and plugins/models (Creator Store minimums of $4.99 for plugins and $2.99 for models, 30-day escrow) — [Roblox Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)

**Passes**
- Passes are a one-time Robux purchase for permanent privileges such as an area, avatar item, or power-up. Repeatable purchases belong in developer products. Docs say not to cache ownership and to check it live with `UserOwnsGamePassAsync` / `GetPassOwnershipAsync`. If players need to trade an item, sell it as a developer product, not a pass — [Creator Hub: Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- Promoted passes that are on sale must be priced above 49 and below 801 Robux, cannot grant paid random items, and need a thumbnail. Listed passes can appear outside the game, for example on the homepage and in search — [Creator Hub: Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- Free trials for passes: from December 2, 2026, free trials are available for any pass that enables them. New passes have trials off by default. Each player gets one trial per pass, lasting one session, with only one trial active at a time — [Creator Hub: Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- `RecommendTopProductsAsync()` returns up to 50 items for a "Top Picks" section, but only for users with a purchase in the last 28 days. `RankProductsAsync()` personalizes item order and is strictly rate-limited, so load it once at join — [Creator Hub: Passes](https://create.roblox.com/docs/production/monetization/game-passes)

**Developer products**
- Developer products are repeatable purchases (currency, consumables) priced from 1 to 1 billion Robux. Purchases must be handled in `MarketplaceService.ProcessReceipt`, returning `PurchaseGranted` only after the item is granted, otherwise `NotProcessedYet`, in which case Roblox retries on the next join. Roblox does not store per-user purchase history, so the game must persist it in DataStores — [Creator Hub: Developer products](https://create.roblox.com/docs/production/monetization/developer-products)
- Listed products can be sold outside the game (homepage, search). Roblox continuously monitors ProcessReceipt implementations. A flagged product loses external eligibility but stays purchasable in-game until fixed — [Creator Hub: Developer products](https://create.roblox.com/docs/production/monetization/developer-products)
- Cross-game sales of developer products and passes are disabled from May 30, 2026. Games that relied on them should use the Robux Transfers API — [Creator Hub: Developer products](https://create.roblox.com/docs/production/monetization/developer-products). A DevForum economy-tag listing shows a post titled "Disabling Cross-Game Sales of Passes and Dev Products and Introducing the Transfers API" dated June 11, 2026 — [DevForum gifting/developer products search results](https://devforum.roblox.com/tag/developerproducts/570). The date difference is unresolved and may reflect a post edit date.

**Experience subscriptions**
- Robux subscriptions are open to all creators and priced at any amount of at least 49 Robux. Regional pricing is on by default and cannot be turned off. Local-currency subscriptions need ID or phone verification and use five fixed tiers: $2.99, $4.99, $7.99, $9.99, $14.99 — [Creator Hub: Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- Revenue share: Robux subscriptions pay 70% every month. Local-currency subscriptions pay 70% in month one and 100% in later months. Holds are about 5 days for Robux and 30 days for local currency — [Creator Hub: Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- Subscription types are Durable, Consumable, and Currency. A game can have at most 50 subscriptions. Mutually exclusive tiers (for example Bronze/Silver/Gold) are not supported. Robux prices can change once every 60 days, and increases need 30 days' notice. Local-currency subscriptions are unavailable in Argentina, China, Colombia, India, Indonesia, Japan, Russia, Taiwan, Türkiye, UAE, Ukraine and Vietnam — [Creator Hub: Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- A DevForum post titled "Let Your Players Pay for Subscriptions within Experiences in Robux" exists, but I did not open it — [DevForum](https://devforum.roblox.com/t/let-your-players-pay-for-subscriptions-within-experiences-in-robux/4552995)

**Private servers**
- Private servers are a monthly Robux subscription with a creator-set price, or free. Changing the price cancels all active subscriptions. A game cannot run paid access (Robux or local currency) and private servers at the same time — [Creator Hub: Private servers](https://create.roblox.com/docs/production/monetization/private-servers)
- Roblox Plus subscribers get unlimited paid private servers for free. Roblox pays the creator when a Plus subscriber spends 60+ cumulative minutes over 30 days in the game's paid private servers. Payout is based on server price, capped at 100 Robux per subscriber per server, counting each subscriber's top 5 qualifying servers. Free private servers earn nothing — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894)

**Paid access**
- Paid access in local currency launched January 31, 2025. Creators must be 13+ and ID- and email-verified. Earnings are held in escrow for at least 60 days and paid monthly. Buyers can request a refund within 48 hours. The game cannot have private servers — [DevForum: Earn a Higher Revenue Share for $9.99+ Paid Access](https://devforum.roblox.com/t/earn-a-higher-revenue-share-for-999-paid-access-experiences/3294010); [Creator Hub: Paid access in local currency](https://create.roblox.com/docs/production/monetization/paid-access-local-currency)
- Kidscreen reports three local-currency tiers: $9.99 at 50%, $29.99 at 60%, and $49.99 at 70% — [Kidscreen](https://kidscreen.com/?p=218680). This conflicts with the current Earn page, which says "up to 90% for real-money purchases" — [Earn on Roblox](https://create.roblox.com/docs/production/earn-on-roblox). The current tier table could not be fetched.
- Paid-access games are eligible for Creator Rewards — [Creator Hub: Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md)

**Creator Rewards (replaced Premium Payouts / Engagement-Based Payouts)**
- Announced June 2025 and live July 24, 2025. It replaced Engagement-Based Payouts (Premium Payouts) and the Creator Affiliate program. All games are enrolled automatically — [DevForum: Introducing Creator Rewards](https://devforum.roblox.com/t/introducing-creator-rewards-earn-more-by-growing-the-community/3777628); [DevForum: Creator Rewards is Live](https://devforum.roblox.com/t/creator-rewards-is-live/3838257); [Creator Hub: Engagement-based payouts (deprecated)](https://create.roblox.com/docs/production/monetization/engagement-based-payouts.md)
- **Daily Engagement Reward:** 5 Robux per qualifying user per day. A qualifying user is an "Active Spender": someone with at least $9.99 USD of qualifying purchases (Robux, Premium, or UGC subscriptions) in the past 60 days who was not a new or reactivated user in that period. The session counts only if the game is one of the first three the user launches that day and they spend at least 10 minutes in it — [Creator Hub: Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md)
- **Audience Expansion Reward:** 35% revenue share on the first $100 of a new or reactivated user's purchases anywhere on Roblox during their first 60 days. Conditions: the user joins via the game's Share Link, a direct link, or a name search that starts their first session of the day; plays at least 10 minutes; and the game averages at least 100 DAU for 60 days after the join. "Lapsed" means no login for 60 consecutive days. The creator must be ID-verified — [Creator Hub: Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md)
- Rewards are Earned Robux with a 60-day hold. Bots, teleport manipulation, alt-account encouragement, and high chargeback rates lead to forfeiture or removal — [Creator Hub: Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md). Developers complained about the 60-day hold, and some reported lower revenue versus the old Premium Payouts — [DevForum: Shorten the hold period…](https://devforum.roblox.com/t/shorten-the-hold-period-of-engagement-payouts-or-restore-the-old-premium-payouts-system/3956591)

**Roblox Plus (new platform subscription, April 2026)**
- Plus rolled out from April 30, 2026 at $4.99/month globally. Subscribers get 10% off in-game items (passes, developer products), avatar items, and Robux developer subscriptions, rising to 20% from the third consecutive month. Roblox funds the discount, so the creator's effective share rises. Creators should use `GetProductInfoAsync` rather than hard-coded prices so the discounted price displays correctly — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894); [Roblox Newsroom: Introducing Roblox Plus](https://about.roblox.com/newsroom/2026/04/introducing-roblox-plus-subscription)
- **Signup bonus:** `PromptRobloxSubscriptionPurchase` shows the Plus signup flow in-game. The creator earns 250 Robux per month for the new subscriber's first three consecutive months (up to 750 Robux per subscriber). For trial signups the bonus starts once the user pays — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894)
- **Premium:** Roblox stopped selling Premium to new subscribers, effective May 30, 2026. Premium lost its 10% Robux purchase bonus and logo. Plus does not include a monthly Robux stipend — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894); [PCGamesN](https://www.pcgamesn.com/roblox/plus-subscription)

**Roblox-funded discounts on in-game items (test, September 2026)**
- Announced September 9, 2026: Roblox is testing Roblox-funded one-time discount offers on passes, developer products, and avatar items (not subscriptions or private servers). They appear in the in-game Shop, a Shop banner, or a stream notification. Creators are paid on the undiscounted price. Turning on the in-game Shop button (Creator Hub > Monetization > Shop) increases visibility. The announcement describes no opt-out. One commenter, unconfirmed, says offers apply only to items of 50 Robux or less — [DevForum: Roblox-Provided Discounts on In-Game Items](https://devforum.roblox.com/t/roblox-provided-discounts-on-in-game-items/4861443)

**Ads**
- Rewarded Video timeline: launched in 2025; over 100 experiences by the RDC recap of September 10, 2025 — [DevForum: Ads for Creators: RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106). Opened to all ads-eligible creators on November 11, 2025, updated February 18, 2026 — [DevForum: Rewarded Video ads available to all ads-eligible creators](https://devforum.roblox.com/t/rewarded-video-ads-are-now-available-to-all-ads-eligible-creators/4063278). A later post reports over 1,200 games using it, plus a "Join with Reward" placement — [DevForum: Boost your game earnings with Rewarded Video enhancements](https://devforum.roblox.com/t/boost-your-game-earnings-with-rewarded-video-enhancements/4645335)
- **Creator eligibility (Rewarded Video):** public, unrestricted game with over 2,000 unique monthly visitors; creator 13+ (previously 18+) with 2-Step Verification and ID verification; updated Maturity & Compliance Questionnaire completed; compliance with the Advertising Standards. Since February 2026, games with AI interaction are eligible — [DevForum](https://devforum.roblox.com/t/rewarded-video-ads-are-now-available-to-all-ads-eligible-creators/4063278)
- **User eligibility and reward rules:** users under 13 and users in unsupported markets never see ads, even if a prompt is shown. The reward must be a developer product (in-game item or currency), never Robux. Use `GetAdAvailabilityNowAsync` to show the ad button only when an ad is available. An earnings forecaster is at Creator Hub > Experience > Monetization > Ads. A toggle can reduce ads shown to likely payers. Experiment metrics (ARPU, ARPPU, payer conversion) exclude ad revenue — [DevForum](https://devforum.roblox.com/t/rewarded-video-ads-are-now-available-to-all-ads-eligible-creators/4063278); [DevForum: More Creators Can Now Use Rewarded Video Ads](https://devforum.roblox.com/t/more-creators-can-now-use-rewarded-video-ads/3838678)
- Rewarding a random item for watching a video ad is non-compliant under the Roblox Advertising Standards — [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- `PolicyService` field `AreAdsAllowed`: when true, the player may see immersive ads — [PolicyService API reference](https://create.roblox.com/docs/reference/engine/classes/PolicyService.md)
- Ads Manager (buying ads): Sponsored Experience ads; search ads coming in late 2025; 1 Ad Credit = 263 Robux, down from 285. Roblox's lift studies report a typical advertised game seeing +24% plays and +16% playtime, at under $0.01 per player join — [DevForum: RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)

**Avatar items (UGC) sold in-experience**
- Commission split for avatar items bought inside an experience: creator 30%, game owner/affiliate 40%, Roblox 30%. On the Marketplace, creator share is progressive from 30% (at the price floor) to about 70% (at 5x the floor or more), with no affiliate share. Resale of a community Limited: reseller 50%, creator 10%, affiliate 10%, Roblox 30%. Upload fee: 80 Robux per standard asset (500 with an emissive mask). Publishing needs a refundable publishing advance. Publishing and keeping items on sale requires Roblox Plus or Premium 1000/2200 — [Creator Hub: Marketplace fees and commissions](https://create.roblox.com/docs/marketplace/marketplace-fees-and-commissions)
- Game owners also earn a commission when items are bought through the avatar inspect menu or avatar editor service in their game — [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)

**Commerce (physical goods)**
- Commerce APIs left closed beta in May 2025 with Shopify as the first partner. They are for U.S. users aged 13+ initially, and an Approved Merchandiser Program covers physical-plus-digital bundles — [Roblox Newsroom (May 2025)](https://about.roblox.com/newsroom/2025/05/roblox-launches-shopify-integration-amp-licensing-program); [TechCrunch](https://techcrunch.com/2025/05/15/roblox-now-lets-creators-sell-physical-products-within-their-experiences)
- Creator requirements: 18+, ID and email verified with 2FA, Shopify merchant, good standing. Pairing a digital benefit with a physical good needs at least 100K average DAU and 1M Robux in game earnings over the last 3 months (or $50K of ad spend for brands) — [DevForum: Expanding How Commerce Can Help You Earn](https://devforum.roblox.com/t/expanding-how-commerce-can-help-you-earn-and-grow-your-communities/3651181). `PolicyService.IsEligibleToPurchaseCommerceProduct` must be checked — [PolicyService](https://create.roblox.com/docs/reference/engine/classes/PolicyService)

**Managed Pricing (regional pricing + price optimization)**
- Regional pricing timeline:
  - In-experience items and passes: launched April 2025, opt-in — [Roblox Newsroom, April 2025](https://about.roblox.com/newsroom/2025/04/roblox-launches-regional-pricing-for-in-experience-items); [DevForum: Introducing Regional Pricing for Passes](https://devforum.roblox.com/t/introducing-regional-pricing-for-passes/3621382)
  - Avatar items: June 9, 2025 — [DevForum](https://devforum.roblox.com/t/regional-pricing-for-avatar-items/3676358)
  - Developer products: October 1, 2025 — [DevForum: Introducing Regional Pricing for Developer Products](https://devforum.roblox.com/t/introducing-regional-pricing-for-developer-products/3971235)
- How regional prices work: Roblox sets them from purchasing power, exchange rates, and local Roblox spend. They never exceed the default price and are never discounted more than 70%. VPN users or users whose location is uncertain see the default (highest) price. Games with trading or gifting should use the User Price Level API (returns 1–1000) to pair compatible users. For passes, Roblox reported paying-user increases of +22.4% in Brazil, +44.8% in the Philippines, and +13.8% in Mexico — [DevForum: Regional Pricing for Developer Products](https://devforum.roblox.com/t/introducing-regional-pricing-for-developer-products/3971235)
- Price optimization: Roblox A/B-tests prices on user subsets and applies new prices only if they raise total revenue. Tests run at least every 90 days. It supports passes and developer products, not subscriptions. Significant results usually need about 60,000 transactions in 30 days. Prices must be scripted dynamically (`GetProductInfo` / `GetDeveloperProductsAsync` on the client), and a Dynamic Price Check tool flags hard-coded prices — [Creator Hub: Price optimization](https://create.roblox.com/docs/production/monetization/price-optimization)

### Inferences
- For a small racing game, the realistic early stack is passes plus developer products plus Creator Rewards (automatic), with Rewarded Video once the game passes 2,000 monthly visitors, and Robux subscriptions as a "VIP racer" monthly offer. Commerce, price optimization (about 60K transactions/month), and Audience Expansion (100 DAU average) only make sense later.
- The Plus signup API (up to 750 Robux per subscriber) and paid private servers (paid out by Roblox for Plus subscribers) are low-effort additions worth wiring in early.
- Dynamic pricing via `GetProductInfo` is now effectively mandatory: regional pricing, price optimization, Plus discounts, and Roblox-funded discounts all depend on it. Hard-coded Robux prices in the shop UI will show wrong prices.

### Gaps
- Could not fetch the current paid-access tier table. The "up to 90%" claim on the Earn page is unexplained.
- No official per-impression or CPM payout rate for Rewarded Video or immersive ads. Roblox publishes only forecasts and anecdotes.
- The details of the Transfers API (June 2026) were not read.

## 2. Revenue share percentages and DevEx exchange rate (with 2025–2026 changes)

### Takeaway
Most in-game Robux sales (passes, developer products, Robux subscriptions, private servers) give the creator 70% as Earned Robux. Since September 5, 2025, DevEx pays $0.0038 per Earned Robux (previously $0.0035). Since June 8, 2026, spend from age-checked U.S. adults (18+) in eligible R15 games earns a 42% higher rate, which Tubefilter calculates at about $0.005396 per Robux.

### Cited Findings
- 70% to the creator for developer products, in-game items, and developer subscriptions; 70% for avatar items sold in-game (where the creator also owns the game) — [Earn on Roblox](https://create.roblox.com/docs/production/earn-on-roblox)
- Robux subscriptions pay 70%. Local-currency subscriptions pay 70% in month one, then 100% — [Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- Avatar items bought in-experience: creator 30%, game owner 40%, Roblox 30% — [Marketplace fees and commissions](https://create.roblox.com/docs/marketplace/marketplace-fees-and-commissions)
- **DevEx rate:** for Robux earned from 10 AM PT on September 5, 2025, the rate is $0.0038 per Earned Robux, up from $0.0035. Robux earned earlier still cash out at $0.0035. Roblox called this an "8.5%" increase. Developers noted the exact figure is about 8.57% — [DevForum: Increasing DevEx — Creators Will Now Earn 8.5% More](https://devforum.roblox.com/t/increasing-devex-%E2%80%94-creators-will-now-earn-85-more/3920159); [DevForum: Incorrect DevEx Rate Percentage](https://devforum.roblox.com/t/incorrect-devex-rate-percentage-update-85-claim-is-not-accurate-%F0%9F%A5%80%E2%98%A0%EF%B8%8F/3920224); [PocketGamer.biz](https://www.pocketgamer.biz/roblox-creators-will-now-earn-85-more-from-developer-exchange)
- Some creators report post-September 2025 game-pass earnings still cashing out at $0.0035 — [DevForum: DevEx rate mismatch](https://devforum.roblox.com/t/devex-rate-mismatch-for-post%E2%80%93sept-2025-gamepass-earnings-still-using-00035/4667197)
- **DevEx eligibility:** 13+, at least 30,000 Earned Robux. Example: 10,000 Robux = $38. More than 35,000 creators are in DevEx. The median DevEx creator received $1,550 in the 12 months ending December 31, 2025. The top 1,000 creators averaged $1.3M in 2025, up 50% year on year — [Earn on Roblox](https://create.roblox.com/docs/production/earn-on-roblox)
- **42% uplift for adult U.S. spend (announced April 30, 2026; effective June 8, 2026):** applies to spend from age-checked U.S. players 18+ in "eligible games" (high-fidelity, R15 avatars). It covers game passes, Robux subscriptions, select in-game items, and private servers. Creators earned more than $1.5B through DevEx in 2025. Roblox says its U.S. 18–34 cohort grows more than 50% year on year and monetizes 50% higher than under-18s. Discovery will prioritize long-term retention, with a new "Standout Games" section on Home — [Roblox Newsroom (Apr 30, 2026)](https://about.roblox.com/newsroom/2026/04/roblox-fuels-high-fidelity-games-over-18-players-increases-qualifying-devex-rate-42)
- Tubefilter calculates the uplifted rate as $0.0038 → $0.005396 per Robux — [Tubefilter (May 1, 2026)](https://www.tubefilter.com/2026/05/01/roblox-hikes-developer-earnings-by-42-but-only-if-they-make-games-aimed-at-adults/)
- Creator Rewards: 5 Robux per qualifying Active Spender per day; Audience Expansion pays 35% of the first $100 — [Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md)
- Ad Credits fell from 285 to 263 Robux each, a change Roblox tied to the DevEx increase — [DevForum: RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106)

### Inferences
- Worked example: a 100-Robux pass nets the creator 70 Earned Robux, which is about $0.27 at $0.0038 per Robux. Players pay roughly $1.0–1.25 for 100 Robux depending on the bundle (not verified in this research), so the creator's share of consumer dollars is roughly 20–25%.
- The 42% uplift targets adult-oriented, R15, high-fidelity games. A stylized kart game aimed at kids will mostly not benefit.

### Gaps
- No official list of which "select in-game items" qualify for the 42% uplift, and no exact definition of an "eligible game" beyond R15.
- Did not verify current Robux retail bundle prices.

## 3. Benchmarks (conversion, ARPDAU/ARPPU, revenue mix, best-selling items and price points)

### Takeaway
Roblox publishes no absolute benchmark values publicly. The Creator Hub analytics dashboard shows 50th–90th percentile benchmarks against similar games (100+ DAU required). The best public data is GameAnalytics' 2025 report: median payer ARPPU is about $0.72 per paying user per day, and ARPPU and retention rise steeply with session length. Price-point advice comes mostly from third-party blogs and is inconsistent.

### Cited Findings
- **Metric definitions:** conversion rate = paying DAU / DAU; ARPDAU = payer conversion × ARPPU. The analytics dashboard benchmarks conversion, ARPPU, and ARPDAU against similar experiences in a 50th–90th percentile band, which needs 100+ DAU — [Creator Hub: Monetization analytics](https://create.roblox.com/docs/production/analytics/monetization)
- A developer reports conversion and ARPDAU falling as the game grew, attributed to new players not spending yet. This is anecdotal — [DevForum: Payer Conversion Rate and ARPDAU decreasing](https://devforum.roblox.com/t/payer-conversion-rate-and-arpdau-decreasing-as-game-gains-more-popularity/3898921)
- **GameAnalytics 2025 Roblox report** (platform data Jan 2023–Jul 2025; game benchmarks for 2025; thousands of games with 1M+ MAU, covering about 47% of engagement):
  - Platform ARPPU per paying user per day: 25th percentile $0.13, median $0.72, 75th $3.00, 90th $9.91, 95th $20.65 (the 95th was $15.23 in 2023).
  - Game-level medians by session length:
    - 0–3 min sessions: D1 4.31%, D7 0.41%, D30 0.13%, ARPPU $0.48.
    - 13–18 min: D1 10.24%, D7 1.20%, ARPPU $1.21.
    - 25+ min: D1 10.76%, D7 1.82%, D30 0.50%, ARPPU $2.12, average transaction $1.29.
  - Source: [GameAnalytics 2025 Roblox Report](https://www.gameanalytics.com/cn/reports/2025-roblox-report)
- **Platform (Q3 2026, reported October 29, 2026):** bookings $1.697B (−12% YoY), DAU 138M (−9% YoY), average bookings per DAU $12.29 (−3%), average monthly unique payers 30.3M (−16%) — [Gaming.net](https://gaming.net/roblox-q3-revenue-rises-16-as-bookings-fall-12-to-1-7-billion); [GamesBeat](https://gamesbeat.com/roblox-grows-revenues-in-q3-by-16-but-stock-falls-in-after-hours-trading/); [Gaming Amigos](https://www.gamingamigos.com/post/roblox-q3-2026). The per-DAU and payer figures come from a single secondary source. Hours engaged conflict: about 29B per Quartr vs about 34B per GamesBeat.
- **Rewarded Video:** Roblox expected it to reach "up to 3% of your earnings" in the first months. Its long-term goal is +5–10% revenue for most creators from ad products. Brookhaven earns "five figures monthly". Easy Glass Bridge reported +40% earnings — [DevForum: More Creators Can Now Use Rewarded Video Ads](https://devforum.roblox.com/t/more-creators-can-now-use-rewarded-video-ads/3838678); [DevForum: RDC Recap](https://devforum.roblox.com/t/ads-for-creators-rdc-recap-and-what%E2%80%99s-next/3929106). One developer reported only 171 Robux after 600 rewards in a month — [DevForum thread](https://devforum.roblox.com/t/more-creators-can-now-use-rewarded-video-ads/3838678/80?page=4)
- **Price points (third-party, low reliability, conflicting):**
  - The top-20 games by CCU all have at least one pass, with median pass prices around 800–1,200 Robux. Adopt Me!/Blox Fruits passes run 800–2,000 Robux — [RoWatcher](https://rowatcher.com/news/are-roblox-gamepasses-worth-it-a-real-value-breakdown)
  - Volume "sweet spot" of 49–199 Robux — [creation.dev](https://www.creation.dev/learn/how-to-price-game-passes-roblox)
  - 50–100 Robux for impulse buys and 500–1,500 for premium VIP passes; conversion reportedly drops sharply between 400 and 600 Robux — [RoLearn](https://rolearn.dev/insights/gamepass-pricing-ladder); [RoWatcher](https://rowatcher.com/news/why-your-roblox-game-pass-pricing-is-backwards)
  - Category ranges: small cosmetics 25–75, utility 49–149, multipliers 99–249 Robux — [RoLearn guide](https://rolearn.dev/guidance/roblox-gamepass-pricing-strategy-guide)
  - Claim that games with 5+ passes earn 2.3x more. Method unverified — [RoWatcher](https://rowatcher.com/news/roblox-monetization-strategies-that-actually-work-in-2026)
- Roblox's own guidance on audiences: "tourists" (value variety and immediate-effect items) versus "locals" (value long-term benefits such as battle passes). It recommends combining limited-time content with trading, and updating weekly (at least monthly) with one theme per update — [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)

### Inferences
- Session length is the strongest public predictor of both retention and ARPPU. In a racing game, a race loop that chains several races (cups, sessions) into 20+ minutes matters more than any single price.
- Because the median payer spends under $1 per day, a ladder of cheap impulse items (about 25–149 Robux) plus a few premium items (about 400–1,000 Robux) for the top 5–10% fits the data. Treat exact thresholds as hypotheses to A/B test with price optimization.

### Gaps
- No reliable public data on revenue split between passes, developer products, and subscriptions.
- No genre-specific benchmarks for racing or vehicle games.
- No public absolute payer-conversion benchmark. The dashboard shows it only per game.
- No reliable current list of top-grossing item types. The Naavik data is from a 2021–2022 leak and is outdated.

## 4. Policies: paid random items, PolicyService, age, content ratings and discovery, misleading purchases, rewarded ads, trading, gifting

### Takeaway
A random "Draw Part" bought directly or indirectly with Robux is a paid random item. It must show every outcome with exact odds (summing to 100%), be gated per player with `PolicyService:GetPolicyInfoForPlayerAsync().ArePaidRandomItemsRestricted` (with a compliant alternative), and be disclosed in the Maturity & Compliance Questionnaire. Trading of paid items must respect `IsPaidItemTradingAllowed`. In 2026, age-checked account tiers (Kids 5–8, Select 9–15, Roblox 16+) and a new publishing and evaluation process decide whether a game can reach under-16 players at all. That is the biggest discovery factor for a kids' kart game.

### Cited Findings

**Paid random items (loot boxes)**
- Scope: random items bought directly or indirectly with Robux, including via paid in-game currency, keys, re-roll tokens, or spin tickets. Covers capsule, enhancement, combination, and probability-modifier items. Shop refreshes count as paid random items. Free random rewards earned by actions without Robux or paid currency don't need odds disclosure — [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- Odds disclosure:
  - Show "all possible outcomes and the actual numerical odds", as percentages summing to exactly 100%. Long decimals may be rounded to at least four places past the first non-zero digit, with a disclaimer.
  - Large lists may sit behind a clickable "Info"/"Details" button. A standalone (i) icon is not enough. Items with identical odds may share one statement.
  - When one-time outcomes run out, update that user's odds. Odds boosters must be explained before purchase and shown dynamically while active.
  - Pity systems must show updated odds before each purchase, or disclose the purchase count that triggers the change.
  - Source: [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- `ArePaidRandomItemsRestricted` = true means the player cannot interact with paid random generators, whether via Robux or currency bought with Robux. The creator must apply one of these treatments:
  - Offer an unpaid, earnable path.
  - Use a predetermined non-random order disclosed before purchase.
  - Offer direct purchase of specific outcomes priced at expected value.
  - Hide or remove the item.
  - Block the purchase with an error message.
  - Move the user away from the area.
  - Source: [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- `IsPaidItemTradingAllowed`: if false, the game must not allow trading of paid random outcomes or other paid items — [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items); [PolicyService API reference](https://create.roblox.com/docs/reference/engine/classes/PolicyService.md)
- Non-compliant examples:
  - Random items as rewards for watching video ads.
  - Selling an item that gives zero benefit, such as a skin for an unowned weapon.
  - A deterministic sequence that ends in a "free" random item, which still counts as paid random.
  - Source: [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- Compliant examples:
  - A direct-purchase shop instead of a prize wheel.
  - Free mystery eggs at gameplay milestones.
  - A fixed reward sequence disclosed before purchase.
  - Source: [Creator Hub: Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- Paid random items must be declared in the Maturity & Compliance Questionnaire — [Creator Hub: Paid random items (search summary)](https://create.roblox.com/docs/production/monetization/paid-random-items.md)
- Passes and developer products used as randomized rewards must follow the randomized virtual items policy. Promoted passes cannot grant paid random items — [Passes](https://create.roblox.com/docs/production/monetization/game-passes); [Developer products](https://create.roblox.com/docs/production/monetization/developer-products)

**PolicyService fields**
- `GetPolicyInfoForPlayerAsync` returns policy info based on geolocation, age group, and platform. It yields, so wrap it in `pcall` — [PolicyService](https://create.roblox.com/docs/reference/engine/classes/PolicyService)
- Fields:
  - `ArePaidRandomItemsRestricted`
  - `IsPaidItemTradingAllowed`
  - `AreAdsAllowed` (immersive ads)
  - `IsEligibleToPurchaseCommerceProduct`
  - `IsSubjectToChinaPolicies`
  - `AllowedExternalLinkReferences`: an array of permitted social link references. A newer docs entry calls it a legacy field that always returns an empty array, while forum users report non-empty results. This is a conflict.
  - Sources: [PolicyService API reference](https://create.roblox.com/docs/reference/engine/classes/PolicyService.md); [DevForum: Discord links & PolicyService](https://devforum.roblox.com/t/discord-or-social-links-in-game-policyservice/3139899)
- Roblox says PolicyService governs subscriptions, commerce products, paid random items, paid item trading, and immersive ads. It tells creators to block paid random items for ineligible users — [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)

**Age tiers, content ratings, publishing and discovery (2026)**
- Account tiers: Roblox Kids (ages 5–8), Roblox Select (9–15; self-declared 9+ users sit here until age-checked), and Roblox (age-checked 16+). Kids see only games rated Minimal or Mild. Select sees Minimal, Mild, or Moderate (9+). Restricted (18+) is limited to 18+ users — [Creator Hub: Roblox Kids and Select](https://create.roblox.com/docs/production/publishing/kids-and-select)
- Users who haven't completed an age check are limited to Minimal/Mild games, with no communication — [DevForum: AMA Publishing Requirements + Kids & Select](https://devforum.roblox.com/t/ama-publishing-requirements-roblox-kids-select/4580953)
- **Requirements to reach Kids/Select:**
  - Age-checked creator account in good standing, verified by facial age estimation (under 18) or government ID (18+).
  - 2FA.
  - Minimal, Mild, or Moderate (9+) rating from the questionnaire.
  - A one-time refundable per-game fee, or 2 consecutive months of Plus/Premium.
  - Passing the evaluation: first available only to age-checked 16+ users, then 100 unique plays from "highly engaged" age-checked players within 60 days, plus a safety review.
  - The fee is refunded 90 days after eligibility.
  - Sources: [Creator Hub: Kids and Select](https://create.roblox.com/docs/production/publishing/kids-and-select); [DevForum: New Publishing Requirements & Evaluation Process](https://devforum.roblox.com/t/new-publishing-requirements-evaluation-process-for-games/4573166)
- The DevForum announcement gives the fee as 1,000 Robux per game — [DevForum: New Publishing Requirements](https://devforum.roblox.com/t/new-publishing-requirements-evaluation-process-for-games/4573166). The docs don't state an amount.
- Expedited review fee: 50,000 Robux per game (refundable) per the docs — [Creator Hub: Kids and Select](https://create.roblox.com/docs/production/publishing/kids-and-select). A July 2026 DevForum update says 100,000 Robux — [DevForum: Kids and Select Global Launch](https://devforum.roblox.com/t/roblox-kids-and-select-global-launch-upcoming-updates-to-eligibility-ads-manager-and-expedited-review/4685717). This is a conflict.
- Global rollout began May 19, 2026, in NZ, the Netherlands, Australia, and Indonesia — [DevForum: Kids and Select Global Launch](https://devforum.roblox.com/t/roblox-kids-and-select-global-launch-upcoming-updates-to-eligibility-ads-manager-and-expedited-review/4685717)
- **October 12, 2026 changes ("A Simpler Path to Publish"):**
  - Games without age-restricted content can publish to 16+ in most regions by answering one confirmation question, labeled "Content May Vary". The full questionnaire is still required for Kids/Select, restricted content, and some regions.
  - The highly-engaged-player threshold for Kids/Select was cut from 250 to 100 from November 19, 2026, with hourly updates.
  - "Playtest" replaces the Private/Limited settings.
  - Up to 10 early testers can be invited.
  - Source: [DevForum: A Simpler Path to Publish](https://devforum.roblox.com/t/a-simpler-path-to-publish-plus-invite-early-testers/4930524)
- A publishing fee waiver was extended to December 19, 2026. After that, a new Kids & Select game requires the refundable fee or another eligible requirement — [DevForum: Introducing Roblox Plus (thread updates)](https://devforum.roblox.com/t/introducing-roblox-plus/4567894)

**Misleading purchases and dark patterns (official)**
- Products must be presented "transparent, honest, and user-friendly". Discounts must be genuine and fair. Never mislead, confuse, or pressure users. Not recommended:
  - Permanent "sales".
  - Very short discounts that pressure quick buys.
  - False scarcity ("almost sold out").
  - Countdown timers that are inaccurate or reset automatically.
  - Pushy language, especially toward minors (use "View Item", not "GET IT NOW").
  - Appointment mechanics and timers that can be skipped for money.
  - Source: [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)
- Subscription rules: benefits must be identical across platforms and honored for the full term. No directing users to buy off-platform. No extra tasks (such as social posts) after payment; battle passes are exempt — [Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)

**Rewarded ads rules**
- Viewers must be 13+ in supported markets. The reward must be a developer product, never Robux, and never a random item — [DevForum: Rewarded Video for all ads-eligible creators](https://devforum.roblox.com/t/rewarded-video-ads-are-now-available-to-all-ads-eligible-creators/4063278); [Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)

**Trading and gifting**
- Paid-item trading is gated by `IsPaidItemTradingAllowed` — [Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- Tradeable items should be developer products, not passes — [Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- With regional pricing, trading/gifting should use the User Price Level API (1–1000) — [DevForum: Regional Pricing for Developer Products](https://devforum.roblox.com/t/introducing-regional-pricing-for-developer-products/3971235)
- There is no native "gift a pass" API. Community gifting systems pair each pass with a gifting developer product — [DevForum tutorial: Gifting Gamepass System](https://devforum.roblox.com/t/tutorial-gifting-gamepass-system-regional-gifts/4061637). Gift flows should check the recipient's `Owned` status with `GetPassOwnershipAsync`, so players in a trial can still receive a gift — [Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- Robux transfers (free with Plus) require parental approval for users under 18, and transferred Robux cannot be DevEx'd — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894)

### Inferences
- "Draw Part" design options, in order of compliance burden:
  1. Fully disclosed odds UI (summing to 100%) plus PolicyService gating, with a fallback in restricted regions: direct-buy parts at expected-value price, or a disclosed fixed sequence.
  2. Make Draw Part earnable only with free currency, with paid items limited to direct purchases. No odds UI is legally required then, though showing odds still builds trust.
- Any Robux path into the draw, including "buy coins, spend coins on draws", triggers the policy. The same applies to merge if merging is random.
- To reach Kids/Select (most of a kart racer's natural audience), rate the game Minimal/Mild, pay the refundable fee (or hold 2 months of Plus), and get 100 highly engaged age-checked 16+ players within 60 days. Until then the game is effectively visible only to age-checked 16+ users.

### Gaps
- No official documentation found on monetization restrictions specific to Kids accounts (for example, whether under-9s are blocked from paid random items or ads beyond the under-13 ad rule).
- The current official fee amount for Kids/Select publishing (1,000 Robux per DevForum) and the expedited review fee (50K vs 100K) conflict and need checking in Creator Hub.
- No penalty schedule found for paid-random-item violations.

## 5. Battle pass / season pass implementations on Roblox

### Takeaway
Roblox's own docs name battle passes as a typical pass use case and as the kind of long-term value "locals" respond to. There is no dedicated official battle-pass API or guide. Common practice is a pass (or a Robux subscription) for the premium track, plus developer products for tier skips or XP boosts.

### Cited Findings
- Passes are useful for "VIP passes, content bundles, or battle passes"; developer products are repeatable purchases — [Creator Hub: Monetization (search summary)](https://create.roblox.com/docs/production/monetization.md)
- "Locals" value long-term benefits such as battle passes. Limited-time content works well combined with trading. Update weekly, or at least monthly, with one theme — [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)
- Subscriptions may not require extra tasks after payment, but battle passes are explicitly exempt from that rule. Subscription prices change at most once every 60 days, and mutually exclusive tiers are not supported — [Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- If a battle pass includes randomized rewards, the randomized items policy and odds disclosure apply — [Creator Hub: Monetization (search summary)](https://create.roblox.com/docs/production/monetization.md); [Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- A pass is a one-time purchase per pass ID, so seasonal passes need a new pass per season (or a developer product with ownership saved in DataStore). Pass ownership should be checked live, not cached — [Passes](https://create.roblox.com/docs/production/monetization/game-passes)
- Pass free trials (from December 2, 2026) could let players try a premium track for one session — [Passes](https://create.roblox.com/docs/production/monetization/game-passes)

### Inferences
- For a racing game: a seasonal "Racing Pass" as a pass (or a developer product saved to DataStore), priced in the mid-ladder (about 400–800 Robux, a hypothesis to test), with a free and a premium track of deterministic, displayed rewards (no random draws in premium rewards, to avoid policy burden). Add a developer product for "+1 tier" skips and a Robux subscription ("Pit Crew VIP") for daily currency. Seasons of 4–8 weeks would align with Roblox's update-cadence advice.
- A random reward inside a paid pass track would need odds and PolicyService gating, so deterministic rewards are simpler.

### Gaps
- No official or credible third-party data on battle-pass conversion or revenue share on Roblox.
- No official guide on whether a pass or a subscription performs better for seasonal passes.

## 6. Pitfalls that get experiences moderated or reduce revenue

### Takeaway
The biggest risks are:
- Undisclosed or ungated paid random items.
- Broken ProcessReceipt handling, which loses external sales eligibility and causes lost purchases.
- Hard-coded prices, which break regional pricing, optimization, and Plus discounts.
- Dark-pattern urgency aimed at minors.
- Engagement or affiliate manipulation in Creator Rewards.
- Failing the 2026 publishing and evaluation flow, which keeps the game away from under-16 players.

### Cited Findings
- Paid random items without full odds disclosure or PolicyService gating, random rewards for ads, and zero-benefit items are non-compliant — [Paid random items](https://create.roblox.com/docs/production/monetization/paid-random-items)
- An incorrect ProcessReceipt loses external (homepage and search) sale eligibility. `PromptProductPurchaseFinished` must not be used to grant items. Roblox keeps no purchase history for you — [Developer products](https://create.roblox.com/docs/production/monetization/developer-products)
- Hard-coded prices cannot be optimized or regionally priced. Use `GetProductInfo` / `GetDeveloperProductsAsync` on the client and the Dynamic Price Check tool — [Price optimization](https://create.roblox.com/docs/production/monetization/price-optimization); [DevForum: Regional Pricing for Developer Products](https://devforum.roblox.com/t/introducing-regional-pricing-for-developer-products/3971235). Plus discounts also need dynamic prices — [DevForum: Introducing Roblox Plus](https://devforum.roblox.com/t/introducing-roblox-plus/4567894)
- Fake scarcity, resetting timers, permanent sales, and pushy language toward minors are named as not allowed or not recommended. Users may downvote games whose monetization they dislike — [Creator Hub: Monetization](https://create.roblox.com/docs/production/monetization)
- Creator Rewards abuse:
  - Bots and automation.
  - Teleport manipulation.
  - Encouraging alt accounts.
  - Impersonation.
  - Disproportionate chargebacks.
  - Penalties are forfeiture, removal, or termination.
  - Source: [Creator Rewards](https://create.roblox.com/docs/en-us/creator-rewards.md)
- Subscription pitfalls: revoking benefits mid-term, platform-dependent benefits, and directing users off-platform to buy are prohibited — [Subscriptions](https://create.roblox.com/docs/production/monetization/subscriptions)
- Discovery pitfalls: an unrated game, or one without Kids/Select eligibility, reaches only age-checked 16+ users. Kids see only Minimal/Mild games. Unchecked users see only Minimal/Mild games — [Kids and Select](https://create.roblox.com/docs/production/publishing/kids-and-select); [DevForum AMA](https://devforum.roblox.com/t/ama-publishing-requirements-roblox-kids-select/4580953). Discovery now prioritizes long-term retention ("Standout Games" on Home) — [Roblox Newsroom (Apr 30, 2026)](https://about.roblox.com/newsroom/2026/04/roblox-fuels-high-fidelity-games-over-18-players-increases-qualifying-devex-rate-42)
- Ad pitfalls: low ad earnings usually mean too few impressions per ads-eligible DAU (check Impressions / eDAU). Under-13 users never see ads, so ad revenue scales only with the 13+ audience — [DevForum: Rewarded Video for all ads-eligible creators](https://devforum.roblox.com/t/rewarded-video-ads-are-now-available-to-all-ads-eligible-creators/4063278)
- Private server price changes cancel all existing subscriptions — [Private servers](https://create.roblox.com/docs/production/monetization/private-servers)
- One developer, unverified, claims a 45% drop in private-server sales after Plus made private servers free for subscribers — [DevForum: Roblox-Provided Discounts](https://devforum.roblox.com/t/roblox-provided-discounts-on-in-game-items/4861443)
- Cross-game pass and developer product sales stopped working from May 30, 2026, so donation or cross-game shop setups break unless moved to the Transfers API — [Developer products](https://create.roblox.com/docs/production/monetization/developer-products)

### Inferences
- Checklist for the kart game:
  - Server-side idempotent ProcessReceipt with DataStore purchase log.
  - All prices fetched via `MarketplaceService`.
  - Draw Part odds panel plus PolicyService gating with a direct-buy fallback.
  - Trading of drawn parts (if added) gated by `IsPaidItemTradingAllowed` and User Price Level.
  - Gentle shop copy.
  - Content rating Minimal/Mild (cartoon racing, items such as rockets and oil slicks without gore).
  - Kids/Select fee paid early so the evaluation clock (100 engaged players within 60 days) starts.
  - Rewarded Video placements (for example "double race coins" or "free re-spin of the daily wheel" with a deterministic reward) only for 13+ users.
  - `PromptRobloxSubscriptionPurchase` for Plus signups.
  - Share-link invites to collect Audience Expansion rewards.

### Gaps
- No public data on how often games are moderated for monetization violations, or on typical penalties.
- Whether combat-style kart items (rockets, "kills"/eliminations) push a game's rating above Mild was not researched. Check the Content Ratings questionnaire wording directly.
