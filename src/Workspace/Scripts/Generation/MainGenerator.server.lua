--Le changement de variantes ne fonctionne pas

GenerationDistance = 300
game.Workspace.Baseplate:Destroy()

PressetFolder = game.Workspace.Terrain.Assets
DuplicatedFolder = game.Workspace.Terrain.Map
ColisionSensor = game.Workspace.Terrain.Sensors.RoomFloorColision

--[[Liste des niveaux = {
	{Niveau, rareté, Nombre de salles, Distance d'apparition horizontale, Distance d'apparition verticale},
	{
		{Variante, Dossier des parts, rareté, Nombre de salles, Distance horizontale d'aparition, Taille des salles{Longueur{2, 4, 6}, Largeur{2, 4, 6}, Hauteur{1, 2, 3}}, {Décoration{sol, plafond, mur}, Changement de hauteur, passage de niveau(nil = non){liste des niveaux}}
	}
}        ]]
LevelsList = {
	{
		{"Level0", 1, 100, 0, 0},
		{
			{"Classic", "Classic", 1, 200, 0, {{2}, {2}, {1, 1.5, 2}}, {false, true, true}, false, nil},
			{"Pillar", "Classic", 1, 4, 400, {{8, 10, 12}, {8, 10, 12}, {1, 1.5, 2}}, {false, false, true}, false, nil},
			{"Large", "Classic", 1, 100, 200, {{4, 6}, {4, 6}, {1, 1.5, 2}}, {true, true, true}, false, {"PoolRooms"}},
			{"Modern", "Modern", 1, 100, 400, {{2, 4}, {4, 6, 8}, {1, 1.5, 2}}, {false, false, false}, false, {"Hotel"}}
		}
	}
}
print(LevelsList)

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



CurentLevel = 1
CurentVariant = 1

TotalRoomCount = 0
LevelRoomCount = 0
VariantRoomCount = 0

function GenerateRoom(Type, Position)
	wait()
	--Attendre que le joueur soit assez proche pr dénérer
	local NearestPlayerPos = Vector3.new(0,0,0)
	while (NearestPlayerPos - Position).Magnitude > GenerationDistance do
		local Players = game.Players:GetChildren()
		for i=1, #Players do
			local Character = game.Workspace:WaitForChild(Players[i].Name, 10)
			if Character ~= nil then
				local CurentPlayerPos = Character.PrimaryPart.Position
				if (CurentPlayerPos - Position).Magnitude < (NearestPlayerPos - Position).Magnitude then
					NearestPlayerPos = CurentPlayerPos
				end
			end
		end
		wait()
	end
	
	
	--[[if LevelRoomCount >= LevelsList[CurentLevel][1][3] then
		--Choisir le niveau en fonction de la distance
		local SpawnableLevels = {}
		for i=1, #LevelsList do
			if (Vector3.new(0, Position.Y, 0)-Position).Magnitude < LevelsList[i][1][2] and (Vector3.new(Position.X, 0, Position.Z)-Position).Magnitude <LevelsList[i][1][3] then
				table.insert(SpawnableLevels, i)
			end
		end
		CurentLevel = SpawnableLevels[math.random(1, #SpawnableLevels)]
		
		LevelRoomCount = 0
		VariantRoomCount = 0
	end]]
	
	if VariantRoomCount >= LevelsList[CurentLevel][2][CurentVariant][4] then
		--Choisir la variante en fonction aléatoirement
		local SpawnableVariants = {}
		for i=1, #LevelsList[CurentLevel][2] do
			if (Vector3.new(0, Position.Y, 0)-Position).Magnitude > LevelsList[CurentLevel][2][i][5] or (Vector3.new(Position.X, 0, Position.Z)-Position).Magnitude > LevelsList[CurentLevel][2][i][5] then
				table.insert(SpawnableVariants, i)
			end
		end
		CurentVariant = SpawnableVariants[math.random(1, #SpawnableVariants)]
		print()
		print(SpawnableVariants)
		print("New variant: "..LevelsList[CurentLevel][2][CurentVariant][1].." - Value = "..CurentVariant)
		print(LevelRoomCount)
		print()

		VariantRoomCount = 0
	end
	
	
	--Model dans lequel les assets de la salle sont rangé
	local NewRoom = PressetFolder.DefaultRoom:Clone()
	NewRoom.Parent = DuplicatedFolder
	NewRoom:MoveTo(Position)
	
	
	--Taille possible d'une salle
	local Orientation = math.random(1, 2)
	local LenthList
	local WidthList
	
	if Orientation == 1 then
		LenthList = LevelsList[CurentLevel][2][CurentVariant][6][1] --Taille en grille
		WidthList = LevelsList[CurentLevel][2][CurentVariant][6][2]
	else
		LenthList = LevelsList[CurentLevel][2][CurentVariant][6][2]
		WidthList = LevelsList[CurentLevel][2][CurentVariant][6][1]
	end
	local HeightList = LevelsList[CurentLevel][2][CurentVariant][6][3]
	
	
	local Lenth = LenthList[math.random(1, #LenthList)] * 20  --20 = gridsize (* 20 = taille réelle)
	local Width = WidthList[math.random(1, #WidthList)] * 20
	local Height = 20 --local Height = HeightList[math.random(1, #HeightList)] * 20
	
	local Size = Vector3.new(Lenth, Height, Width)
	NewRoom.PrimaryPart.Size = Size
	
	
	--Créer la grille de colisiion de la salle pr éviter les superpositions
	local RoomGrid = {}
	local TileCount = 0
	
	local NewColisionSensor = ColisionSensor:Clone()
	NewColisionSensor.Parent = ColisionSensor.Parent
	NewColisionSensor.Size = Vector3.new(18, Height+4, 18)
	
	for i=1, Lenth/20 do
		table.insert(RoomGrid, {})
		local PosX = Position.X-Size.X/2+(i-1)*20
		for j=1, Width/20 do
			local PosZ = Position.Z-Size.Z/2+(j-1)*20		
			local SensorPos = Vector3.new(PosX+10, Position.Y, PosZ+10)
			NewColisionSensor.Position = SensorPos
			
			local TargetParts = OverlapParams.new()
			TargetParts.FilterType = Enum.RaycastFilterType.Exclude
			TargetParts.FilterDescendantsInstances = {NewRoom, game.Workspace.Terrain.SpawnLocation}
			local OverlapingParts = game.Workspace:GetPartsInPart(NewColisionSensor, TargetParts)
			NewColisionSensor:Destroy()
			
			local ShouldRemove = math.floor(math.random(1,#RoomGrid)/#RoomGrid)
			ShouldRemove = 0
			
			if #OverlapingParts <= 1 and ShouldRemove == 0 then
				table.insert(RoomGrid[i], 1)
				TileCount += 1
			else
				table.insert(RoomGrid[i], 0)
			end
		end
	end
	
	--[[if (Vector3.new(0, 0, 0) - NewRoom.PrimaryPart.Position).Magnitude > 300 then
		CurentVariant = 3
	end]]
	
	--Générer les éléments de la salle
	if TileCount > 0 then
		NewRoom.Name = LevelsList[CurentLevel][1][1].." "..LevelsList[CurentLevel][2][CurentVariant][1].." "..Position.X.." "..Position.Y.." "..Position.Z
		NewRoom.PrimaryPart.Transparency = 1
		script.Parent.Level0.FillRoom:Fire(LevelsList[CurentLevel][2][CurentVariant], RoomGrid, NewRoom.PrimaryPart)
		
		--print(NewRoom)
		--print((Vector3.new(0, 0, 0) - NewRoom.PrimaryPart.Position).Magnitude)
		--print()
		
		TotalRoomCount += 1
		LevelRoomCount += 1
		VariantRoomCount += 1
	else
		NewRoom:Destroy()
	end
end
script.CreateNewRoom.Event:Connect(GenerateRoom)



---------- Début du script ----------
local StartRoom = PressetFolder.DefaultRoom:Clone()
StartRoom.Parent = DuplicatedFolder
StartRoom.Name = "StartRoom"
StartRoom:MoveTo(Vector3.new(0, 10, 0))
StartRoom.PrimaryPart.Size = Vector3.new(80, 20, 80)
StartRoom.PrimaryPart.Transparency = 1

local StartGrid = {
	{1, 1, 1, 1},
	{1, 1, 1, 1},
	{1, 1, 1, 1},
	{1, 1, 1, 1}
}

print("Starting generation")

wait(1)
print(StartRoom.Name.." - "..StartRoom.PrimaryPart.Position.X.." "..StartRoom.PrimaryPart.Position.Y.." "..StartRoom.PrimaryPart.Position.Z)
script.Parent.Level0.FillRoom:Fire(LevelsList[1][2][1], StartGrid, StartRoom.PrimaryPart)