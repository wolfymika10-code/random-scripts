-- edit player settings here, or add your own playlists, the world is your sandbox! ------------------------------

local songs = {
	-- Lofi
	{ Name = "Ambience (Wind)", Id = "rbxassetid://7028127341", StartTime = 0 },
	{ Name = "Time Goes By", Id = "rbxassetid://9047104919", StartTime = 0 },
	{ Name = "Flotando", Id = "rbxassetid://131190134553379", StartTime = 0 },
	{ Name = "Hot LoFi", Id = "rbxassetid://79171021047057", StartTime = 5 },
	{ Name = "Sahara Desert Evening LoFi", Id = "rbxassetid://124085407917650", StartTime = 0 },
	{ Name = "Lullaby", Id = "rbxassetid://117058853268727", StartTime = 0 },
	{ Name = "Diether Reith - Airborne", Id = "rbxassetid://1845742329", StartTime = 0 },
	{ Name = "Relaxed Scene", Id = "rbxassetid://1848354536", StartTime = 0 },
	{ Name = "Coffee Lofi", Id = "rbxassetid://78529016497663", StartTime = 0 },
	{ Name = "Sunday In Bed", Id = "rbxassetid://9047104336", StartTime = 0 },
	{ Name = "Meditation", Id = "rbxassetid://115371880422934", StartTime = 0 },
	{ Name = "Rainy Day", Id = "rbxassetid://129338574094673", StartTime = 0 },
}

local my = {
	-- Vocaloid
	{ Name = "F-L-Y | Hatsune Miku【Reimagined】", Id = "rbxassetid://76819270320985", StartTime = 0 },
	{ Name = "Ruler Of My Heart【Remastered】", Id = "rbxassetid://127897182266650", StartTime = 0, Playback = 1 },
	{ Name = "MIKU-MIKU-HATSUNE", Id = "rbxassetid://112783541496955", StartTime = 0 },
	{ Name = "여긴, 모비노기 (Miku. ver)", Id = "rbxassetid://117155083110588", StartTime = 0 },
	{ Name = "Go-Go-Miku-Time", Id = "rbxassetid://117586321449083", StartTime = 0 },
	{ Name = "Plushie", Id = "rbxassetid://70688783775191", StartTime = 0 },
	{ Name = "Usodayo!", Id = "rbxassetid://106234705615623", StartTime = 0 },
	{ Name = "Cuz I'm Hatsune Miku!", Id = "rbxassetid://139754643138137", StartTime = 0 },
	{ Name = "Monitor (Clown Remix)", Id = "rbxassetid://92292285830973", StartTime = 0, Playback = 1 },
	{ Name = "Static", Id = "rbxassetid://118295238504495", StartTime = 3, Playback = 1 },
	{ Name = "MESMERIZER (Clown Remix)", Id = "rbxassetid://71934965392436", StartTime = 0, Playback = 1 },
	{ Name = "Bubble Tea (MiSide)", Id = "rbxassetid://86694638454727", StartTime = 0, Playback = 1 },
	{ Name = "Mirror Glitch", Id = "rbxassetid://95098082551653", StartTime = 0, Playback = 1 },
	-- Russian Hardbass
	{ Name = "Discoteka v Garazhe", Id = "rbxassetid://95145186950897", StartTime = 0, Playback = 1 },
	{ Name = "Slav", Id = "rbxassetid://127404115224775", StartTime = 0, Playback = 1 },
	{ Name = "Guys", Id = "rbxassetid://88869387056719", StartTime = 0, Playback = 1 },
	{ Name = "Dust", Id = "rbxassetid://95077704552188", StartTime = 0, Playback = 1 },
	{ Name = "Safety Last", Id = "rbxassetid://96702470883329", StartTime = 0, Playback = 1 },
	-- Others
	{ Name = "MONTAGEM DANCE RAT", Id = "rbxassetid://94265985370740", StartTime = 0, Playback = 1 },
	{ Name = "404", Id = "rbxassetid://131012745987598", StartTime = 0, Playback = 1 },
}

-- yes, change this if you want to listen to my collection instead of lofi
local playlist = songs
local icons = { Pause = "rbxassetid://6813750293", Play = "rbxassetid://6813750207" }
local Player = { idx = 1, paused = false, vol = 0.02 }
local ToggleKey = Enum.KeyCode.Zero

------------------------------------------------------------------------------------------------------------------

local a=Instance.new"ScreenGui"
a.Name="EXEC_MusicPlayer"
a.ZIndexBehavior=1
a.ResetOnSpawn=false
a.ScreenInsets=1
a.IgnoreGuiInset=true
a.DisplayOrder=-1

