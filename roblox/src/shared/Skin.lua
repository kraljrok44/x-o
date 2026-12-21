--!nocheck
-- Character skin: indices into fixed palettes, so the server can validate anything a client sends.
local Skin = {}

Skin.TONES = { "#f8d9b8", "#eab98b", "#cf9565", "#a86b43", "#7a4a2d", "#4f2f1d" }
Skin.HAIR = { "#1b1512", "#4a2e1a", "#8a5a2b", "#d6a84a", "#c24a2c", "#d8d8d8", "#3a6ee8", "#d84aa8" }
Skin.CLOTHES = { "#d94040", "#e8892a", "#e8c92a", "#4aa84a", "#2aa6b8", "#3a6ee8", "#8a3ad8", "#e060b0", "#f2f2f2", "#2c2c34", "#7a5230", "#7ac8e8" }
Skin.HAIR_STYLES = { "None", "Short", "Long", "Spiky" }
Skin.HATS = { "None", "Cap", "Beanie", "Crown", "Top hat" }

Skin.DEFAULT = { tone = 2, hairStyle = 2, hairColor = 2, shirt = 5, pants = 6, shoes = 10, hat = 1, hatColor = 1, cape = false, capeColor = 1 }

-- all indices are 1-based here (Lua tables)
local COUNTS = {
	tone = #Skin.TONES, hairStyle = #Skin.HAIR_STYLES, hairColor = #Skin.HAIR, shirt = #Skin.CLOTHES,
	pants = #Skin.CLOTHES, shoes = #Skin.CLOTHES, hat = #Skin.HATS, hatColor = #Skin.CLOTHES, capeColor = #Skin.CLOTHES,
}

--- Any input (even hostile) becomes a valid skin.
function Skin.clean(input)
	local out = {}
	local src = if type(input) == "table" then input else {}
	for key, n in pairs(COUNTS) do
		local v = src[key]
		if type(v) ~= "number" or v ~= v then
			v = Skin.DEFAULT[key]
		end
		out[key] = math.clamp(math.floor(v), 1, n)
	end
	out.cape = src.cape == true
	return out
end

function Skin.color(palette, index)
	return Color3.fromHex(palette[index])
end

return Skin
