PressetFolder = game.Workspace.Terrain.Assets
DuplicatedFolder = game.Workspace.Terrain.Map

function PlaceFloor(RoomGrid, Room)
	local FloorGrid = {}
	for i=1, Room.Size.X/20 do
		table.insert(FloorGrid, {})
		for j=1, Room.Size.Y/20 do
			table.insert(FloorGrid[i], 1)
		end
	end

	local PosY = Room.Position.Y-Room.Size.Y/2
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		for j=1, #RoomGrid[i] do
			if RoomGrid[i][j] == 1 then
				local PosZ = Room.Position.Z-Room.Size.Z/2+(j-1)*20
				local FloorPos = Vector3.new(PosX+10, PosY, PosZ+10)

				local NewFloorTile = PressetFolder.Level0.Floors.Floor:Clone()
				NewFloorTile.Parent = Room.Parent
				NewFloorTile:MoveTo(FloorPos)
			end
		end
	end
end



function PlaceCelling(RoomGrid, Room)
	local PosY = Room.Position.Y+Room.Size.Y/2
	for i=1, #RoomGrid do
		local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
		for j=1, #RoomGrid[i] do
			if RoomGrid[i][j] == 1 then
				local PosZ = Room.Position.Z-Room.Size.Z/2+(j-1)*20
				local CeilingPos = Vector3.new(PosX+10, PosY, PosZ+10)

				local NewFloorTile = PressetFolder.Level0.Ceilings.Ceiling:Clone()
				NewFloorTile.Parent = Room.Parent
				NewFloorTile:MoveTo(CeilingPos)
			end
		end
	end
end



function PlaceWalls(RoomGrid, Room)
	local SpawnLocation1 = math.random(1, #RoomGrid)
	for i=1, #RoomGrid do
		if RoomGrid[i][1] == 1 then
			local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
			local PosZ = Room.Position.Z-Room.Size.Z/2
			local WallPos = Vector3.new(PosX+10, Room.Position.Y, PosZ)

			if i == SpawnLocation1 then
				script.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y, Room.Position.Z-(Room.Size.Z/2)-20))
			else
				local NewWall = PressetFolder.Level0.Walls.Wall:Clone()
				NewWall.Parent = Room.Parent
				NewWall:MoveTo(WallPos)
				--NewWall.PrimaryPart.Color = Color3.fromRGB(255, 0, 0)
			end
		end
	end

	local SpawnLocation2 = math.random(1, #RoomGrid)
	for i=1, #RoomGrid do
		if RoomGrid[i][#RoomGrid[1]] == 1 then
			local PosX = Room.Position.X-Room.Size.X/2+(i-1)*20
			local PosZ = Room.Position.Z+Room.Size.Z/2
			local WallPos = Vector3.new(PosX+10, Room.Position.Y, PosZ)

			if i == SpawnLocation2 then
				script.CreateNewRoom:Fire(1, Vector3.new(PosX, Room.Position.Y, Room.Position.Z+(Room.Size.Z/2)+20))
			else
				local NewWall = PressetFolder.Level0.Walls.Wall:Clone()
				NewWall.Parent = Room.Parent
				NewWall:MoveTo(WallPos)
				--NewWall.PrimaryPart.Color = Color3.fromRGB(0, 255, 0)
			end
		end
	end

	local SpawnLocation3 = math.random(1, #RoomGrid[1])
	for i=1, #RoomGrid[1] do
		if RoomGrid[1][i] == 1 then
			local PosX = Room.Position.X-Room.Size.X/2
			local PosZ = Room.Position.Z-Room.Size.Z/2+(i-1)*20
			local WallPos = Vector3.new(PosX, Room.Position.Y, PosZ+10)

			if i == SpawnLocation3 then
				script.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X-(Room.Size.X/2)-20, Room.Position.Y, PosZ))
			else
				local NewWall = PressetFolder.Level0.Walls.Wall:Clone()
				NewWall.Parent = Room.Parent
				NewWall:PivotTo(CFrame.Angles(0, math.rad(90), 0))
				NewWall:MoveTo(WallPos)
				--NewWall.PrimaryPart.Color = Color3.fromRGB(0, 0, 255)
			end
		end
	end

	local SpawnLocation4 = math.random(1, #RoomGrid[1])
	for i=1, #RoomGrid[1] do
		if RoomGrid[#RoomGrid][i] == 1 then
			local PosX = Room.Position.X+Room.Size.X/2
			local PosZ = Room.Position.Z-Room.Size.Z/2+(i-1)*20
			local WallPos = Vector3.new(PosX, Room.Position.Y, PosZ+10)

			if i == SpawnLocation4 then
				script.CreateNewRoom:Fire(1, Vector3.new(Room.Position.X+(Room.Size.X/2)+20, Room.Position.Y, PosZ))
			else
				local NewWall = PressetFolder.Level0.Walls.Wall:Clone()
				NewWall.Parent = Room.Parent
				NewWall:PivotTo(CFrame.Angles(0, math.rad(90), 0))
				NewWall:MoveTo(WallPos)
				--NewWall.PrimaryPart.Color = Color3.fromRGB(255, 255, 0)
			end
		end
	end
end