do
    -- ui created with Instance Serializer
    local b=Instance.new"Frame"
    b.Name="MainCenter"
    b.BorderMode=1
    b.Size=UDim2.new(0.3535428,0,0.1429517,0)
    b.BorderColor3=Color3.fromRGB(0,0,0)
    b.BackgroundTransparency=1
    b.Position=UDim2.new(0.323,0,-0.5,0)
    b.BorderSizePixel=0
    b.BackgroundColor3=Color3.fromRGB(255,255,255)
    b.Parent=a
    local c=Instance.new"Frame"
    c.Name="Song"
    c.AnchorPoint=Vector2.new(0.5,0.5)
    c.Size=UDim2.new(0.9967571,0,0.9405248,0)
    c.BorderColor3=Color3.fromRGB(27,42,53)
    c.BackgroundTransparency=0.35
    c.Position=UDim2.new(0.5,0,0.5331245,0)
    c.Active=true
    c.BackgroundColor3=Color3.fromRGB(0,0,0)
    c.Parent=b
    local d=Instance.new"Frame"
    d.Name="Container"
    d.AnchorPoint=Vector2.new(0.5,0.5)
    d.Size=UDim2.new(0.8999999,0,0.9,0)
    d.BorderColor3=Color3.fromRGB(27,42,53)
    d.BackgroundTransparency=1
    d.Position=UDim2.new(0.5,0,0.5,0)
    d.BackgroundColor3=Color3.fromRGB(255,255,255)
    d.Parent=c
    local e=Instance.new"Frame"
    e.Name="Buttons"
    e.AnchorPoint=Vector2.new(0.5,1)
    e.Size=UDim2.new(1.1111112,0,0.4055555,0)
    e.BorderColor3=Color3.fromRGB(27,42,53)
    e.BackgroundTransparency=1
    e.Position=UDim2.new(0.5,0,0.9900001,0)
    e.BackgroundColor3=Color3.fromRGB(255,255,255)
    e.Parent=d
    local f=Instance.new"ImageButton"
    f.Name="Previous"
    f.AnchorPoint=Vector2.new(0.5,0.5)
    f.Size=UDim2.new(0.0855193,0,0.8815916,0)
    f.BackgroundTransparency=0.1
    f.Position=UDim2.new(0.0961875,0,0.3830429,0)
    f.BorderSizePixel=0
    f.BackgroundColor3=Color3.fromRGB(43,43,43)
    f.Parent=e
    local h=Instance.new"UICorner"
    h.TopLeftRadius=UDim.new(0.5,0)
    h.CornerRadius=UDim.new(0.5,0)
    h.TopRightRadius=UDim.new(0.5,0)
    h.BottomRightRadius=UDim.new(0.5,0)
    h.BottomLeftRadius=UDim.new(0.5,0)
    h.Parent=f
    local i=Instance.new"UIAspectRatioConstraint"
    i.Parent=f
    local j=Instance.new"ImageLabel"
    j.Name="Icon"
    j.AnchorPoint=Vector2.new(0.5,0.5)
    j.Size=UDim2.new(0.65,0,0.65,0)
    j.BorderColor3=Color3.fromRGB(27,42,53)
    j.Rotation=180
    j.BackgroundTransparency=1
    j.Position=UDim2.new(0.5,0,0.5,0)
    j.BackgroundColor3=Color3.fromRGB(255,255,255)
    j.Image="rbxassetid://6813833284"
    j.Parent=f
    local k=Instance.new"ImageButton"
    k.Name="Next"
    k.AutoLocalize=false
    k.Localize=false
    k.AnchorPoint=Vector2.new(0.5,0.5)
    k.Size=UDim2.new(0.0855193,0,0.8815916,0)
    k.BackgroundTransparency=0.1
    k.Position=UDim2.new(0.296686,0,0.39893,0)
    k.BorderSizePixel=0
    k.BackgroundColor3=Color3.fromRGB(43,43,43)
    k.Parent=e
    local m=Instance.new"UICorner"
    m.TopLeftRadius=UDim.new(0.5,0)
    m.CornerRadius=UDim.new(0.5,0)
    m.TopRightRadius=UDim.new(0.5,0)
    m.BottomRightRadius=UDim.new(0.5,0)
    m.BottomLeftRadius=UDim.new(0.5,0)
    m.Parent=k
    local n=Instance.new"UIAspectRatioConstraint"
    n.Parent=k
    local o=Instance.new"ImageLabel"
    o.Name="Icon"
    o.AutoLocalize=false
    o.Localize=false
    o.AnchorPoint=Vector2.new(0.5,0.5)
    o.Size=UDim2.new(0.65,0,0.65,0)
    o.BorderColor3=Color3.fromRGB(27,42,53)
    o.BackgroundTransparency=1
    o.Position=UDim2.new(0.5,0,0.5,0)
    o.BackgroundColor3=Color3.fromRGB(255,255,255)
    o.Image="rbxassetid://6813833284"
    o.Parent=k
    local p=Instance.new"ImageButton"
    p.Name="Pause"
    p.AnchorPoint=Vector2.new(0.5,0.5)
    p.Size=UDim2.new(0.0855193,0,0.8815916,0)
    p.BackgroundTransparency=0.1
    p.Position=UDim2.new(0.1971874,0,0.3990001,0)
    p.BorderSizePixel=0
    p.BackgroundColor3=Color3.fromRGB(43,43,43)
    p.Parent=e
    local r=Instance.new"UICorner"
    r.TopLeftRadius=UDim.new(0.5,0)
    r.CornerRadius=UDim.new(0.5,0)
    r.TopRightRadius=UDim.new(0.5,0)
    r.BottomRightRadius=UDim.new(0.5,0)
    r.BottomLeftRadius=UDim.new(0.5,0)
    r.Parent=p
    local s=Instance.new"UIAspectRatioConstraint"
    s.Parent=p
    local t=Instance.new"ImageLabel"
    t.Name="Icon"
    t.AnchorPoint=Vector2.new(0.5,0.5)
    t.Size=UDim2.new(0.65,0,0.65,0)
    t.BorderColor3=Color3.fromRGB(27,42,53)
    t.BackgroundTransparency=1
    t.Position=UDim2.new(0.5,0,0.5,0)
    t.BackgroundColor3=Color3.fromRGB(255,255,255)
    t.Image="rbxassetid://6813750293"
    t.Parent=p
    local u=Instance.new"TextBox"
    u.Name="Volume"
    u.Size=UDim2.new(0.4654791,0,0.6694896,0)
    u.BorderColor3=Color3.fromRGB(0,0,0)
    u.BackgroundTransparency=0.6
    u.Position=UDim2.new(0.3922362,0,0.015957,0)
    u.BorderSizePixel=0
    u.BackgroundColor3=Color3.fromRGB(0,0,0)
    u.FontSize=5
    u.TextStrokeColor3=Color3.fromRGB(255,255,255)
    u.TextWrapped=true
    u.PlaceholderColor3=Color3.fromRGB(169,30,255)
    u.TextWrap=true
    u.TextSize=14
    u.TextColor3=Color3.fromRGB(169,30,255)
    u.PlaceholderText="Set Volume (0 - 2), [Default is 0.02]"
    u.Text=""
    u.Font=3
    u.TextScaled=true
    u.Parent=e
    local v=Instance.new"UICorner"
    v.Parent=u
    local w=Instance.new"Frame"
    w.Name="Bar"
    w.Size=UDim2.new(1.0520667,0,0.2176403,0)
    w.BorderColor3=Color3.fromRGB(27,42,53)
    w.BackgroundTransparency=0.5
    w.Position=UDim2.new(-0.0199449,0,0.25591,0)
    w.BackgroundColor3=Color3.fromRGB(46,46,57)
    w.Parent=d
    local x=Instance.new"UICorner"
    x.Parent=w
    local y=Instance.new"TextLabel"
    y.Name="Duration"
    y.ZIndex=2
    y.Size=UDim2.new(0.4069974,0,1.0487812,0)
    y.BorderColor3=Color3.fromRGB(27,42,53)
    y.BackgroundTransparency=1
    y.Position=UDim2.new(0.0161665,0,0,0)
    y.BackgroundColor3=Color3.fromRGB(255,255,255)
    y.FontSize=5
    y.TextSize=14
    y.RichText=true
    y.TextColor3=Color3.fromRGB(255,255,255)
    y.Text="1:04 - 2:54"
    y.TextWrapped=true
    y.TextWrap=true
    y.Font=19
    y.TextXAlignment=0
    y.TextScaled=true
    y.Parent=w
    local z=Instance.new"UITextSizeConstraint"
    z.MaxTextSize=19
    z.Parent=y
    local A=Instance.new"Frame"
    A.Name="Indicator"
    A.Size=UDim2.new(0.3687522,0,1,0)
    A.BorderColor3=Color3.fromRGB(27,42,53)
    A.BackgroundColor3=Color3.fromRGB(115,0,255)
    A.Parent=w
    local B=Instance.new"UICorner"
    B.Parent=A
    local C=Instance.new"TextLabel"
    C.Name="SongName"
    C.AutomaticSize=1
    C.Size=UDim2.new(1.1111113,0,0.2517874,0)
    C.BorderColor3=Color3.fromRGB(27,42,53)
    C.BackgroundTransparency=0.6
    C.Position=UDim2.new(-0.0555556,0,-0.0502939,0)
    C.BackgroundColor3=Color3.fromRGB(0,0,0)
    C.FontSize=5
    C.TextDirection=1
    C.TextSize=14
    C.RichText=true
    C.TextColor3=Color3.fromRGB(255,255,255)
    C.Text="Time Goes By"
    C.TextWrapped=true
    C.TextWrap=true
    C.Font=19
    C.TextScaled=true
    C.Parent=d
    local D=Instance.new"UITextSizeConstraint"
    D.MaxTextSize=21
    D.Parent=C
    local E=Instance.new"TextLabel"
    E.Name="Title"
    E.AutomaticSize=1
    E.Size=UDim2.new(1.1111113,0,0.0835277,0)
    E.BorderColor3=Color3.fromRGB(27,42,53)
    E.BackgroundTransparency=0.6
    E.Position=UDim2.new(-0.0540676,0,0.9657362,0)
    E.BackgroundColor3=Color3.fromRGB(0,0,0)
    E.FontSize=5
    E.TextDirection=1
    E.TextSize=14
    E.RichText=true
    E.TextColor3=Color3.fromRGB(255,255,255)
    E.Text="BETTER MUSIC PLAYER"
    E.TextWrapped=true
    E.TextWrap=true
    E.Font=19
    E.TextScaled=true
    E.Parent=d
    local F=Instance.new"UITextSizeConstraint"
    F.MaxTextSize=21
    F.Parent=E
    a.Parent=game:GetService"CoreGui"
