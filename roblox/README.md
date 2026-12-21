# FPS Surf – Roblox

Ena mapa, surf gibanje (Source-style), čas teka, skin (barve, lasje, klobuk, plašč).
Mapo zgradi skripta ob zagonu (ni potrebna nobena ročna gradnja).

## Namestitev (Rojo)
1. Namesti Roblox Studio in Rojo (rojo.space; v Studiu še Rojo plugin).
2. V tej mapi: `rojo serve`, v Studiu: Plugins → Rojo → Connect.
3. Pritisni Play. Gibanje: W/A/S/D, miška, Space, R = restart, K = skin.

## Namestitev brez Roja (copy-paste)
V Studiu naredi in prilepi vsebino datotek:
- `ReplicatedStorage` → Folder `Shared` → ModuleScript `Movement`, `Course`, `Skin` (src/shared)
- `ServerScriptService` → Script `Game` (Game.server.lua), ModuleScript `BuildCourse`, `SkinApply` (v isti mapi kot Game; `script.Parent` mora biti skupni starš)
- `StarterPlayerScripts` → LocalScript `Controller`, `Hud`, `SkinUI`

## Objava
1. File → Publish to Roblox. 2. Game Settings → Security: vklopi *Enable Studio Access to API Services* (shranjevanje skina/časa).
3. Creator Hub: ikona, thumbnail, opis, izpolni vprašalnik za starost, nastavi Public.

## Test brez Studia
`LUAU=/pot/do/luau bash tools/run-luau-tests.sh` požene Movement.lua z botom (cilj v ~65 s).
`node tools/check-course.mjs` preveri progo z izvirno JS simulacijo.
