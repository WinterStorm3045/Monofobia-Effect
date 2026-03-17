PressetFolder = game.Workspace.Terrain.Assets
DuplicatedFolder = game.Workspace.Terrain.Map


function printGrid(Grid)
	local TileCount = 0
	for i=1, #Grid do
		local Line = ""
		for j=1, #Grid[i] do
			if Grid[i][j] ~= 0 then
				TileCount += 1
			end
			Line = Line..Grid[i][j].." "
		end
		print(i.." - "..Line)
	end
	print("Number of tiles: "..TileCount)
	print()
end


function PlaceFloor(Proprieties, RoomGrid, Room)
	local PosY = Room.Position.Y-Room.Size.Y/2
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		for j=1, #RoomGrid[i] do
			local PosZ = Room.Position.Z-Room.Size.Z/2+(j-1)*20
			local TilePos = Vector3.new(PosX+10, PosY, PosZ+10)
			
			local NewFloorTile
			
			local NextRoomHeight =  math.random(2, 4)
			if RoomGrid[i][j] == 2 and Proprieties[7] == true then
				RoomGrid[i][j] = NextRoomHeight
			end
			
			if RoomGrid[i][j] == 1 or RoomGrid[i][j] == 2 then
				NewFloorTile = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Floors.Floor:Clone()
			elseif RoomGrid[i][j] == 3 then
				NewFloorTile = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Floors.Path.StairDown:Clone()
			elseif RoomGrid[i][j] == 4 then
				NewFloorTile = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Floors.Path.StairUp:Clone()
			end
			if NewFloorTile ~= nil then
				NewFloorTile.Parent = Room.Parent
				NewFloorTile:MoveTo(TilePos)
			end
		end
	end
	return RoomGrid
end



function PlaceCelling(Proprieties, RoomGrid, Room)
	local PosY = Room.Position.Y+Room.Size.Y/2
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		for j=1, #RoomGrid[i] do
			local PosZ = Room.Position.Z-Room.Size.Z/2+(j-1)*20
			local TilePos = Vector3.new(PosX+10, PosY, PosZ+10)
			
			if RoomGrid[i][j] ~= 0 then
				local NewCeilingTile = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Ceilings.Ceiling:Clone()
				NewCeilingTile.Parent = Room.Parent
				NewCeilingTile:MoveTo(TilePos)
			end
		end
	end
end



