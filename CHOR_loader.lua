local _0xK=function(s)local t={}for i=1,#s do t[i]=string.char((s:byte(i)+251)%256)end return table.concat(t)end
local _j1=0x9E3779B9 local _j2=tostring(_j1) local _j3={_j2,math.floor(_j1/2),_0xK("\200\211\218\215")}
local G, V, a
local L
local o
local u
local d
local M
local w
local B = getfenv and getfenv() or _ENV
local _c69, _c70, _c71, _c72, _c73, _c74, _c75, _c76, _c77, _c78, _c79, _c80, _c81, _c82, _c83, _c84, _c85, _c86, _c87, _c88, _c89, _c90, _c91, _c92, _c93, _c94, _l1, _l2, _l3, au, e, eu, fu, iu, j, lu, mu, nu, ou, qu, ru, s, t, uu, ux, zu
local Cu, Du, Fu, Hu, Iu, Mu, Nx, Pu, Tu, Wx, Xu, _c28, _c31, _c32, _c33, _c34, _c35, _c36, _c37, _c38, _c39, _c40, _c41, _c42, _c43, _c44, _c45, _c46, _c47, _c48, _c49, _c50, _c51, _c52, _c53, _c54, _c55, _c56, _c57, _c58, _c59, _c60, _c61, _c62, _c63, _c64, _c65, _c66, _c67, _c68
local _c10 = nil
local _c11
u = game
local _c18 = (u:GetService(_0xK("\85\113\102\126\106\119\120")))
L = game
local _c19 = (L:GetService(_0xK("\87\122\115\88\106\119\123\110\104\106")))
o = game
local _c20 = (o:GetService(_0xK("\90\120\106\119\78\115\117\122\121\88\106\119\123\110\104\106")))
V = game
local _c21 = (V:GetService(_0xK("\79\116\110\115\121\120\88\106\119\123\110\104\106")))
local X = game
local _c22 = (X:GetService(_0xK("\76\122\110\88\106\119\123\110\104\106")))
local _c23 = _c18.LocalPlayer
w = _c23
local _c24 = (w:WaitForChild(_0xK("\85\113\102\126\106\119\76\122\110")))
M = game
local _c26 = (M:GetService(_0xK("\77\121\121\117\88\106\119\123\110\104\106")))
d = game
local _c27 = (d:GetService(_0xK("\76\119\116\122\117\88\106\119\123\110\104\106")))

    -- ==================== CHOR _k4 SYSTEM v3 (IMAGE BG) ====================
    -- images: pura GUI background = download.jfif, chhota _k13 = icon.*
    -- agar executor getcustomasset support nahi kare to niche rbxassetid daal do
    local _k1 = _0xK("\119\103\125\102\120\120\106\121\110\105\63\52\52\53")
    local _k2 = _0xK("\119\103\125\102\120\120\106\121\110\105\63\52\52\53")
    local function _k3(_k31)
      if not getcustomasset then return nil end
      for _, _k32 in ipairs(_k31) do
        local _k33, _k34 = pcall(getcustomasset, _k32)
        if _k33 and type(_k34) == _0xK("\120\121\119\110\115\108") and _k34 ~= _0xK("") then return _k34 end
      end
      return nil
    end
    _k1 = _k3({
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\105\116\124\115\113\116\102\105\51\111\107\110\107"),
      _0xK("\105\116\124\115\113\116\102\105\51\111\107\110\107")
    }) or _k1
    _k2 = _k3({
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\110\104\116\115\51\117\115\108"),
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\110\104\116\115\51\111\117\108"),
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\110\104\116\115\51\111\107\110\107"),
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\110\104\116\115\51\111\117\106\108"),
      _0xK("\72\63\97\90\120\106\119\120\97\85\72\97\73\116\104\122\114\106\115\121\120\97\110\104\116\115"),
      _0xK("\110\104\116\115\51\117\115\108"), _0xK("\110\104\116\115\51\111\117\108"), _0xK("\110\104\116\115\51\111\107\110\107")
    }) or _k1

    local _k4 = _0xK("\112\102\113\110")
    local _k5 = false
    local _k6 = 0
    local _k7 = 3

    local _k8 = Instance.new(_0xK("\88\104\119\106\106\115\76\122\110"))
    _k8.Name = _0xK("\72\77\84\87\100\80\74\94\100\88\94\88\89\74\82")
    _k8.ResetOnSpawn = false
    _k8.IgnoreGuiInset = true
    _k8.DisplayOrder = 2147483647
    _k8.Parent = _c24

    -- FULL SCREEN IMAGE (sabse peeche, text upar rahega)
    local _k9 = Instance.new(_0xK("\78\114\102\108\106\81\102\103\106\113"))
    _k9.Size = UDim2.fromScale(1, 1)
    _k9.Position = UDim2.fromScale(0, 0)
    _k9.Image = _k1
    _k9.ScaleType = Enum.ScaleType.Stretch
    _k9.BackgroundTransparency = 1
    _k9.ZIndex = 0
    _k9.Parent = _k8

    -- readable _k10
    local _k10 = Instance.new(_0xK("\75\119\102\114\106"))
    _k10.Size = UDim2.fromScale(1, 1)
    _k10.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    _k10.BackgroundTransparency = 0.45
    _k10.BorderSizePixel = 0
    _k10.ZIndex = 1
    _k10.Parent = _k8

    -- main panel (transparent-ish so image dikhe)
    local _k11 = Instance.new(_0xK("\75\119\102\114\106"))
    _k11.Size = UDim2.fromOffset(430, 290)
    _k11.Position = UDim2.new(0.5, -215, 0.5, -145)
    _k11.BackgroundColor3 = Color3.fromRGB(8, 8, 14)
    _k11.BackgroundTransparency = 0.35
    _k11.BorderSizePixel = 0
    _k11.ZIndex = 2
    _k11.Parent = _k8
    Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _k11).CornerRadius = UDim.new(0, 18)

    local _k12 = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
    _k12.Color = Color3.fromRGB(255, 45, 85)
    _k12.Thickness = 2
    _k12.Transparency = 0.25
    _k12.Parent = _k11

    -- _k13 / icon (photo 2)
    local _k13 = Instance.new(_0xK("\78\114\102\108\106\81\102\103\106\113"))
    _k13.Size = UDim2.fromOffset(62, 62)
    _k13.Position = UDim2.fromOffset(16, 20)
    _k13.Image = _k2
    _k13.BackgroundTransparency = 1
    _k13.ZIndex = 3
    _k13.Parent = _k11
    Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _k13).CornerRadius = UDim.new(0, 12)
    local _k14 = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
    _k14.Color = Color3.fromRGB(255, 45, 85)
    _k14.Thickness = 2
    _k14.Parent = _k13

    local _k15 = Instance.new(_0xK("\89\106\125\121\81\102\103\106\113"))
    _k15.Size = UDim2.new(1, -90, 0, 34)
    _k15.Position = UDim2.fromOffset(90, 26)
    _k15.BackgroundTransparency = 1
    _k15.Font = Enum.Font.GothamBlack
    _k15.TextSize = 22
    _k15.TextColor3 = Color3.fromRGB(255, 255, 255)
    _k15.Text = _0xK("\72\77\84\87\37\70\83\89\78\75\81\78\83\76")
    _k15.TextXAlignment = Enum.TextXAlignment.Left
    _k15.ZIndex = 4
    _k15.Parent = _k11
    local _k16 = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
    _k16.Color = Color3.fromRGB(255, 45, 85)
    _k16.Thickness = 1
    _k16.Parent = _k15

    local _k17 = Instance.new(_0xK("\89\106\125\121\81\102\103\106\113"))
    _k17.Size = UDim2.new(1, -90, 0, 22)
    _k17.Position = UDim2.fromOffset(90, 60)
    _k17.BackgroundTransparency = 1
    _k17.Font = Enum.Font.GothamBold
    _k17.TextSize = 11
    _k17.TextColor3 = Color3.fromRGB(255, 70, 110)
    _k17.Text = _0xK("\80\74\94\37\81\84\72\80\37\37\52\52\37\37\70\90\89\77\84\87\78\95\74\73\37\70\72\72\74\88\88\37\84\83\81\94")
    _k17.TextXAlignment = Enum.TextXAlignment.Left
    _k17.ZIndex = 4
    _k17.Parent = _k11

    local _k18 = Instance.new(_0xK("\89\106\125\121\81\102\103\106\113"))
    _k18.Size = UDim2.new(1, -32, 0, 48)
    _k18.Position = UDim2.fromOffset(16, 112)
    _k18.BackgroundTransparency = 1
    _k18.TextWrapped = true
    _k18.Font = Enum.Font.GothamBold
    _k18.TextSize = 14
    _k18.TextColor3 = Color3.fromRGB(255, 255, 255)
    _k18.Text = _0xK("\79\70\37\70\90\87\37\72\77\70\85\70\81\37\72\77\84\87\37\88\74\37\80\74\94\37\81\74\37\80\70\87\37\70\70\51\15\80\106\126\37\115\110\104\109\106\37\113\110\112\109\116\37\102\122\119\37\90\83\81\84\72\80\37\105\102\103\102\116\51")
    _k18.ZIndex = 4
    _k18.Parent = _k11
    local _k19 = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
    _k19.Color = Color3.fromRGB(0, 0, 0)
    _k19.Thickness = 1
    _k19.Parent = _k18

    local _k20 = Instance.new(_0xK("\89\106\125\121\71\116\125"))
    _k20.Size = UDim2.new(1, -32, 0, 42)
    _k20.Position = UDim2.fromOffset(16, 168)
    _k20.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    _k20.BackgroundTransparency = 0.25
    _k20.TextColor3 = Color3.new(1, 1, 1)
    _k20.PlaceholderColor3 = Color3.fromRGB(200, 200, 210)
    _k20.PlaceholderText = _0xK("\37\37\67\37\112\106\126\37\113\110\112\109\116\37\126\102\109\102\115\51\51\51")
    _k20.Text = _0xK("")
    _k20.Font = Enum.Font.GothamBold
    _k20.TextSize = 15
    _k20.ZIndex = 4
    _k20.Parent = _k11
    Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _k20).CornerRadius = UDim.new(0, 10)
    local _k21 = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
    _k21.Color = Color3.fromRGB(255, 45, 85)
    _k21.Thickness = 1.5
    _k21.Parent = _k20

    local _k22 = Instance.new(_0xK("\89\106\125\121\71\122\121\121\116\115"))
    _k22.Size = UDim2.new(1, -32, 0, 42)
    _k22.Position = UDim2.fromOffset(16, 218)
    _k22.BackgroundColor3 = Color3.fromRGB(200, 25, 65)
    _k22.TextColor3 = Color3.new(1, 1, 1)
    _k22.Font = Enum.Font.GothamBlack
    _k22.TextSize = 16
    _k22.Text = _0xK("\90\83\81\84\72\80\37\73\74\75\74\83\72\74")
    _k22.ZIndex = 4
    _k22.Parent = _k11
    Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _k22).CornerRadius = UDim.new(0, 10)
    local _k23 = Instance.new(_0xK("\90\78\76\119\102\105\110\106\115\121"))
    _k23.Color = ColorSequence.new(Color3.fromRGB(255, 40, 90), Color3.fromRGB(120, 10, 45))
    _k23.Parent = _k22

    _k22.MouseEnter:Connect(function()
  _k22.Size = UDim2.fromOffset(398, 44)
  _k22.Position = UDim2.fromOffset(16, 217)
end)
    _k22.MouseLeave:Connect(function()
  _k22.Size = UDim2.new(1, -32, 0, 42)
  _k22.Position = UDim2.fromOffset(16, 218)
end)

    local _k24 = {}
    for _k35 = 1, 3 do
      local _k25 = Instance.new(_0xK("\75\119\102\114\106"))
      _k25.Size = UDim2.fromOffset(26, 6)
      _k25.Position = UDim2.fromOffset(16 + (_k35 - 1) * 34, 270)
      _k25.BackgroundColor3 = Color3.fromRGB(255, 60, 90)
      _k25.BorderSizePixel = 0
      _k25.ZIndex = 4
      _k25.Parent = _k11
      Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _k25).CornerRadius = UDim.new(0, 3)
      _k24[_k35] = _k25
    end

    local _k26 = Instance.new(_0xK("\89\106\125\121\81\102\103\106\113"))
    _k26.Size = UDim2.fromOffset(200, 20)
    _k26.Position = UDim2.fromOffset(214, 264)
    _k26.BackgroundTransparency = 1
    _k26.Font = Enum.Font.Gotham
    _k26.TextSize = 9
    _k26.TextColor3 = Color3.fromRGB(255, 255, 255)
    _k26.Text = _0xK("\72\77\70\85\70\81\37\72\77\84\87\37\88\74\72\90\87\78\89\94")
    _k26.TextXAlignment = Enum.TextXAlignment.Right
    _k26.ZIndex = 4
    _k26.Parent = _k11

    task.spawn(function()
  local _k27 = 0
  while _k8.Parent and not _k5 do
    _k27 = _k27 + 0.08
    _k12.Transparency = 0.2 + (math.sin(_k27) * 0.2)
    _k21.Transparency = 0.15 + (math.sin(_k27 * 1.5) * 0.25)
    task.wait(0.05)
  end
end)

    local function _k28(text)
      pcall(function()
  game:GetService(_0xK("\88\121\102\119\121\106\119\76\122\110")):SetCore(_0xK("\88\106\115\105\83\116\121\110\107\110\104\102\121\110\116\115"), {
    Title = _0xK("\72\77\84\87\37\80\74\94\37\88\94\88\89\74\82"),
    Text = text,
    Duration = 5
  })
end)
    end

    local function _k29()
      if _k5 then return end
      local _k30 = _k20.Text:lower():gsub(_0xK("\99\42\120\48"), _0xK("")):gsub(_0xK("\42\120\48\41"), _0xK(""))
      if _k30 == _k4:lower() then
        _k5 = true
        _k18.TextColor3 = Color3.fromRGB(80, 255, 160)
        _k18.Text = _0xK("\70\72\72\74\88\88\37\76\87\70\83\89\74\73\37\52\52\37\72\77\84\87\37\70\83\89\78\75\81\78\83\76\37\81\84\70\73\37\77\84\37\87\70\77\70\37\77\70\78\51\51\51")
        _k28(_0xK("\80\106\126\37\102\104\104\106\117\121\106\105\51\37\81\116\102\105\110\115\108\37\105\106\107\106\115\104\106\51\51\51"))
        task.delay(0.4, function()
  _k8:Destroy()
end)
      else
        _k6 = _k6 + 1
        if _k6 >= _k7 then
          _k18.TextColor3 = Color3.fromRGB(255, 60, 90)
          _k18.Text = _0xK("\70\72\72\74\88\88\37\73\74\83\78\74\73\37\52\52\37\56\37\76\70\81\70\89\37\80\74\94")
          _k28(_0xK("\76\102\113\102\121\37\112\106\126\38\37\80\110\104\112\51\51\51"))
          _c23:Kick(_0xK("\122\119\37\112\110\104\112\106\105\37\107\119\116\114\37\114\116\105\106\119\102\121\106\119\37\104\109\102\117\102\113\37\104\109\116\119\37\120\106\37\112\106\126\37\113\106"))
        else
          _k24[_k6].BackgroundColor3 = Color3.fromRGB(255, 200, 40)
          _k18.TextColor3 = Color3.fromRGB(255, 200, 70)
          _k18.Text = _0xK("\76\70\81\70\89\37\77\70\78\38\37\72\77\70\85\70\81\37\72\77\84\87\37\88\74\37\79\70\37\80\74\37\80\74\94\37\82\70\83\76\51\15\70\121\121\106\114\117\121\120\63\37") .. tostring(_k6) .. _0xK("\52\56")
          _k28(_0xK("\76\102\113\102\121\37\112\106\126\38\37\72\109\102\117\102\113\37\104\109\116\119\37\120\106\37\111\102\37\112\106\37\112\106\126\37\114\102\115\108\51"))
          _k20.Text = _0xK("")
        end
      end
    end

    _k22.MouseButton1Click:Connect(_k29)
    _k20.FocusLost:Connect(function(_k36)
  if _k36 then _k29() end
end)

    -- jab tak sahi key nahi, yahan ruk jao
    repeat task.wait() until _k5
    -- ==================== END _k4 SYSTEM ====================
    G = _0xK("\89\116\108\108\113\106\80\106\126")
    t = Enum.KeyCode.K
    j = _0xK("\88\117\106\106\105\82\102\119\108\110\115")
    e = _0xK("\82\116\123\106\89\116\113\106\119\102\115\104\106")
    s = _0xK("\82\102\125\90\117\88\117\106\106\105")
    lu = _0xK("\82\102\125\73\116\124\115\88\117\106\106\105")
    Du = _0xK("\91\106\113\90\117\72\113\102\114\117")
    ru = _0xK("\91\106\113\73\116\124\115\72\113\102\114\117")
    mu = _0xK("\70\115\108\122\113\102\119\81\110\114\110\121")
    uu = _0xK("\88\117\102\124\115\92\110\115\105\116\124")
    Hu = _0xK("\88\117\102\124\115\75\113\110\115\108\88\117\106\106\105")
    nu = _0xK("\70\104\104\106\117\121\70\107\121\106\119\75\119\102\114\106\120")
    Pu = _0xK("\70\104\104\106\117\121\82\102\125\88\117\106\106\105")
    fu = _0xK("\83\106\102\119\87\102\105\110\122\120")
    Fu = _0xK("\73\102\115\108\106\119\87\102\105\110\122\120")
    ou = _0xK("\73\102\115\108\106\119\88\117\106\106\105")
    Xu = _0xK("\91\116\110\105\87\106\120\104\122\106\82\102\119\108\110\115")
    Cu = _0xK("\87\110\108\76\122\102\119\105")
    Tu = _0xK("\75\102\113\113\73\102\114\102\108\106\71\119\106\102\112\106\119")
    _c34 = {[G] = t, [j] = 1.2, [e] = 0.5, [s] = 75, [lu] = 220, [Du] = 70, [ru] = -200, [mu] = 8, [uu] = 0.8, [Hu] = 40, [nu] = 30, [Pu] = 25, [fu] = 300, [Fu] = 16, [ou] = 35, [Xu] = 250, [Cu] = true, [Tu] = true, [_0xK("\88\116\107\121\81\102\115\105\88\117\106\106\105")] = 35, [_0xK("\88\116\107\121\81\102\115\105\77\106\110\108\109\121")] = 14, [_0xK("\70\115\121\110\88\110\121\92\106\113\105")] = true, [_0xK("\70\115\121\110\88\110\121\83\116\89\116\122\104\109")] = false, [_0xK("\70\115\121\110\75\119\106\106\127\106")] = true, [_0xK("\87\106\120\121\116\119\106\92\102\113\112\88\117\106\106\105")] = true, [_0xK("\70\115\121\110\72\102\114\106\119\102\81\116\104\112")] = true, [_0xK("\70\115\121\110\91\110\120\122\102\113\74\107\107\106\104\121\120")] = true, [_0xK("\82\102\125\77\106\102\113\121\109\91\102\113\122\106")] = 1000000000, [_0xK("\71\122\121\121\116\115\92\110\105\121\109")] = 170, [_0xK("\71\122\121\121\116\115\77\106\110\108\109\121")] = 38}
    _c35 = true
    _c36 = true
    _c41 = true
    _c39 = 100
    _c33 = nil
    _c43 = nil
    _c44 = nil
    _c38 = 0
    _c45 = false
    _c32 = 0
    _c37 = nil
    _c48 = nil
    _c49 = nil
    _c46 = 0
    _c42 = 16
    _c51 = 50
    _c50 = {}
    _c52 = {}
    _c40 = {}
    _c31 = {}
    _c47 = {}
    _c53 = (OverlapParams.new())
    _c53.FilterType = Enum.RaycastFilterType.Exclude
    _c54 = {[_0xK("\92\106\113\105")] = true, [_0xK("\92\106\113\105\72\116\115\120\121\119\102\110\115\121")] = true, [_0xK("\82\102\115\122\102\113\92\106\113\105")] = true, [_0xK("\82\116\121\116\119\59\73")] = true, [_0xK("\82\116\121\116\119")] = true, [_0xK("\88\115\102\117")] = true, [_0xK("\87\116\121\102\121\106")] = true, [_0xK("\87\116\121\102\121\106\85")] = true, [_0xK("\87\116\121\102\121\106\91")] = true, [_0xK("\76\113\122\106")] = true}
    fu = _0xK("\77\122\114\102\115\116\110\105\87\116\116\121\85\102\119\121")
    Fu = _0xK("\89\116\119\120\116")
    ou = _0xK("\90\117\117\106\119\89\116\119\120\116")
    Xu = _0xK("\81\116\124\106\119\89\116\119\120\116")
    Cu = _0xK("\77\106\102\105")
    Tu = _0xK("\81\106\107\121\37\70\119\114")
    Mu = _0xK("\87\110\108\109\121\37\70\119\114")
    iu = _0xK("\81\106\107\121\37\81\106\108")
    qu = _0xK("\87\110\108\109\121\37\81\106\108")
    zu = _0xK("\81\106\107\121\90\117\117\106\119\70\119\114")
    _c55 = {[fu] = true, [Fu] = true, [ou] = true, [Xu] = true, [Cu] = true, [Tu] = true, [Mu] = true, [iu] = true, [qu] = true, [zu] = true, [_0xK("\87\110\108\109\121\90\117\117\106\119\70\119\114")] = true, [_0xK("\81\106\107\121\81\116\124\106\119\70\119\114")] = true, [_0xK("\87\110\108\109\121\81\116\124\106\119\70\119\114")] = true, [_0xK("\81\106\107\121\77\102\115\105")] = true, [_0xK("\87\110\108\109\121\77\102\115\105")] = true, [_0xK("\81\106\107\121\90\117\117\106\119\81\106\108")] = true, [_0xK("\87\110\108\109\121\90\117\117\106\119\81\106\108")] = true, [_0xK("\81\106\107\121\81\116\124\106\119\81\106\108")] = true, [_0xK("\87\110\108\109\121\81\116\124\106\119\81\106\108")] = true, [_0xK("\81\106\107\121\75\116\116\121")] = true, [_0xK("\87\110\108\109\121\75\116\116\121")] = true}
    _c56 = function(_pa1, _pa2)
  local A = _pa1:Connect(_pa2)
  table.insert(_c50, A)
  return A
