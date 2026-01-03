-- Khởi tạo ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SoTamHub"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- Khung chính của Menu
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 250)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- Màu tối sang trọng
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Cho phép kéo menu đi khắp màn hình
MainFrame.Parent = ScreenGui

-- Bo góc cho Menu
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Tiêu đề Menu
local Title = Instance.new("TextLabel")
Title.Text = "🌟 SỞ TÂM HUB - VERSION 1.0"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = MainFrame

-- Nút chức năng mẫu (Ví dụ: Tăng tốc chạy)
local SpeedButton = Instance.new("TextButton")
SpeedButton.Text = "Tăng Tốc Chạy (Speed)"
SpeedButton.Size = UDim2.new(0, 300, 0, 40)
SpeedButton.Position = UDim2.new(0, 25, 0, 60)
SpeedButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
SpeedButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedButton.Parent = MainFrame

-- Lệnh thực thi khi bấm nút
SpeedButton.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = 50 -- Tốc độ mặc định là 16
        print("Đã kích hoạt tốc độ Sở Tâm!")
    end
end)

print("Sở Tâm Hub đã được tải thành công!")
