# Spawns a mannequin with the given player skin at the executor's location.
# Usage: /function skiny:spawn {file:"skin_name"}
# The macro argument is substituted as raw text, so $(file) expands to
# the unquoted name (e.g. skin_name) inside the NBT.
$summon minecraft:mannequin ~ ~ ~ {profile:{name:$(file)},NoAI:1b,PersistenceRequired:1b,CustomName:'{"text":"Mannequin: $(file)","color":"gold"}'}