end
    _c57 = function(_pa1, _pa2)
  local A = _pa1:Connect(_pa2)
  table.insert(_c52, A)
  return A
end
    _c58 = function()
  local N = {ipairs(_c50)}
  local W = N[3]
  local x = N[2]
  local u = N[1]
  while true do
    local L
    W, L = u(x, W)
    if not W then
      break
    end
    L:Disconnect()
  end
  _c50 = {}
end
    _c59 = function()
  local r = _c35
  if _c35 then
    local x = _c33
    if _c33 then
      local L = _c33.Parent
      local u = L
      if L then
        local V = _c23.Character == _c33
        L = V
        if V then
          V = _c43
          if _c43 then
            local M = _c43.Parent
            local w = M
            if M then
              M = _c44
              if _c44 then
                M = _c44.Parent
              end
              w = M
            end
            V = w
          end
          L = V
        end
        u = L
      end
      x = u
    end
    r = x
  end
  return r
end
    _c60 = function(_pa1)
  local x = _pa1
  local W = _pa1.X == _pa1.X
  local r = W
  if W then
    local N = x.Y == x.Y
    W = N
    if N then
      local o = x.Z == x.Z
      N = o
      if o then
        local C = math.abs(x.X)
        o = C < 100000
        if C < 100000 then
          local R = math.abs(x.Y)
          local X = R < 100000
          if R < 100000 then
            X = math.abs(x.Z) < 100000
          end
          o = X
        end
        N = o
      end
      W = N
    end
    r = W
  end
  return r
