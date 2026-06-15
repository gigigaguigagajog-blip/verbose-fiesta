--!strict

-- Define a strict type for our items
type Item = {
    Name: string,
    Rarity: "Common" | "Rare" | "Legendary"
}

-- Create a table containing our loot pool
local lootTable: {Item} = {
    {Name = "Rusty Sword", Rarity = "Common"},
    {Name = "Iron Shield", Rarity = "Common"},
    {Name = "Phoenix Wand", Rarity = "Rare"},
    {Name = "Starfury Blade", Rarity = "Legendary"}
}

-- Function to pick a random item from the pool
local function getRandomItem(items: {Item}): Item
    local rng = Random.new()
    local randomIndex = rng:NextInteger(1, #items)
    return items[randomIndex]
end

-- Execute and print the result
local chosenItem = getRandomItem(lootTable)
print("You obtained: " .. chosenItem.Name .. " [" .. chosenItem.Rarity .. "]")

