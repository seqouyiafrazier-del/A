-- ============================================
-- ROBLOX AUTO JOINER SCRIPT
-- Player / Rare Brainrot / Rich Server Auto Joiner
-- Black & Blue Theme
-- ============================================

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Configuration
local config = {
    targetPlayer = "", -- Player name to watch for
    rareBrainrots = {"Legendary", "Mythic", "Divine", "Cosmic"}, -- Rare types
    checkInterval = 5, -- Check servers every X seconds
    maxPlayers = 12, -- Max players in server
}

-- States
local autoJoiners = {
    playerJoiner = false,
    rareJoiner = false,
    richJoiner = false,
}

-- ============ GUI SETUP ============
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoJoinerMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 450, 0, 550)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -275)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
mainFrame.BorderColor3 = Color3.fromRGB(0, 120, 255)
mainFrame.BorderSizePixel = 3
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(0, 80, 180)
header.BorderSizePixel = 0
header.Parent = mainFrame

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(1, 0, 1, 0)
logo.BackgroundTransparency = 1
logo.TextColor3 = Color3.fromRGB(255, 255, 255)
logo.TextSize = 28
logo.Font = Enum.Font.GothamBold
logo.Text = "AUTO JOINER"
logo.Parent = header

-- Divider
local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, 0, 0, 2)
divider.Position = UDim2.new(0, 0, 0, 50)
divider.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
divider.BorderSizePixel = 0
divider.Parent = mainFrame

-- ============ PLAYER JOINER SECTION ============
local playerSection = Instance.new("Frame")
playerSection.Size = UDim2.new(0.9, 0, 0, 80)
playerSection.Position = UDim2.new(0.05, 0, 0, 60)
playerSection.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
playerSection.BorderColor3 = Color3.fromRGB(0, 100, 200)
playerSection.BorderSizePixel = 1
playerSection.Parent = mainFrame

local playerTitle = Instance.new("TextLabel")
playerTitle.Size = UDim2.new(1, 0, 0, 20)
playerTitle.Position = UDim2.new(0, 5, 0, 0)
playerTitle.BackgroundTransparency = 1
playerTitle.TextColor3 = Color3.fromRGB(100, 200, 255)
playerTitle.TextSize = 12
playerTitle.Font = Enum.Font.GothamBold
playerTitle.Text = "Player Auto Joiner"
playerTitle.TextXAlignment = Enum.TextXAlignment.Left
playerTitle.Parent = playerSection

local playerInput = Instance.new("TextBox")
playerInput.Size = UDim2.new(0.6, 0, 0, 25)
playerInput.Position = UDim2.new(0.05, 0, 0, 25)
playerInput.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
playerInput.TextColor3 = Color3.fromRGB(200, 200, 200)
playerInput.TextSize = 11
playerInput.Font = Enum.Font.Gotham
playerInput.PlaceholderText = "Enter player name..."
playerInput.BorderColor3 = Color3.fromRGB(0, 80, 160)
playerInput.BorderSizePixel = 1
playerInput.Parent = playerSection

local playerToggle = Instance.new("TextButton")
playerToggle.Size = UDim2.new(0.3, 0, 0, 25)
playerToggle.Position = UDim2.new(0.65, 0, 0, 25)
playerToggle.BackgroundColor3 = Color3.