end
    _c61 = function(_pa1)
  local u
  local W = _pa1.Parent
  while true do
    local r = W
    if W then
      r = W ~= _c33
    end
    if r then
      u = W:IsA(_0xK("\89\116\116\113"))
      r = u
      if not u then
        r = (W:IsA(_0xK("\70\104\104\116\122\121\119\106\114\106\115\121")))
      end
      if r then
        return true
      else
        W = W.Parent
      end
    else
      return false
    end
  end
end
    _c62 = function(_pa1)
  _c40[_pa1] = true
  local L = {ipairs(_pa1:GetDescendants())}
  local u = L[3]
  local r = L[1]
  local W = L[2]
  local N = r
  while true do
    local o
    u, o = N(W, u)
    if not u then
      break
    end
    _c40[o] = true
  end
end
    _c63 = function(_pa1)
  local x = _pa1
  local W = _pa1:IsA(_0xK("\72\116\115\120\121\119\102\110\115\121"))
  local r = W
  if not W then
    local N = x:IsA(_0xK("\71\116\105\126\82\116\123\106\119"))
    W = N
    if not N then
      local o = x:IsA(_0xK("\89\116\119\118\122\106"))
      N = o
      if not o then
        local X = x:IsA(_0xK("\70\113\110\108\115\85\116\120\110\121\110\116\115"))
        o = X
        if not X then
          local C = x:IsA(_0xK("\70\113\110\108\115\84\119\110\106\115\121\102\121\110\116\115"))
          X = C
          if not C then
            local R = x:IsA(_0xK("\81\110\115\106\102\119\91\106\113\116\104\110\121\126"))
            C = R
            if not R then
              local T = x:IsA(_0xK("\70\115\108\122\113\102\119\91\106\113\116\104\110\121\126"))
              R = T
              if not T then
                R = (x:IsA(_0xK("\91\106\104\121\116\119\75\116\119\104\106")))
              end
              C = R
            end
            X = C
          end
          o = X
        end
        N = o
      end
      W = N
    end
    r = W
  end
  return r
