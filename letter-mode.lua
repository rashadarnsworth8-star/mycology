
-- LETTER MODE | SINGLE SCRIPT
-- Roblox Studio | StarterPlayerScripts
-- GUI + Floating Block Letters

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local MAX_CHARS = 12
local CELL = 2
local PART_SIZE = 1.6

local alphabet = {
A={"01110","10001","10001","11111","10001","10001","10001"},
B={"11110","10001","10001","11110","10001","10001","11110"},
C={"01111","10000","10000","10000","10000","10000","01111"},
D={"11110","10001","10001","10001","10001","10001","11110"},
E={"11111","10000","10000","11110","10000","10000","11111"},
F={"11111","10000","10000","11110","10000","10000","10000"},
G={"01111","10000","10000","10111","10001","10001","01111"},
H={"10001","10001","10001","11111","10001","10001","10001"},
I={"11111","00100","00100","00100","00100","00100","11111"},
J={"00111","00010","00010","00010","10010","10010","01100"},
K={"10001","10010","10100","11000","10100","10010","10001"},
L={"10000","10000","10000","10000","10000","10000","11111"},
M={"10001","11011","10101","10101","10001","10001","10001"},
N={"10001","11001","10101","10011","10001","10001","10001"},
O={"01110","10001","10001","10001","10001","10001","01110"},
P={"11110","10001","10001","11110","10000","10000","10000"},
Q={"01110","10001","10001","10001","10101","10010","01101"},
R={"11110","10001","10001","11110","10100","10010","10001"},
S={"01111","10000","10000","01110","00001","00001","11110"},
T={"11111","00100","00100","00100","00100","00100","00100"},
U={"10001","10001","10001","10001","10001","10001","01110"},
V={"10001","10001","10001","10001","10001","01010","00100"},
W={"10001","10001","10001","10101","10101","10101","01010"},
X={"10001","10001","01010","00100","01010","10001","10001"},
Y={"10001","10001","01010","00100","00100","00100","00100"},
Z={"11111","00001","00010","00100","01000","10000","11111"},
["0"]={"01110","10001","10011","10101","11001","10001","01110"},
["1"]={"00100","01100","00100","00100","00100","00100","01110"},
["2"]={"01110","10001","00001","00010","00100","01000","11111"},
["3"]={"11110","00001","00001","01110","00001","00001","11110"},
["4"]={"00010","00110","01010","10010","11111","00010","00010"},
["5"]={"11111","10000","10000","11110","00001","00001","11110"},
["6"]={"01110","10000","10000","11110","10001","10001","01110"},
["7"]={"11111","00001","00010","00100","01000","01000","01000"},
["8"]={"01110","10001","10001","01110","10001","10001","01110"},
["9"]={"01110","10001","10001","01111","00001","00001","01110"},
}

-- GUI

local gui = Instance.new("ScreenGui")
gui.Name = "LetterMode"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,220,0,125)
frame.Position = UDim2.new(0.5,-110,0.5,-62)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,8)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundColor3 = Color3.fromRGB(180,0,0)
title.Text = "LETTER MODE"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local input = Instance.new("TextBox")
input.Size = UDim2.new(1,-20,0,30)
input.Position = UDim2.new(0,10,0,40)
input.BackgroundColor3 = Color3.fromRGB(40,40,40)
input.TextColor3 = Color3.new(1,1,1)
input.PlaceholderText = "Type a word..."
input.ClearTextOnFocus = false
input.Text = ""
input.Parent = frame

local spell = Instance.new("TextButton")
spell.Size = UDim2.new(0.48,0,0,30)
spell.Position = UDim2.new(0.02,0,0,82)
spell.BackgroundColor3 = Color3.fromRGB(200,0,0)
spell.Text = "SPELL"
spell.TextColor3 = Color3.new(1,1,1)
spell.Font = Enum.Font.GothamBold
spell.Parent = frame

local clear = Instance.new("TextButton")
clear.Size = UDim2.new(0.48,0,0,30)
clear.Position = UDim2.new(0.50,0,0,82)
clear.BackgroundColor3 = Color3.fromRGB(45,45,45)
clear.Text = "CLEAR"
clear.TextColor3 = Color3.new(1,1,1)
clear.Font = Enum.Font.GothamBold
clear.Parent = frame

-- Drag GUI

local dragging = false
local dragStart
local startPos

title.InputBegan:Connect(function(obj)
    if obj.UserInputType == Enum.UserInputType.MouseButton1
    or obj.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = obj.Position
        startPos = frame.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(obj)
    if dragging and (
        obj.UserInputType == Enum.UserInputType.MouseMovement
        or obj.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = obj.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(obj)
    if obj.UserInputType == Enum.UserInputType.MouseButton1
    or obj.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- LETTER CREATION (LOCAL GAME DISPLAY)

local folder = Instance.new("Folder")
folder.Name = "LetterModeParts"
folder.Parent = workspace

local function spellWord(text)
    folder:ClearAllChildren()

    text = string.upper(string.sub(text,1,MAX_CHARS))

    local positions = {}
    local cursorX = 0

    for i = 1,#text do
        local char = text:sub(i,i)
        local glyph = alphabet[char]

        if glyph then
            for row = 1,7 do
                for col = 1,5 do
                    if glyph[row]:sub(col,col) == "1" then
                        table.insert(positions,Vector3.new(
                            cursorX+(col-1)*CELL,
                            (7-row)*CELL,
                            0
                        ))
                    end
                end
            end
            cursorX += 6*CELL
        else
            cursorX += 3*CELL
        end
    end

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local origin = root.Position + root.CFrame.LookVector*18 + Vector3.new(0,8,0)

    for _,offset in ipairs(positions) do
        local part = Instance.new("Part")
        part.Size = Vector3.new(PART_SIZE,PART_SIZE,PART_SIZE)
        part.Anchored = true
        part.CanCollide = false
        part.Material = Enum.Material.Neon
        part.Color = Color3.fromRGB(255,45,45)
        part.Position = origin+Vector3.new(offset.X-cursorX/2,offset.Y,offset.Z)
        part.Parent = folder
    end
end

spell.MouseButton1Click:Connect(function()
    spellWord(input.Text)
end)

clear.MouseButton1Click:Connect(function()
    folder:ClearAllChildren()
end)

print("LETTER MODE LOADED")
