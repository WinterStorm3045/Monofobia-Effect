Light1 = script.Parent.Light1.Light
Light2 = script.Parent.Light2.Light
LightColor = Light1.Color

LightSource1 = Light1.PointLight
LightSource2 = Light2.PointLight
LightSource3 = script.Parent.ReflectPannel.ReflectLight.FloorSurfaceLight
LightSource4 = script.Parent.ReflectPannel.ReflectLight.SurfaceLight

IsLightOn = script.IsLightOn


function TurnOff()
	
	IsLightOn.Value = false
	script.Parent.SoundPart.LightShutOff:Play()
	
	Light1.Color = Color3.fromRGB(0, 0, 0)
	LightSource1.Brightness = 0
	
	Light2.Color = Color3.fromRGB(0, 0, 0)
	LightSource2.Brightness = 0
	
	LightSource3.Brightness = 0
	LightSource4.Brightness = 0
end
game.ServerScriptService.DaylightCycle.Night.Event:Connect(TurnOff)


function TurnOn()
	
	IsLightOn.Value = true
	script.Parent.SoundPart.LightsTurnOn:Play()
	
	Light1.Color = LightColor
	LightSource1.Brightness = 0.2
	
	Light2.Color = LightColor
	LightSource2.Brightness = 0.2
	
	LightSource3.Brightness = 1
	LightSource4.Brightness = 0.5
end
game.ServerScriptService.DaylightCycle.Day.Event:Connect(TurnOn)


function HeavyFlicker(FlickerTime)
	--script.Parent.SoundPart.LightsFlicker:Play()
	script.Parent.SoundPart.HeavyLightsFlicker:Play()
	
	for i=1, FlickerTime do
		OnTime = math.random(1, 30)
		OffTime = math.random(1, 30)
		
		
		wait(OnTime/100)
		
		Light1.Color = Color3.fromRGB(0, 0, 0)
		LightSource1.Brightness = 0

		Light2.Color = Color3.fromRGB(0, 0, 0)
		LightSource2.Brightness = 0
		
		LightSource3.Brightness = 0
		LightSource4.Brightness = 0
		
		
		wait(OffTime/100)
		
		Light1.Color = LightColor
		LightSource1.Brightness = 0.2
		
		Light2.Color = LightColor
		LightSource2.Brightness = 0.2
		
		LightSource3.Brightness = 1
		LightSource4.Brightness = 0.5
	end
	
	local LightState = IsLightOn.Value
	if LightState == false then
		Light1.Color = Color3.fromRGB(0, 0, 0)
		LightSource1.Brightness = 0

		Light2.Color = Color3.fromRGB(0, 0, 0)
		LightSource2.Brightness = 0
		
		LightSource3.Brightness = 0
		LightSource4.Brightness = 0
	end
end
game.ServerScriptService.DaylightCycle.Flicker.Event:Connect(HeavyFlicker)
script.Flicker.Event:Connect(HeavyFlicker)


while true do
	wait()
	if IsLightOn.Value == true then
		if script.Parent.SoundPart.FluorescentLightHumLow.IsPlaying == false then
			script.Parent.SoundPart.FluorescentLightHumLow:Play()
		elseif script.Parent.SoundPart.FluorescentLightHumLow.TimePosition > 4.2 then
			script.Parent.SoundPart.FluorescentLightHumLow.TimePosition = 0.1
		end
		
		local Flicker = math.random(1,1000)
		if Flicker == 1 then
			script.Parent.SoundPart.LightsFlicker:Play()
		end
	else
		script.Parent.SoundPart.FluorescentLightHumLow:Stop()
		script.Parent.SoundPart.LightsFlicker:Stop()
	end
end