end
    _c64 = function(_pa1)
  local W
  local x = _pa1
  local r = not _c35
  if _c35 then
    W = not _c36
    if _c36 then
      W = not _c33
    end
    r = W
  end
  if r then
    return
  else
    r = not x
    if x then
      local N = not x.Parent
      W = N
      if not N then
        W = not x:IsDescendantOf(_c33)
      end
      r = W
    end
    if r then
      return
    else
      W = _c40[x]
      r = W
      if not W then
        r = (_c61(x))
      end
      if r then
        return
      else
        W = x:IsA(_0xK("\89\116\116\113"))
        r = W
        if not W then
          r = (x:IsA(_0xK("\70\104\104\116\122\121\119\106\114\106\115\121")))
        end
        if r then
          return
        elseif _c54[x.ClassName] then
          if _c31[x] then
            return
          else
            W = x.Part0 ~= nil
            r = W
            if W then
              W = x.Part0
              r = (W:IsDescendantOf(_c33))
            end
            W = r
            local u = x.Part1 ~= nil
            r = u
            if u then
              u = x.Part1
              r = (u:IsDescendantOf(_c33))
            end
            if W ~= r then
              pcall(x.Destroy, x)
            end
            return
          end
        else
          W = x:IsA(_0xK("\70\121\121\102\104\109\114\106\115\121"))
          r = W
          if not W then
            r = (_c63(x))
          end
          if r then
            pcall(x.Destroy, x)
            return
          elseif x:IsA(_0xK("\71\102\120\106\85\102\119\121")) then
            W = x.Parent == _c33
            r = W
            if W then
              r = _c55[x.Name]
            end
            if r then
              _c62(x)
              return
            else
              pcall(x.Destroy, x)
              return
            end
          else
            return
          end
        end
      end
    end
  end
end
    _c65 = function()
  local x
  local r = not _c35
  if _c35 then
    x = not _c41
    if _c41 then
      local u = not _c43
      if _c43 then
        u = not _c43.Parent
      end
      x = u
    end
    r = x
  end
  if r then
    return
  else
    x = _c34.MaxHealthValue
    if _c43.MaxHealth < x then
      _c43.MaxHealth = x
    end
    local W = _c43.Health < x
    r = W
    if not W then
      r = _c43.Health ~= _c43.Health
    end
    if r then
      _c43.Health = x
    end
    return
  end
end
    _c66 = function(_pa1)
  local _c105 = _pa1
  _c41 = _c105
  local u = _c43
  local r = u
  if u then
    r = _c43.Parent
  end
  if r then
    pcall(function()
  _c43:SetStateEnabled(Enum.HumanoidStateType.Dead, not _c105)
end)
    if _c105 then
      _c65()
    else
      pcall(function()
  _c43.MaxHealth = _c39
  _c43.Health = (math.min(_c43.Health, _c39))
end)
    end
  end
end
    _c67 = function()
  local x = not _c43
  local r = x
  if not x then
    r = not _c43.Parent
  end
  if r then
    return
  else
    _c43.Sit = false
    pcall(function()
  _c43:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
    return
  end
end
    iu = function(_pa1, _pa2, y)
  local _c108 = _pa1
  local _c106 = _pa2
  local _c107 = y
  local _c109 = Enum.HumanoidStateType
  _c108.BreakJointsOnDeath = false
  pcall(function()
  _c108.RequiresNeck = false
end)
  pcall(function()
  _c108:SetStateEnabled(_c109.Dead, not _c41)
end)
  pcall(function()
  _c108:SetStateEnabled(_c109.Ragdoll, false)
end)
  pcall(function()
  _c108:SetStateEnabled(_c109.Physics, false)
end)
  pcall(function()
  _c108:SetStateEnabled(_c109.FallingDown, false)
end)
  pcall(function()
  _c108:SetStateEnabled(_c109.Seated, false)
end)
  local L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\87\106\118\122\110\119\106\120\83\106\104\112")), function()
  local r = _c36
  if _c36 then
    r = _c108.RequiresNeck
  end
  if r then
    pcall(function()
  _c108.RequiresNeck = false
end)
  end
end)
  L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\71\119\106\102\112\79\116\110\115\121\120\84\115\73\106\102\121\109")), function()
  local r = _c36
  if _c36 then
    r = _c108.BreakJointsOnDeath
  end
  if r then
    pcall(function()
  _c108.BreakJointsOnDeath = false
end)
  end
end)
  _c56(_c108.Seated, function(_pa1)
  local r = _pa1
  if _pa1 then
    r = _c36
  end
  if r then
    _c67()
  end
end)
  L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\88\110\121")), function()
  local r = _c36
  if _c36 then
    r = _c108.Sit
  end
  if r then
    _c67()
  end
end)
  L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\85\113\102\121\107\116\119\114\88\121\102\115\105")), function()
  local r = _c36
  if _c36 then
    r = _c108.PlatformStand
  end
  if r then
    _c108.PlatformStand = false
  end
end)
  _c56(_c108.HealthChanged, _c65)
  L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\82\102\125\77\106\102\113\121\109")), _c65)
  _c56(_c108.Died, function()
  local r = _c36
  if _c36 then
    r = _c41
  end
  if r then
    task.defer(_c68)
  end
end)
  _c56(_c108.StateChanged, function(_pa1, _pa2)
  local W = _pa2
  if not _c36 then
    return
  else
    local u = W == _c109.Ragdoll
    local r = u
    if not u then
      local L = W == _c109.Physics
      u = L
      if not L then
        local V = W == _c109.FallingDown
        L = V
        if not V then
          V = _c41
          if _c41 then
            V = W == _c109.Dead
          end
          L = V
        end
        u = L
      end
      r = u
    end
    if r then
      _c65()
      pcall(function()
  _c108:ChangeState(_c109.GettingUp)
end)
    end
    return
  end
end)
  L = _c108
  _c56(L:GetPropertyChangedSignal(_0xK("\85\102\119\106\115\121")), function()
  local r = _c36
  if _c36 then
    local u = _c108.Parent ~= _c106
    local x = u
    if u then
      x = _c106.Parent
    end
    r = x
  end
  if r then
    task.defer(function()
  pcall(function()
  _c108.Parent = _c106
end)
end)
  end
end)
  L = _c107
  _c56(L:GetPropertyChangedSignal(_0xK("\85\102\119\106\115\121")), function()
  local r = _c36
  if _c36 then
    local u = _c107.Parent ~= _c106
    local x = u
    if u then
      x = _c106.Parent
    end
    r = x
  end
  if r then
    task.defer(function()
  pcall(function()
  _c107.Parent = _c106
end)
end)
  end
end)
end
    _c68 = function()
  local x = not _c43
  local r = x
  if not x then
    r = not _c43.Parent
  end
  if r then
    return
  else
    x = function()
  _c43:ChangeState(Enum.HumanoidStateType.Running)