end

local H=Instance.new"Sound"
H.TimePosition=0
H.Volume=0.02
H.Playing=true
H.SoundId="rbxassetid://9047104919"
H.Parent=workspace

local sound = H
local gui = a
local cont = gui.MainCenter.Song.Container
local btns = cont.Buttons
local volInput = btns:WaitForChild("Volume")

for i = #playlist, 2, -1 do
	local j = math.random(i)
	playlist[i], playlist[j] = playlist[j], playlist[i]
end

local function play(i)
	local t = playlist[i]
	Player.idx = i
	sound.SoundId = t.Id
	sound.TimePosition = t.StartTime or 0
	sound.PlaybackSpeed = t.Playback or 1
	cont.SongName.Text = t.Name
	sound:Play()
end

btns.Pause.MouseButton1Click:Connect(function()
	Player.paused = not Player.paused
	btns.Pause.Icon.Image = Player.paused and icons.Play or icons.Pause
end)

btns.Previous.MouseButton1Click:Connect(function()
	local i = Player.idx - 1
	if i < 1 then i = #playlist end
	play(i)
end)

btns.Next.MouseButton1Click:Connect(function()
	local i = Player.idx + 1
	if i > #playlist then i = 1 end
	play(i)
end)

volInput.FocusLost:Connect(function(enter)
	if enter then
		local n = tonumber(volInput.Text)
		Player.vol = n and math.clamp(n, 0, 2) or Player.vol
		volInput.Text = tostring(Player.vol)
	end
end)

game:GetService("RunService").Heartbeat:Connect(function()
	if sound.TimeLength > 0 then
		cont.Bar.Indicator.Size = UDim2.new(math.clamp(sound.TimePosition / sound.TimeLength, 0, 1), 0, 1, 0)
		cont.Bar.Duration.Text = string.format("%i:%02i - %i:%02i",
			math.floor(sound.TimePosition / 60), sound.TimePosition % 60,
			math.floor(sound.TimeLength / 60), sound.TimeLength % 60
		)
	end
	sound.Playing = not Player.paused
	sound.Volume = Player.vol
end)

play(Player.idx)

sound.Ended:Connect(function()
	local i = Player.idx + 1
	if i > #playlist then i = 1 end
	play(i)
end)

game:GetService("UserInputService").InputBegan:Connect(function(io, gp)
    if gp then return end

    if io.KeyCode == ToggleKey then
        -- cant bother tweening it, youre gonna have to deal with it
        if gui.MainCenter.Position == UDim2.new(0.323,0,-0.5,0) then
            gui.MainCenter.Position = UDim2.new(0.323,0,0,0)
        else
            gui.MainCenter.Position = UDim2.new(0.323,0,-0.5,0)
        end
    end
end)