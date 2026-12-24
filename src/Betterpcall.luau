--!strict

--[[
	Betterpcall is a simple utility module that executes pcalls with retry attempts.
	by @.hypermato on Discord/Hypermato on GitHub.
	
	How to use - API:
	
	Betterpcall:Retrypcall(event:RBXFunction, times:number, delay:number) -> Success, Result
		event should be a function you would normally call with pcall
		times is the maximum number the pcall retries before returning an error if the previous pcall fails
		delay is how long the time in seconds is between each retried pcall
		
]]
local Betterpcall = {}

function Betterpcall:Retrypcall(Event: () -> any, Times: number, Delay: number): (boolean, any)
	local Count = 0
	local Success, Result = pcall(Event)

	while not Success and Count < Times do
		Count += 1
		task.wait(Delay)
		Success, Result = pcall(Event)
	end

	return Success, Result
end

return Betterpcall