end
    _c65()
    pcall(x)
    return
  end
end
    _c69 = iu
    _c70 = function()
  local L, u, x
  local r = not _c36
  if _c36 then
    x = _c45
    if not _c45 then
      L = not _c33
      u = L
      if not L then
        u = not _c33.Parent
      end
      x = u
    end
    r = x
  end
  if r then
    return
  else
    local C, R, T, V, X, i, o, z
    x = {}
    L = {pairs(_c31)}
    local W = L[2]
    u = L[3]
    local N = L[1]
    while true do
      u, o = N(W, u)
      if not u then
        break
      end
      local _c103 = u
      local _c104 = o
      local w = _c103.Parent
      V = w ~= nil
      if w ~= nil then
        X = _c103
        V = (X:IsDescendantOf(_c33))
      end
      if V then
        if _c103.Enabled == false then
          pcall(function()
  _c103.Enabled = true
end)
        end
        w = _c103.Part0 ~= _c104.Part0
        X = w
        if not w then
          X = _c103.Part1 ~= _c104.Part1
        end
        if X then
          pcall(function()
  _c103.Part0 = _c104.Part0
  _c103.Part1 = _c104.Part1
end)
        end
        w = _c103.C0 ~= _c104.C0
        X = w
        if not w then
          X = _c103.C1 ~= _c104.C1
        end
        if X then
          pcall(function()
  _c103.C0 = _c104.C0
  _c103.C1 = _c104.C1
end)
        end
      else
        C = not pcall(function()
  _c103.Parent = _c104.Parent
end)
        w = C
        if not C then
          w = _c103.Parent == nil
        end
        if w then
          C = _c104.Part0
          w = C
          if C then
            R = _c104.Part1
            C = R
            if R then
              T = _c104.Part0.Parent
              R = T
              if T then
                i = _c104.Part1.Parent
                T = i
                if i then
                  z = _c104.Parent
                  i = z
                  if z then
                    i = _c104.Parent.Parent
                  end
                  T = i
                end
                R = T
              end
              C = R
            end
            w = C
          end
          if w then
            w = Instance.new(_0xK("\82\116\121\116\119\59\73"))
            w.Name = _c104.Name
            w.Part0 = _c104.Part0
            w.Part1 = _c104.Part1
            w.C0 = _c104.C0
            w.C1 = _c104.C1
            w.Parent = _c104.Parent
            pcall(function()
  local A = _c104.Part1
  local r = _0xK("\72\75\119\102\114\106")
  local W = _c104.Part0.CFrame * _c104.C0
  local u = _c104.C1
  A[r] = W * u:Inverse()
end)
            table.insert(x, {[_0xK("\116\113\105")] = _c103, [_0xK("\115\106\124")] = w, [_0xK("\110\115\107\116")] = _c104})
          end
        end
      end
    end
    L = {ipairs(x)}
    W = L[1]
    u = L[2]
    N = L[3]
    while true do
      N, o = W(u, N)
      if not N then
        break
      end
      _c31[o.old] = nil
      _c31[o.new] = o.info
      _c40[o.new] = true
    end
    o = {ipairs(_c47)}
    W = o[1]
    u = o[2]
    N = o[3]
    while true do
      N, o = W(u, N)
      if not N then
        break
      end
      local _c102 = o
      X = _c102.Parent ~= _c33
      V = X
      if X then
        V = _c102.Parent == nil
      end
      if V then
        pcall(function()
  _c102.Parent = _c33
end)
      end
    end
    return
  end
end
    _c71 = function()
  local C, M, T, V, X, d, o, v, w
  local x = _c44.Position
  local N = {ipairs(_c18:GetPlayers())}
  local u = N[3]
  local W = N[2]
  N = N[1]
  while true do
    u, o = N(W, u)
    if not u then
      break
    end
    if o ~= _c23 then
      V = o.Character
      X = V
      if V then
        X = (V:FindFirstChild(_0xK("\77\122\114\102\115\116\110\105\87\116\116\121\85\102\119\121")))
      end
      w = X
      if X then
        w = (X.Position - x)[_0xK("\82\102\108\115\110\121\122\105\106")] <= _c34.NearRadius
      end
      if w then
        d = {ipairs(V:GetDescendants())}
        M = d[3]
        w = d[1]
        C = d[2]
        while true do
          M, d = w(C, M)
          if not M then
            break
          end
          v = d:IsA(_0xK("\71\102\120\106\85\102\119\121"))
          T = v
          if v then
            T = d.CanCollide
          end
          if T then
            d.CanCollide = false
          end
        end
      end
    end
  end
  local A = ipairs
  local L = workspace
  L = {A(L:GetPartBoundsInRadius(x, _c34.DangerRadius, _c53))}
  W = L[1]
  u = L[2]
  N = L[3]
  while true do
    N, o = W(u, N)
    if not N then
      break
    end
    X = o.CanCollide
    V = X
    if X then
      w = A
      C = not o.Anchored
      X = C
      if C then
        X = o.AssemblyLinearVelocity.Magnitude > _c34.DangerSpeed
      end
      A = w
      V = X
    end
    if V then
      A = _0xK("\72\102\115\72\116\113\113\110\105\106")
      o[A] = false
    end
  end
end
    _c72 = function()
  if not _c49 then
    return false
  else
    local u = _c49
    local x = workspace.FallenPartsDestroyHeight + _c34.VoidRescueMargin
    if u.Position.Y <= x + 20 then
      return false
    else
      local L, N, V, X, o
      local W = _c44.Position.Y < x
      if not W then
        o = {ipairs(_c47)}
        u = o[2]
        N = o[3]
        L = o[1]
        while true do
          N, V = L(u, N)
          if not N then
            break
          end
          local w = V.Parent
          X = w
          if w then
            X = V.Position.Y < x
          end
          if X then
            W = true
            break
          end
        end
      end
      if not W then
        return false
      else
        pcall(function()
  _c33:PivotTo(_c49)
end)
        X = {ipairs(_c47)}
        N = X[1]
        o = X[3]
        L = X[2]
        while true do
          o, V = N(L, o)
          if not o then
            break
          end
          if V.Parent then
            V.AssemblyLinearVelocity = Vector3.zero
            V.AssemblyAngularVelocity = Vector3.zero
          end
        end
        _c37 = _c49.Position
        _c48 = _c49
        _c46 = 0
        return true
      end
    end
  end
end
    Iu = game
    zu = Iu:GetService(_0xK("\81\110\108\109\121\110\115\108"))
    _c73 = (RaycastParams.new())
    _c73.FilterType = Enum.RaycastFilterType.Exclude
    _c74 = {}
    _c75 = {[_0xK("\71\113\122\119\74\107\107\106\104\121")] = true, [_0xK("\72\116\113\116\119\72\116\119\119\106\104\121\110\116\115\74\107\107\106\104\121")] = true, [_0xK("\71\113\116\116\114\74\107\107\106\104\121")] = true, [_0xK("\88\122\115\87\102\126\120\74\107\107\106\104\121")] = true, [_0xK("\73\106\117\121\109\84\107\75\110\106\113\105\74\107\107\106\104\121")] = true}
    _c76 = function()
  if not _c34.FallDamageBreaker then
    return
  else
    local x = _c44.AssemblyLinearVelocity
    if x.Y >= -_c34.SoftLandSpeed then
      return
    else
      _c73.FilterDescendantsInstances = {_c33}
      local A = workspace
      if A:Raycast(_c44.Position, Vector3.new(0, -(_c34.SoftLandHeight + 3), 0), _c73) then
        _c44.AssemblyLinearVelocity = (Vector3.new(x.X, -_c34.SoftLandSpeed, x.Z))
      end
      return
    end
  end
end
    _c78 = function()
  local x = not _c34.AntiSitWeld
  local r = x
  if not x then
    r = not _c43
  end
  if r then
    return
  else
    x = _c43.SeatPart
    if x then
      local W = (x:FindFirstChild(_0xK("\88\106\102\121\92\106\113\105")))
      if W then
        pcall(W.Destroy, W)
      end
    end
    return
  end
