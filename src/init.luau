local Snowflake = require("@self/snowflake")
local DiscordSnowflake = require("@self/discordSnowflake")

export type Snowflake = Snowflake.Snowflake

return {
	Snowflake = Snowflake,
	DiscordSnowflake = DiscordSnowflake.DiscordSnowflake,
}
