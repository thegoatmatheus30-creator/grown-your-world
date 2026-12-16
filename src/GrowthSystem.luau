-- Grown Your World
-- Reusable Plant Growth System
-- Licensed under the MIT License

local GrowthSystem = {}

function GrowthSystem.new(growthTime, maxStages)
    assert(growthTime > 0, "Growth time must be positive")
    assert(maxStages >= 2 and maxStages % 1 == 0,
        "At least two integer stages are required")

    return {
        plantedAt = os.time(),
        growthTime = growthTime,
        maxStages = maxStages,
        waterLevel = 0
    }
end

function GrowthSystem.GetProgress(plant)
    local elapsed = os.time() - plant.plantedAt
    return math.clamp(elapsed / plant.growthTime, 0, 1)
end

function GrowthSystem.GetStage(plant)
    local progress = GrowthSystem.GetProgress(plant)
    return math.floor(progress * (plant.maxStages - 1)) + 1
end

function GrowthSystem.Water(plant, amount)
    assert(amount > 0, "Water amount must be positive")
    plant.waterLevel = math.clamp(
        plant.waterLevel + amount, 0, 100
    )
    return plant.waterLevel
end

function GrowthSystem.IsReady(plant)
    return GrowthSystem.GetProgress(plant) >= 1
end

function GrowthSystem.Harvest(plant)
    if not GrowthSystem.IsReady(plant) then
        return false, "Plant is not ready"
    end

    plant.plantedAt = os.time()
    plant.waterLevel = 0

    return true, "Harvest successful"
end

return GrowthSystem