end
    _c79 = function(_pa1, _pa2, y, D, _pa5, Q)
  local X
  local _c114 = _pa1
  local A = ipairs
  local L = {A(_c47)}
  local r = L[1]
  local W = L[2]
  local N = r
  local u = L[3]
  while true do
    local o
    u, o = N(W, u)
    if not u then
      break
    end
    A = o.Parent
    if A then
      X = function()
  o.CanTouch = not _c114
end
      A = pcall
      A(X)
    end
  end
end
    _c81 = function()
  local L = _c10
  local x = not _c34.AntiFreeze
  local r = x
  if not x then
    x = _c45
    if not _c45 then
      L = _c59()
      x = not L
    end
    r = x
  end
  if r then
    return
  else
    local A, N, W, o
    if os.clock() > _c32 + 1.5 then
      for _, part in ipairs(_c47) do
        if part.Parent then
          pcall(function()
  part.Anchored = false
end)
        end
      end
    end
    if _c34.RestoreWalkSpeed then
      x = _c43
      x = x.WalkSpeed
      A = x > 0
      if A then
        A = x
        _c42 = x
      else
        N = _c43
        L = _0xK("\77\106\102\113\121\109")
        if N[L] > 0 then
          pcall(function()
  _c43.WalkSpeed = _c42
end)
        end
      end
      L = A
      o = _c43.UseJumpPower
      N = o
      if o then
        N = _c43.JumpPower
      end
      W = N
      if not N then
        L = _c43
        W = L.JumpHeight
      end
      if W > 0 then
        _c51 = W
      else
        L = _c43.Health
        if L > 0 then
          L = _0xK("\117\104\102\113\113")
          L = B[L](function()
  if _c43.UseJumpPower then
    _c43.JumpPower = _c51
  else
    _c43.JumpHeight = _c51
  end
end)
        end
      end
    end
    return
  end
end
    _c82 = function()
  if not _c34.AntiCameraLock then
    return
  else
    local W
    local A = workspace.CurrentCamera
    local x = A
    local r = not A
    if A then
      W = not _c43
      if _c43 then
        W = not _c43.Parent
      end
      r = W
    end
    if r then
      return
    else
      A = x.CameraType
      W = A
      local u = A == Enum.CameraType.Scriptable
      r = u
      if not u then
        local L = W == Enum.CameraType.Fixed
        u = L
        if not L then
          local V = W == Enum.CameraType.Attach
          L = V
          if not V then
            local w = W == Enum.CameraType.Watch
            V = w
            if not w then
              V = W == Enum.CameraType.Track
            end
            L = V
          end
          u = L
        end
        r = u
      end
      if r then
        x.CameraType = Enum.CameraType.Custom
      end
      if x.CameraSubject ~= _c43 then
        x.CameraSubject = _c43
      end
      pcall(function()
  if _c23.CameraMode ~= Enum.CameraMode.Classic then
    _c23.CameraMode = Enum.CameraMode.Classic
  end
  if _c23.CameraMinZoomDistance > 0.5 then
    _c23.CameraMinZoomDistance = 0.5
  end
  if _c23.CameraMaxZoomDistance < 20 then
    _c23.CameraMaxZoomDistance = 128
  end
end)
      u = x.FieldOfView < 30
      r = u
      if not u then
        r = x.FieldOfView > 110
      end
      if r then
        x.FieldOfView = 70
      end
      return
    end
  end
end
    _c83 = function(_pa1)
  local W
  local _c113 = _pa1
  local r = not _c35
  if _c35 then
    W = not _c36
    if _c36 then
      W = not _c34.AntiVisualEffects
    end
    r = W
  end
  if r then
    return
  else
    W = _c75[_c113.ClassName]
    r = W
    if W then
      r = not _c74[_c113]
    end
    if r then
      task.defer(function()
  if _c113.Parent then
    pcall(function()
  _c113.Enabled = false
end)
    pcall(_c113.Destroy, _c113)
  end
end)
    end
    return
  end
end
    au = function()
  local x = workspace.CurrentCamera
  if not x then
    return
  else
    local L = {ipairs(x:GetChildren())}
    local W = L[2]
    local N = L[1]
    local u = L[3]
    while true do
      local o
      u, o = N(W, u)
      if not u then
        break
      end
      _c74[o] = true
    end
    _c57(x.ChildAdded, _c83)
    return
  end
end
    _c77 = function(_pa1, _pa2)
  local x = _pa1
  local W = _pa2
  local u = _pa1.AssemblyLinearVelocity
  local N = (Vector3.new(u.X, 0, u.Z))
  local L = false
  if N.Magnitude > _pa2 then
    N = N.Unit * W
    L = true
  end
  local V = math.clamp(u.Y, _c34.VelDownClamp, _c34.VelUpClamp)
  if V ~= u.Y then
    L = true
  end
  if L then
    x.AssemblyLinearVelocity = (Vector3.new(N.X, V, N.Z))
  end
  if x.AssemblyAngularVelocity.Magnitude > _c34.AngularLimit then
    x.AssemblyAngularVelocity = Vector3.zero
  end
end
    _c80 = function(_pa1)
  local W
  local x = _pa1
  local r = not _c36
  if _c36 then
    W = _c45
    if not _c45 then
      W = not _c59()
    end
    r = W
  end
  if r then
    return
  else
    _c65()
    W = (os.clock())
    local u = _c44.CFrame
    local N = u.Position
    if not _c60(N) then
      if _c49 then
        pcall(function()
  _c33:PivotTo(_c49)
end)
        _c44.AssemblyLinearVelocity = Vector3.zero
        _c44.AssemblyAngularVelocity = Vector3.zero
        _c37 = _c49.Position
        _c48 = _c49
      end
      return
    elseif not _c37 then
      _c37 = N
      _c48 = u
      local w = _c49
      local V = w
      if not w then
        V = u
      end
      _c49 = V
      return
    elseif _c72() then
      return
    else
      local C = _c49
      local X = C
      if C then
        X = N.Y < _c49.Position.Y - 600
      end
      if X then
        pcall(function()
  _c33:PivotTo(_c49)
end)
        _c37 = _c49.Position
        _c48 = _c49
        _c46 = 0
        return
      else
        local G, b, q
        local R = math.clamp(x or 0.016666666666667, 0.0083333333333333, 0.25)
        local M = _c34.MoveTolerance
        local d = N - _c37
        local T = (Vector3.new((N - _c37)[_0xK("\93")], 0, (N - _c37)[_0xK("\95")])).Magnitude
        local v = (math.max(_c43.WalkSpeed, 16) * _c34.SpeedMargin + 4) * R + M
        local i = _c34.MaxUpSpeed * R + M
        local p = _c34.MaxDownSpeed * R + M
        local z = T > v
        if T <= v then
          b = d.Y > i
          q = b
          if not b then
            q = -d.Y > p
          end
          z = q
        end
        local I = _c44.AssemblyLinearVelocity
        q = z
        if z then
          q = W < _c32
        end
        if q then
          b = (Vector3.new(I.X, 0, I.Z)).Magnitude > _c34.SpawnFlingSpeed
          q = b
          if not b then
            G = math.abs(I.Y) > _c34.SpawnFlingSpeed * 1.5
            b = G
            if not G then
              b = _c44.AssemblyAngularVelocity.Magnitude > _c34.AngularLimit
            end
            q = b
          end
          if not q then
            z = false
          end
        end
        if z then
          q = workspace.FallenPartsDestroyHeight + _c34.VoidRescueMargin
          b = I.Magnitude < _c34.AcceptMaxSpeed
          local Z = N.Y > q + 300
          local j = _c46 >= _c34.AcceptAfterFrames
          G = j
          if j then
            j = b
            if b then
              j = Z
            end
            G = j
          end
          if G then
            _c46 = 0
            _c37 = N
            _c48 = u
            _c49 = u
          else
            _c44.CFrame = _c48
            _c44.AssemblyLinearVelocity = Vector3.zero
            _c44.AssemblyAngularVelocity = Vector3.zero
          end
          return
        else
          _c46 = 0
          _c37 = N
          _c48 = u
          if _c43.FloorMaterial ~= Enum.Material.Air then
            _c49 = u
          end
          return
        end
      end
    end
  end