function PlaceWalls(Proprieties, RoomGrid, Room)
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		local PosZ = Room.Position.Z-Room.Size.Z/2
		local WallPos = Vector3.new(PosX+10, Room.Position.Y, PosZ)
		
		if RoomGrid[i][1] == 1 then
			local NewWall = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Walls.Wall:Clone()
			NewWall.Parent = Room.Parent
			NewWall:MoveTo(WallPos)
			--NewWall.PrimaryPart.Color = Color3.fromRGB(255, 0, 0)
		elseif RoomGrid[i][1] == 2 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y, Room.Position.Z-(Room.Size.Z/2)-20))
		elseif RoomGrid[i][1] == 3 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y-4, Room.Position.Z-(Room.Size.Z/2)-20))
		elseif RoomGrid[i][1] == 4 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y+4, Room.Position.Z-(Room.Size.Z/2)-20))	
		end
	end
	
	
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		local PosZ = Room.Position.Z+Room.Size.Z/2
		local WallPos = Vector3.new(PosX+10, Room.Position.Y, PosZ)
		
		if RoomGrid[i][#RoomGrid[1]] == 1 then
			local NewWall = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Walls.Wall:Clone()
			NewWall.Parent = Room.Parent
			NewWall:MoveTo(WallPos)
			--NewWall.PrimaryPart.Color = Color3.fromRGB(0, 255, 0)
		elseif RoomGrid[i][#RoomGrid[1]] == 2 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y, Room.Position.Z+(Room.Size.Z/2)+20))
		elseif RoomGrid[i][#RoomGrid[1]] == 3 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y-4, Room.Position.Z+(Room.Size.Z/2)+20))
		elseif RoomGrid[i][#RoomGrid[1]] == 4 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y+4, Room.Position.Z+(Room.Size.Z/2)+20))
		end
	end

	
	for i=1, #RoomGrid[1] do
		local PosX = Room.Position.X-Room.Size.X/2
		local PosZ = Room.Position.Z-Room.Size.Z/2+(i-1)*20
		local WallPos = Vector3.new(PosX, Room.Position.Y, PosZ+10)
		
		if RoomGrid[1][i] == 1 then
			local NewWall = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Walls.Wall:Clone()
			NewWall.Parent = Room.Parent
			NewWall:PivotTo(CFrame.Angles(0, math.rad(90), 0))
			NewWall:MoveTo(WallPos)
			--NewWall.PrimaryPart.Color = Color3.fromRGB(0, 0, 255)
		elseif RoomGrid[1][i] == 2 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X-(Room.Size.X/2)-20, Room.Position.Y, PosZ))
		elseif RoomGrid[1][i] == 3 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X-(Room.Size.X/2)-20, Room.Position.Y-4, PosZ))
		elseif RoomGrid[1][i] == 4 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X-(Room.Size.X/2)-20, Room.Position.Y+4, PosZ))
		end
	end

	
	for i=1, #RoomGrid[1] do
		local PosX = Room.Position.X+Room.Size.X/2
		local PosZ = Room.Position.Z-Room.Size.Z/2+(i-1)*20
		local WallPos = Vector3.new(PosX, Room.Position.Y, PosZ+10)
		
		if RoomGrid[#RoomGrid][i] == 1 then
			local NewWall = PressetFolder.Level0:FindFirstChild(Proprieties[2]).Walls.Wall:Clone()
			NewWall.Parent = Room.Parent
			NewWall:PivotTo(CFrame.Angles(0, math.rad(90), 0))
			NewWall:MoveTo(WallPos)
			--NewWall.PrimaryPart.Color = Color3.fromRGB(255, 255, 0)
		elseif RoomGrid[#RoomGrid][i] == 2 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X+(Room.Size.X/2)+20, Room.Position.Y, PosZ))
		elseif RoomGrid[#RoomGrid][i] == 3 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X+(Room.Size.X/2)+20, Room.Position.Y-4, PosZ))
		elseif RoomGrid[#RoomGrid][i] == 4 then
			script.Parent.MainGenerator.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X+(Room.Size.X/2)+20, Room.Position.Y+4, PosZ))
		end
	end
end


function BuildRoom(Proprieties, RoomGrid, Room)
	--Générer les sorties de la salle
	local Exit1 = math.random(1, #RoomGrid[1])
	if RoomGrid[1][Exit1] == 1 then RoomGrid[1][Exit1] = 2 end
	
	local Exit2 = math.random(1, #RoomGrid[1])
	if RoomGrid[#RoomGrid][Exit2] == 1 then RoomGrid[#RoomGrid][Exit2] = 2 end

	local Exit3 = math.random(1, #RoomGrid)
	if RoomGrid[Exit3][1] == 1 then RoomGrid[Exit3][1] = 2 end
	
	local Exit4 = math.random(1, #RoomGrid)
	if RoomGrid[Exit4][#RoomGrid[1]] == 1 then RoomGrid[Exit4][#RoomGrid[1]] = 2 end
	
	
	RoomGrid = PlaceFloor(Proprieties, RoomGrid, Room)
	PlaceCelling(Proprieties, RoomGrid, Room)
	PlaceWalls(Proprieties, RoomGrid, Room)
	
	local ValideTileCount = 0
	for i=1, #RoomGrid do
		for j=1, #RoomGrid[1] do
			if RoomGrid[i][j] == 1 then
				ValideTileCount += 1
			end
		end
	end
	if ValideTileCount == 0 then
		Room.Parent:Destroy()
	end
end
script.FillRoom.Event:Connect(BuildRoom)