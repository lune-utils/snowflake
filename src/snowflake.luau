local BigInt = require("@packages/bigint")
local Symbol = require("@packages/symbol")
local EpochSymbol = Symbol("@discordluau/snowflake.epoch")

local Snowflake = {}

Snowflake.Interface = {}
Snowflake.Prototype = {}

Snowflake.Prototype.__type = "Snowflake"

--[=[
	@within Snowflake

	Returns the timestamp of the snowflake
]=]
function Snowflake.Prototype.timestampFrom(self: Snowflake, id: string | number)
	local idVal = BigInt.new(id)
	local Result = (idVal / (2 ^ 22)):ToNumber()
	local result = (Result + (self :: any)[EpochSymbol]):ToNumber()
	return result
end

--[=[
	@within Snowflake

	Creates a new snowflake
]=]
function Snowflake.Interface.new(snowflake: string)
	return setmetatable({
		[EpochSymbol] = BigInt.new(snowflake),
	}, { __index = Snowflake.Prototype }) :: Snowflake
end

export type Snowflake = typeof(Snowflake.Prototype) & {
	[Symbol.Symbol]: any,
}

return Snowflake.Interface