end
    _c84 = function(_pa1)
  local C, V, w
  local x = _pa1
  local A = {}
  _c40 = A
  _c31 = {}
  _c47 = {}
  local X = {ipairs(_pa1:GetDescendants())}
  local o = X[3]
  local L = X[2]
  local N = X[1]
  while true do
    o, V = N(L, o)
    if not o then
      break
    end
    _c40[V] = true
    w = A
    C = V:IsA(_0xK("\82\116\121\116\119\59\73"))
    X = C
    if C then
      X = not _c61(V)
    end
    A = w
    if X then
      _c31[V] = {[_0xK("\83\102\114\106")] = V.Name, [_0xK("\85\102\119\106\115\121")] = V.Parent, [_0xK("\85\102\119\121\53")] = V.Part0, [_0xK("\85\102\119\121\54")] = V.Part1, [_0xK("\72\53")] = V.C0, [_0xK("\72\54")] = V.C1}
    end
  end
  X = {ipairs(x:GetChildren())}
  N = X[1]
  o = X[3]
  L = X[2]
  while true do
    o, V = N(L, o)
    if not o then
      break
    end
    w = A
    C = V:IsA(_0xK("\71\102\120\106\85\102\119\121"))
    X = C
    if C then
      X = _c55[V.Name]
    end
    A = w
    if X then
      table.insert(_c47, V)
    end
  end
end
    _c85 = function(_pa1)
  local _c110 = _pa1
  local L = {pairs(_c31)}
  local W = L[2]
  local r = L[1]
  local u = L[3]
  local N = r
  while true do
    u = N(W, u)
    if not u then
      break
    end
    _c56(u.AncestryChanged, function()
  local r = not _c36
  if _c36 then
    local x = _c110 ~= _c33
    if _c110 == _c33 then
      x = _c45
    end
    r = x
  end
  if r then
    return
  else
    task.defer(_c70)
    return
  end
end)
  end
  local o = {ipairs(_c47)}
  W = o[1]
  N = o[3]
  u = o[2]
  while true do
    N, o = W(u, N)
    if not N then
      break
    end
    local _c111 = o
    _c56(_c111.AncestryChanged, function()
  local r = not _c36
  if _c36 then
    local u = _c110 ~= _c33
    local x = u
    if not u then
      x = _c45
    end
    r = x
  end
  if r then
    return
  else
    if _c111.Parent == nil then
      task.defer(function()
  local x = _c110 == _c33
  local r = x
  if x then
    r = _c23.Character == _c110
  end
  if r then
    pcall(function()
  _c111.Parent = _c110
end)
  end
end)
    end
    return
  end
end)
  end
end
    eu = function()
  local x
  local r = not _c36
  if _c36 then
    x = _c45
    if not _c45 then
      x = not _c59()
    end
    r = x
  end
  if r then
    return
  else
    _c65()
    if _c43.Sit then
      _c67()
    end
    if _c43.PlatformStand then
      _c43.PlatformStand = false
    end
    _c71()
    if _c72() then
      return
    else
      x = math.max(_c43.WalkSpeed, 16) * _c34.SpeedMargin + 4
      _c77(_c44, x)
      local L = {ipairs(_c47)}
      local u = L[3]
      local W = L[2]
      local N = L[1]
      while true do
        local o
        u, o = N(W, u)
        if not u then
          break
        end
        local V = o ~= _c44
        if o ~= _c44 then
          V = o.Parent
        end
        if V then
          _c77(o, x)
        end
      end
      _c76()
      _c78()
      return
    end
  end
end
    _c86 = function(_pa1)
  local x = _pa1
  local W = _c38
  _c58()
  local u = _pa1:FindFirstChildOfClass(_0xK("\77\122\114\102\115\116\110\105"))
  local r = u
  if not u then
    r = (x:WaitForChild(_0xK("\77\122\114\102\115\116\110\105"), 10))
  end
  u = r
  local N = x:FindFirstChild(_0xK("\77\122\114\102\115\116\110\105\87\116\116\121\85\102\119\121"))
  r = N
  if not N then
    r = (x:WaitForChild(_0xK("\77\122\114\102\115\116\110\105\87\116\116\121\85\102\119\121"), 10))
  end
  N = r
  r = not _c35
  if _c35 then
    local L = not u
    if u then
      local V = not N
      if N then
        V = W ~= _c38
      end
      L = V
    end
    r = L
  end
  if r then
    return
  else
    _c33 = x
    _c43 = u
    _c44 = N
    _c37 = N.Position
    _c48 = N.CFrame
    _c49 = N.CFrame
    _c46 = 0
    _c32 = os.clock() + _c34.SpawnWindow
    _c53.FilterDescendantsInstances = {x}
    _c45 = false
    if u.MaxHealth < _c34.MaxHealthValue then
      _c39 = u.MaxHealth
    end
    _c84(x)
    local d = _c79
    local p = _c36
    local v = p
    if p then
      v = _c34.AntiSitNoTouch
    end
    d(v)
    _c69(u, x, N)
    d = _c41
    if _c41 then
      d = _c36
    end
    if d then
      u.MaxHealth = _c34.MaxHealthValue
      u.Health = _c34.MaxHealthValue
    end
    _c56(x.DescendantAdded, function(_pa1)
  local x = _pa1
  if _c36 then
    _c64(x)
  end
end)
    _c56(_c21.DescendantAdded, function(_pa1)
  local _c116 = _pa1
  local r = not _c36
  if _c36 then
    local N = not _c33
    local W = N
    if not N then
      W = not _c54[_c116.ClassName]
    end
    r = W
  end
  if r then
    return
  else
    task.defer(function()
  if not _c116.Parent then
    return
  else
    local x = _c116.Part0 ~= nil
    local r = x
    if x then
      x = _c116.Part0
      r = (x:IsDescendantOf(_c33))
    end
    x = r
    local W = _c116.Part1 ~= nil
    r = W
    if W then
      W = _c116.Part1
      r = (W:IsDescendantOf(_c33))
    end
    if x ~= r then
      pcall(_c116.Destroy, _c116)
    end
    return
  end
end)
    return
  end
end)
    local z = {ipairs(x:GetDescendants())}
    local i = z[3]
    v = z[2]
    local T = z[1]
    while true do
      i, p = T(v, i)
      if not i then
        break
      end
      _c64(p)
    end
    _c85(x)
    return
  end
end
    _c57(_c23.CharacterRemoving, function(_pa1)
  if _pa1 == _c33 then
    _c45 = true
    _c37 = nil
    _c48 = nil
    _c49 = nil
  end
end)
    _c57(_c23.CharacterAdded, function(_pa1)
  _c86(_pa1)
end)
    _c87 = nil
    _c88 = nil
    _c89 = nil
    _c90 = nil
    _c91 = nil
    _c92 = nil
    _c93 = function()
  if not _c88 then
    return
  else
    local W = _c88
    local r = _0xK("\89\106\125\121")
    local u = _c36
    if _c36 then
      u = _0xK("\72\77\84\87\37\70\115\121\110\107\113\110\115\108\37\91\54\37\37\55\55\59\54\55\61\54\59\55\37\37\84\83")
    end
    local x = u
    if not u then
      x = _0xK("\72\77\84\87\37\70\115\121\110\107\113\110\115\108\37\91\54\37\37\55\55\59\54\55\61\54\59\55\37\37\84\75\75")
    end
    W[r] = x
    r = _0xK("\71\102\104\112\108\119\116\122\115\105\72\116\113\116\119\56")
    u = _c36
    W = _c88
    if _c36 then
      u = (Color3.fromRGB(24, 155, 96))
    end
    x = u
    if not u then
      x = (Color3.fromRGB(125, 48, 58))
    end
    W[r] = x
    return
  end
end
    _c94 = function(_pa1)
  local x = _pa1
  _c36 = _pa1
  _c66(_pa1)
  if x then
    _c37 = nil
    _c48 = nil
  end
  local L = x
  local u = _c79
  if x then
    L = _c34.AntiSitNoTouch
  end
  u(L)
  _c93()
