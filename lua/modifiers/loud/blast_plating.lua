-- Blast Plating (loud modifier) -- Bulldozers take 50% reduced explosive damage.
-- Host-only (apply_modifiers); custom class defined when vanilla modifier file loads.
-- Vanilla ModifierExplosionImmunity returns 0 (full immunity) and stays untouched for vanilla Crime Spree.
if not (_G.CSR and _G.CSR.register_modifier) then
	return
end

local BLAST_PLATING_DAMAGE_MUL = 0.5

_G.CSR.register_modifier({
	id = "explosion_immunity",
	category = "loud",
	loc = "csr_modifier_explosion_immunity",
	icon = "crime_spree_dozer_explosion",
	class = "ModifierCSRBlastPlating",
	data = {},

	hooks = {
		-- Define the custom class after vanilla modifier file loads (BaseModifier exists).
		["lib/modifiers/modifierexplosionimmunity"] = function()
			if _G.ModifierCSRBlastPlating then
				return
			end
			ModifierCSRBlastPlating = class(BaseModifier)
			ModifierCSRBlastPlating._type = "ModifierCSRBlastPlating"
			ModifierCSRBlastPlating.name_id = "none"

			function ModifierCSRBlastPlating:modify_value(id, value, unit)
				if id == "CopDamage:DamageExplosion" then
					local base_ext = unit:base()
					if base_ext and base_ext.has_tag and base_ext:has_tag("tank") then
						return value * BLAST_PLATING_DAMAGE_MUL
					end
				end
				return value
			end
		end,
	},
})
