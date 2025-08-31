-- Finer control of each route. Requires the existence of a corresponding setting. If you are adding mod compatability, you want to add a line here for each route.
data.raw["space-connection"]["nauvis-vulcanus"]["length"] = math.min(settings.startup["nauvis-vulcanus"].value, 4294967295)
data.raw["space-connection"]["nauvis-gleba"]["length"] = math.min(settings.startup["nauvis-gleba"].value, 4294967295)
data.raw["space-connection"]["nauvis-fulgora"]["length"] = math.min(settings.startup["nauvis-fulgora"].value, 4294967295)
data.raw["space-connection"]["vulcanus-gleba"]["length"] = math.min(settings.startup["vulcanus-gleba"].value, 4294967295)
data.raw["space-connection"]["gleba-fulgora"]["length"] = math.min(settings.startup["gleba-fulgora"].value, 4294967295)
data.raw["space-connection"]["gleba-aquilo"]["length"] = math.min(settings.startup["gleba-aquilo"].value, 4294967295)
data.raw["space-connection"]["fulgora-aquilo"]["length"] = math.min(settings.startup["fulgora-aquilo"].value, 4294967295)
data.raw["space-connection"]["aquilo-solar-system-edge"]["length"] = math.min(settings.startup["aquilo-solar-system-edge"].value, 4294967295)
data.raw["space-connection"]["solar-system-edge-shattered-planet"]["length"] = math.min(settings.startup["solar-system-edge-shattered-planet"].value, 4294967295)

-- Global scale (good for modded planets)
for _, route in pairs(data.raw["space-connection"]) do
    data.raw["space-connection"][route.name]["length"] = math.min(settings.startup["global-scale"].value * data.raw["space-connection"][route.name]["length"], 4294967295)
end