end
    ;(function()
  local L
  local N = {ipairs({_0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\54"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\55"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\56"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\57"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\58"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\59"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\60"), _0xK("\72\77\84\87\100\70\115\121\110\75\113\110\115\108\100\91\54\61"), _0xK("\72\77\84\87\37\70\115\121\110\107\113\110\115\108\37\91\54")})}
  local W = N[3]
  local r = N[1]
  local x = N[2]
  local u = r
  while true do
    W, L = u(x, W)
    if not W then
      break
    end
    local o = _c24:FindFirstChild(L)
    if o then
      o:Destroy()
    end
  end
  _c87 = (Instance.new(_0xK("\88\104\119\106\106\115\76\122\110")))
  _c87.Name = _0xK("\72\77\84\87\37\70\115\121\110\107\113\110\115\108\37\91\54")
  _c87.ResetOnSpawn = false
  _c87.IgnoreGuiInset = true
  _c87.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  _c87.Parent = _c24
  _c88 = (Instance.new(_0xK("\89\106\125\121\71\122\121\121\116\115")))
  _c88.Name = _0xK("\89\116\108\108\113\106")
  _c88.Size = (UDim2.fromOffset(_c34.ButtonWidth, _c34.ButtonHeight))
  _c88.Position = (UDim2.new(1, -(_c34.ButtonWidth + 16), 0, 18))
  _c88.TextColor3 = (Color3.new(1, 1, 1))
  _c88.BorderSizePixel = 0
  _c88.AutoButtonColor = false
  _c88.Font = Enum.Font.GothamBold
  _c88.TextSize = 12
  _c88.Parent = _c87
  ;(Instance.new(_0xK("\90\78\72\116\119\115\106\119"), _c88)).CornerRadius = (UDim.new(0, 10))
  u = Instance.new(_0xK("\90\78\88\121\119\116\112\106"))
  local A = _0xK("\89\109\110\104\112\115\106\120\120")
  N = _0xK("\89\119\102\115\120\117\102\119\106\115\104\126")
  L = _0xK("\72\116\113\116\119")
  local w = Color3.new(1, 1, 1)
  u[A] = 1
  u[N] = 0.45
  u[L] = w
  u.Parent = _c88
  _c93()
  _c57(_c88.InputBegan, function(_pa1)
  local x = _pa1
  local W = _pa1.UserInputType == Enum.UserInputType.MouseButton1
  local r = W
  if not W then
    r = x.UserInputType == Enum.UserInputType.Touch
  end
  if r then
    _c89 = true
    _c90 = false
    _c91 = x.Position
    _c92 = _c88.Position
  end
end)
  _c57(_c20.InputChanged, function(_pa1)
  local x = _pa1
  if not _c89 then
    return
  else
    local W = x.UserInputType == Enum.UserInputType.MouseMovement
    local r = W
    if not W then
      r = x.UserInputType == Enum.UserInputType.Touch
    end
    if r then
      W = x.Position - _c91
      if W.Magnitude > 6 then
        _c90 = true
      end
      if _c90 then
        local u = workspace.CurrentCamera
        local L = u
        if u then
          L = u.ViewportSize
        end
        r = L
        if not L then
          r = (Vector2.new(1920, 1080))
        end
        L = math.clamp(_c92.X.Offset + W.X, 5, r.X - _c88.AbsoluteSize.X - 5)
        local o = math.clamp(_c92.Y.Offset + W.Y, 5, r.Y - _c88.AbsoluteSize.Y - 5)
        _c88.AnchorPoint = Vector2.zero
        _c88.Position = (UDim2.fromOffset(L, o))
      end
    end
    return
  end
end)
  _c57(_c20.InputEnded, function(_pa1)
  local x = _pa1
  local W = _pa1.UserInputType == Enum.UserInputType.MouseButton1
  local r = W
  if not W then
    r = x.UserInputType == Enum.UserInputType.Touch
  end
  if r then
    r = _c89
    if _c89 then
      r = not _c90
    end
    if r then
      _c94(not _c36)
    end
    _c89 = false
    _c90 = false
    _c91 = nil
    _c92 = nil
  end
end)
  _c57(_c20.InputBegan, function(_pa1, _pa2)
  local x = _pa1
  local r = not _pa2
  if not _pa2 then
    r = x.KeyCode == _c34.ToggleKey
  end
  if r then
    _c94(not _c36)
  end
end)
end)()
    if _c23.Character then
      task.spawn(_c86, _c23.Character)
    end
    Wx = _c57
    Nx = workspace.DescendantAdded
    _l3 = zu.GetChildren
    Wx(Nx, function(_pa1)
  local W
  local _c117 = _pa1
  local r = not _c35
  if _c35 then
    W = not _c36
    if _c36 then
      local o = not _c34.AntiSitWeld
      local N = o
      if not o then
        N = not _c33
      end
      W = N
    end
    r = W
  end
  if r then
    return
  else
    W = _c117.Name ~= _0xK("\88\106\102\121\92\106\113\105")
    r = W
    if not W then
      local u = _c117
      r = not u:IsA(_0xK("\79\116\110\115\121\78\115\120\121\102\115\104\106"))
    end
    if r then
      return
    else
      task.defer(function()
  local x = not _c117.Parent
  local r = x
  if not x then
    r = not _c33
  end
  if r then
    return
  else
    x = _c117.Part0 ~= nil
    r = x
    if x then
      x = _c117.Part0
      r = (x:IsDescendantOf(_c33))
    end
    x = r
    local W = _c117.Part1 ~= nil
    r = W
    if W then
      W = _c117.Part1
      r = (W:IsDescendantOf(_c33))
    end
    W = r
    r = x
    if not x then
      r = W
    end
    if r then
      pcall(_c117.Destroy, _c117)
    end
    return
  end
end)
      return
    end
  end
end)
    _l3 = {ipairs(_l3(zu))}
    _l1 = _l3[3]
    ux = _l3[1]
    Nx = _l3[2]
    while true do
      _l1, _l2 = ux(Nx, _l1)
      if not _l1 then
        break
      end
      _c74[_l2] = true
    end
    _c57(zu.ChildAdded, _c83)
    au()
    Wx = _c57
    Nx = workspace
    Wx(Nx:GetPropertyChangedSignal(_0xK("\72\122\119\119\106\115\121\72\102\114\106\119\102")), au)
    _c57(_c19.PreSimulation, eu)
    _c57(_c19.PostSimulation, _c80)
    pcall(function()
  _c57(_c19.PreAnimation, _c80)
end)
    _c57(_c19.Heartbeat, function(_pa1)
  local x = _pa1
  local r = not _c35
  if _c35 then
    r = not _c36
  end
  if r then
    return
  else
    _c80(x)
    if _c34.RigGuard then
      _c70()
    end
    _c81()
    r = _c41
    if _c41 then
      local W = _c43
      if _c43 then
        local o = _c43.Parent
        local N = o
        if o then
          N = _c43.Health <= 0
        end
        W = N
      end
      r = W
    end
    if r then
      _c68()
    end
    return
  end
end)
    _c57(_c19.RenderStepped, function(_pa1)
  local r = _c36
  local x = _pa1
  if _c36 then
    local W = not _c45
    if not _c45 then
      W = (_c59())
    end
    r = W
  end
  if r then
    _c65()
    if _c43.Sit then
      _c67()
    end
    _c80(x)
    _c82()
  end
end)
    CHOR_UNLOAD = function()
  _c35 = false
  _c36 = false
  pcall(_c66, false)
  pcall(_c79, false)
  _c58()
  local o = {ipairs(_c52)}
  local u = o[2]
  local W = o[1]
  local N = o[3]
  while true do
    local L
    N, L = W(u, N)
    if not N then
      break
    end
    local _c118 = L
    pcall(function()
  _c118:Disconnect()
end)
  end
  _c52 = {}
  if _c87 then
    _c87:Destroy()
  end
  CHOR_UNLOAD = nil
end
    print(_0xK("\96\72\77\84\87\37\70\115\121\110\107\113\110\115\108\37\91\54\98\37\113\116\102\105\106\105\37\37\45\121\102\117\37\103\122\121\121\116\115\37\116\119\37\117\119\106\120\120\37\80\37\121\116\37\121\116\108\108\113\106\46"))
    return
