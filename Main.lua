    Inner.Size=UDim2.new(1,0,1,0); Inner.BackgroundColor3=C.bg; Inner.BackgroundTransparency=0
    Inner.BorderSizePixel=0; Inner.Parent=Outer; guiCorner(Inner,24); guiStroke(Inner,Color3.fromRGB(45,45,62),1.5)
    GuiRefs.inner = Inner

    local BackgroundContainer = Instance.new("Frame")
    BackgroundContainer.Name = "BackgroundContainer"
    BackgroundContainer.Size = UDim2.new(1, 0, 1, 0)
    BackgroundContainer.BackgroundTransparency = 1
    BackgroundContainer.ZIndex = 1
    BackgroundContainer.Parent = Inner
    
    local BgGrad=Instance.new("Frame"); BgGrad.Name="BgGrad"; BgGrad.Size=UDim2.new(1,0,1,0)
    BgGrad.BackgroundColor3=C.bgDark; BgGrad.BorderSizePixel=0; BgGrad.Parent=BackgroundContainer; guiCorner(BgGrad,24)
    local grad=Instance.new("UIGradient"); grad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(40,12,30)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(15,10,18)),ColorSequenceKeypoint.new(1,Color3.fromRGB(35,10,25))}); grad.Rotation=135; grad.Parent=BgGrad
    GuiRefs.bgGrad = BgGrad

    local BackgroundImage = Instance.new("ImageLabel")
    BackgroundImage.Name = "BackgroundImage"
    BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
    BackgroundImage.BackgroundTransparency = 1
    BackgroundImage.Image = "rbxassetid://124475159163140"
    BackgroundImage.ScaleType = Enum.ScaleType.Crop
    BackgroundImage.Visible = false
    BackgroundImage.Parent = BackgroundContainer
    guiCorner(BackgroundImage, 24)
    GuiRefs.backgroundImage = BackgroundImage

    local HeaderFrame=Instance.new("Frame"); HeaderFrame.Name="HeaderFrame"; HeaderFrame.ZIndex=5
    HeaderFrame.Size=UDim2.new(1,0,0,62); HeaderFrame.BackgroundTransparency=1; HeaderFrame.BorderSizePixel=0; HeaderFrame.Parent=Inner

    local TitleLbl=Instance.new("TextLabel"); TitleLbl.ZIndex=6
    TitleLbl.Position=UDim2.new(0,14,0,8)
    TitleLbl.Size=UDim2.new(1,-90,0,22)
    TitleLbl.BackgroundTransparency=1; TitleLbl.Text="CYPHER | hub"
    TitleLbl.TextColor3=C.text; TitleLbl.TextSize=17; TitleLbl.Font=Enum.Font.GothamBlack
    TitleLbl.TextXAlignment=Enum.TextXAlignment.Left; TitleLbl.Parent=HeaderFrame

    local MadeLbl=Instance.new("TextLabel"); MadeLbl.ZIndex=6
    MadeLbl.Position=UDim2.new(0,14,0,32)
    MadeLbl.Size=UDim2.new(0,200,0,14)
    MadeLbl.BackgroundTransparency=1; MadeLbl.Text="Made By Kizzi"
    MadeLbl.TextColor3=C.textDim; MadeLbl.TextSize=10; MadeLbl.Font=Enum.Font.GothamBold
    MadeLbl.TextXAlignment=Enum.TextXAlignment.Left; MadeLbl.Parent=HeaderFrame

    GuiRefs.pingFpsLbl=Instance.new("TextLabel"); GuiRefs.pingFpsLbl.ZIndex=6
    GuiRefs.pingFpsLbl.Position=UDim2.new(0,200,0,32)
    GuiRefs.pingFpsLbl.Size=UDim2.new(0,150,0,14)
    GuiRefs.pingFpsLbl.BackgroundTransparency=1; GuiRefs.pingFpsLbl.Text="Ping: --ms | FPS: --"
    GuiRefs.pingFpsLbl.TextColor3=Color3.fromRGB(200,130,200); GuiRefs.pingFpsLbl.TextSize=9
    GuiRefs.pingFpsLbl.Font=Enum.Font.GothamBold; GuiRefs.pingFpsLbl.TextXAlignment=Enum.TextXAlignment.Left
    GuiRefs.pingFpsLbl.Parent=HeaderFrame

    local HeaderSep=Instance.new("Frame"); HeaderSep.ZIndex=4; HeaderSep.Position=UDim2.new(0,14,0,62)
    HeaderSep.Size=UDim2.new(1,-28,0,1); HeaderSep.BackgroundColor3=C.pink; HeaderSep.BackgroundTransparency=0.7
    HeaderSep.BorderSizePixel=0; HeaderSep.Parent=Inner
    local sepGrad=Instance.new("UIGradient"); sepGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.15,0.3),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(0.85,0.3),NumberSequenceKeypoint.new(1,1)}); sepGrad.Parent=HeaderSep

    local ContentFrame=Instance.new("ScrollingFrame"); ContentFrame.Name="ContentFrame"; ContentFrame.ZIndex=3
    ContentFrame.Size=UDim2.new(1,0,1,-118); ContentFrame.Position=UDim2.new(0,0,0,63)
    ContentFrame.BackgroundTransparency=1; ContentFrame.BorderSizePixel=0; ContentFrame.ScrollBarThickness=2
    ContentFrame.ScrollBarImageColor3=C.pink; ContentFrame.CanvasSize=UDim2.new(0,0,0,0)
    ContentFrame.AutomaticCanvasSize=Enum.AutomaticSize.Y; ContentFrame.Parent=Inner; GuiRefs.contentFrame=ContentFrame
    local CLayout=Instance.new("UIListLayout"); CLayout.SortOrder=Enum.SortOrder.LayoutOrder; CLayout.Padding=UDim.new(0,4); CLayout.Parent=ContentFrame
    local CPad=Instance.new("UIPadding"); CPad.PaddingLeft=UDim.new(0,12); CPad.PaddingRight=UDim.new(0,12); CPad.PaddingTop=UDim.new(0,10); CPad.PaddingBottom=UDim.new(0,8); CPad.Parent=ContentFrame

    local BottomSep=Instance.new("Frame"); BottomSep.ZIndex=3; BottomSep.Position=UDim2.new(0,8,1,-54)
    BottomSep.Size=UDim2.new(1,-16,0,1); BottomSep.BackgroundColor3=C.pink; BottomSep.BackgroundTransparency=0.65
    BottomSep.BorderSizePixel=0; BottomSep.Parent=Inner
    local bsGrad=Instance.new("UIGradient"); bsGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.15,0.2),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(0.85,0.2),NumberSequenceKeypoint.new(1,1)}); bsGrad.Parent=BottomSep

    local TabScroll=Instance.new("ScrollingFrame"); TabScroll.Name="BottomTabBar"; TabScroll.ZIndex=4
    TabScroll.Position=UDim2.new(0,8,1,-53); TabScroll.Size=UDim2.new(1,-16,0,46)
    TabScroll.BackgroundTransparency=1; TabScroll.BorderSizePixel=0; TabScroll.ScrollBarThickness=0
    TabScroll.ScrollingDirection=Enum.ScrollingDirection.X; TabScroll.CanvasSize=UDim2.new(0,0,0,0)
    TabScroll.AutomaticCanvasSize=Enum.AutomaticSize.X; TabScroll.ElasticBehavior=Enum.ElasticBehavior.Never; TabScroll.Parent=Inner; GuiRefs.tabScroll=TabScroll
    local TLayout=Instance.new("UIListLayout"); TLayout.FillDirection=Enum.FillDirection.Horizontal; TLayout.SortOrder=Enum.SortOrder.LayoutOrder; TLayout.Padding=UDim.new(0,4); TLayout.VerticalAlignment=Enum.VerticalAlignment.Center; TLayout.Parent=TabScroll
    local TPad=Instance.new("UIPadding"); TPad.PaddingLeft=UDim.new(0,6); TPad.PaddingRight=UDim.new(0,6); TPad.PaddingTop=UDim.new(0,4); TPad.PaddingBottom=UDim.new(0,4); TPad.Parent=TabScroll
end

-- â”€â”€ KEYBIND CAPTURE â”€â”€
local KeyListen={cb=nil,label=nil}
local KEY_DISPLAY_ALIASES={ButtonA="A",ButtonB="B",ButtonX="X",ButtonY="Y",ButtonR1="RB",ButtonR2="RT",ButtonL1="LB",ButtonL2="LT",DPadUp="Dâ†‘",DPadDown="Dâ†“",DPadLeft="Dâ†",DPadRight="Dâ†’",ButtonStart="â–¶",ButtonSelect="â—€",ButtonR3="RS",ButtonL3="LS",Thumbstick1="L3",Thumbstick2="R3"}
local function prettyKeyName(keyCode) local raw=keyCode.Name; return KEY_DISPLAY_ALIASES[raw] or raw end
local function startKeyListen(labelBtn,onKeySet) KeyListen.cb=onKeySet; KeyListen.label=labelBtn; labelBtn.Text="..."; labelBtn.BackgroundColor3=C.green end
UIS.InputBegan:Connect(function(input,gp)
    if not KeyListen.cb then return end
    local ut=input.UserInputType
    if ut~=Enum.UserInputType.Keyboard and ut~=Enum.UserInputType.Gamepad1 and ut~=Enum.UserInputType.Gamepad2 then return end
    local key=input.KeyCode
    if key==Enum.KeyCode.Escape then if KeyListen.label then KeyListen.label.BackgroundColor3=C.pink end; KeyListen.cb=nil; KeyListen.label=nil; return end
    local cb,lbl=KeyListen.cb,KeyListen.label; KeyListen.cb=nil; KeyListen.label=nil
    if lbl then lbl.Text=prettyKeyName(key); lbl.BackgroundColor3=C.pink end; cb(key)
end)

-- â”€â”€ ROW BUILDERS â”€â”€
local addSectionLabel, addInputRow, addToggleRow, addActionRow
do
    function addSectionLabel(parent,text,order)
        local wrapper=Instance.new("Frame"); wrapper.Size=UDim2.new(1,0,0,22); wrapper.BackgroundTransparency=1; wrapper.LayoutOrder=order; wrapper.Parent=parent
        local L=Instance.new("TextLabel",wrapper); L.Size=UDim2.new(1,0,0,16); L.Position=UDim2.new(0,4,0,0); L.BackgroundTransparency=1; L.Text=text; L.TextColor3=C.textDim; L.TextSize=10; L.Font=Enum.Font.GothamBold; L.TextXAlignment=Enum.TextXAlignment.Left
        local ul=Instance.new("Frame",wrapper); ul.Size=UDim2.new(0,#text*6,0,1); ul.Position=UDim2.new(0,4,0,17); ul.BackgroundColor3=C.pink; ul.BackgroundTransparency=0.5; ul.BorderSizePixel=0; guiCorner(ul,2)
        return L
    end
    function addInputRow(parent,label,value,order,callback)
        local Row=Instance.new("Frame"); Row.Size=UDim2.new(1,0,0,40); Row.BackgroundColor3=C.row; Row.BackgroundTransparency=0.5; Row.BorderSizePixel=0; Row.LayoutOrder=order; Row.Parent=parent; guiCorner(Row,10); guiStroke(Row,C.divider,1)
        local Lbl=Instance.new("TextLabel",Row); Lbl.Size=UDim2.new(0.6,0,0,16); Lbl.Position=UDim2.new(0,12,0,7); Lbl.BackgroundTransparency=1; Lbl.Text=label; Lbl.TextColor3=C.text; Lbl.TextSize=12; Lbl.Font=Enum.Font.GothamBold; Lbl.TextXAlignment=Enum.TextXAlignment.Left
        local ul=Instance.new("Frame",Row); ul.Size=UDim2.new(0,#label*6,0,1); ul.Position=UDim2.new(0,12,0,24); ul.BackgroundColor3=C.pink; ul.BackgroundTransparency=0.5; ul.BorderSizePixel=0; guiCorner(ul,2)
        local BoxContainer=Instance.new("Frame",Row); BoxContainer.ZIndex=6; BoxContainer.Position=UDim2.new(1,-64,0.5,-11); BoxContainer.Size=UDim2.new(0,54,0,22); BoxContainer.BackgroundColor3=C.input; BoxContainer.BackgroundTransparency=0.5; BoxContainer.BorderSizePixel=0; guiCorner(BoxContainer,6); guiStroke(BoxContainer,Color3.fromRGB(55,55,60),1)
        local Box=Instance.new("TextBox",BoxContainer); Box.ZIndex=7; Box.Size=UDim2.new(1,0,1,0); Box.BackgroundTransparency=1; Box.Text=tostring(value); Box.TextColor3=C.text; Box.TextSize=12; Box.Font=Enum.Font.GothamBold; Box.ClearTextOnFocus=false
        Box.FocusLost:Connect(function() local num=tonumber(Box.Text); if num and num>0 then callback(num) else Box.Text=tostring(value) end end)
        local hover=Instance.new("TextButton",Row); hover.Size=UDim2.new(1,0,1,0); hover.BackgroundTransparency=1; hover.Text=""; hover.ZIndex=0
        hover.MouseEnter:Connect(function() tw(Row,{BackgroundTransparency=0.3}) end)
        hover.MouseLeave:Connect(function() tw(Row,{BackgroundTransparency=0.5}) end)
        return Row, Box
    end

    function addToggleRow(parent,label,enabled,order,keybindKey,onToggle)
        local hasKB=keybindKey~=nil
        local Row=Instance.new("Frame"); Row.Size=UDim2.new(1,0,0,hasKB and 54 or 40); Row.BackgroundColor3=C.row; Row.BackgroundTransparency=0.5; Row.BorderSizePixel=0; Row.LayoutOrder=order; Row.Parent=parent; guiCorner(Row,10); guiStroke(Row,C.divider,1)
        local Lbl=Instance.new("TextLabel",Row); Lbl.Size=UDim2.new(0.6,0,0,16); Lbl.Position=UDim2.new(0,12,0,7); Lbl.BackgroundTransparency=1; Lbl.Text=label; Lbl.TextColor3=C.text; Lbl.TextSize=12; Lbl.Font=Enum.Font.GothamBold; Lbl.TextXAlignment=Enum.TextXAlignment.Left
        local ul=Instance.new("Frame",Row); ul.Size=UDim2.new(0,#label*6,0,1); ul.Position=UDim2.new(0,12,0,24); ul.BackgroundColor3=C.pink; ul.BackgroundTransparency=0.5; ul.BorderSizePixel=0; guiCorner(ul,2)
        if hasKB then
            local KBtn=Instance.new("TextButton",Row); KBtn.Size=UDim2.new(0,36,0,16); KBtn.Position=UDim2.new(0,12,1,-20); KBtn.BackgroundColor3=C.pink; KBtn.BackgroundTransparency=0.5; KBtn.BorderSizePixel=0; KBtn.Text=Keys[keybindKey].Name; KBtn.TextColor3=C.white; KBtn.TextSize=9; KBtn.Font=Enum.Font.GothamBold; guiCorner(KBtn,5)
            KBtn.MouseButton1Click:Connect(function() startKeyListen(KBtn,function(newKey) Keys[keybindKey]=newKey; KBtn.Text=prettyKeyName(newKey); scheduleAutoSave() end) end)
        end
        local Track=Instance.new("Frame",Row); Track.Size=UDim2.new(0,36,0,18); Track.Position=UDim2.new(1,-48,0,11); Track.BackgroundColor3=C.pinkDark; Track.BackgroundTransparency=0.5; Track.BorderSizePixel=0; guiCorner(Track,10); guiStroke(Track,C.pinkDim,1)
        local Knob=Instance.new("Frame",Track); Knob.Size=UDim2.new(0,14,0,14); Knob.Position=enabled and UDim2.new(0.5,2,0.5,-7) or UDim2.new(0,2,0.5,-7); Knob.BackgroundColor3=C.pink; Knob.BackgroundTransparency=enabled and 0.3 or 0.5; Knob.BorderSizePixel=0; guiCorner(Knob,7)
        local state=enabled
        local function setV(on)
            state=on
            tw(Knob,{Position=on and UDim2.new(0.5,2,0.5,-7) or UDim2.new(0,2,0.5,-7)})
            tw(Knob,{BackgroundTransparency=on and 0.3 or 0.5})
        end
        local Btn=Instance.new("TextButton",Row); Btn.Size=UDim2.new(0,36,0,18); Btn.Position=UDim2.new(1,-48,0,11); Btn.BackgroundTransparency=1; Btn.Text=""
        Btn.MouseButton1Click:Connect(function()
            state=not state; setV(state); if onToggle then onToggle(state) end
        end)
        local hover=Instance.new("TextButton",Row); hover.Size=UDim2.new(1,0,1,0); hover.BackgroundTransparency=1; hover.Text=""; hover.ZIndex=0
        hover.MouseEnter:Connect(function() tw(Row,{BackgroundTransparency=0.3}) end)
        hover.MouseLeave:Connect(function() tw(Row,{BackgroundTransparency=0.5}) end)
        if keybindKey then GuiToggleSetters[keybindKey] = setV end
        return Row, setV
    end

    function addActionRow(parent,label,keybindKey,onAction,order)
        local Row=Instance.new("Frame"); Row.Size=UDim2.new(1,0,0,44); Row.BackgroundColor3=C.row; Row.BackgroundTransparency=0.5; Row.BorderSizePixel=0; Row.LayoutOrder=order; Row.Parent=parent; guiCorner(Row,10); guiStroke(Row,C.divider,1)
        local Lbl=Instance.new("TextLabel",Row); Lbl.Size=UDim2.new(0.55,0,0,16); Lbl.Position=UDim2.new(0,12,0,8); Lbl.BackgroundTransparency=1; Lbl.Text=label; Lbl.TextColor3=C.text; Lbl.TextSize=12; Lbl.Font=Enum.Font.GothamBold; Lbl.TextXAlignment=Enum.TextXAlignment.Left
        local ul=Instance.new("Frame",Row); ul.Size=UDim2.new(0,#label*6,0,1); ul.Position=UDim2.new(0,12,0,25); ul.BackgroundColor3=C.pink; ul.BackgroundTransparency=0.5; ul.BorderSizePixel=0; guiCorner(ul,2)
        local KBtn=Instance.new("TextButton",Row); KBtn.Size=UDim2.new(0,40,0,24); KBtn.Position=UDim2.new(1,-50,0.5,-12); KBtn.BackgroundColor3=C.pink; KBtn.BackgroundTransparency=0.5; KBtn.BorderSizePixel=0; KBtn.Text=Keys[keybindKey].Name; KBtn.TextColor3=C.white; KBtn.TextSize=10; KBtn.Font=Enum.Font.GothamBold; guiCorner(KBtn,5)
        KBtn.MouseButton1Click:Connect(function() startKeyListen(KBtn,function(newKey) Keys[keybindKey]=newKey; KBtn.Text=prettyKeyName(newKey); scheduleAutoSave() end) end)
        local ActionBtn=Instance.new("TextButton",Row); ActionBtn.Size=UDim2.new(0.55,0,1,0); ActionBtn.BackgroundTransparency=1; ActionBtn.Text=""; ActionBtn.MouseButton1Click:Connect(onAction)
        local hover=Instance.new("TextButton",Row); hover.Size=UDim2.new(1,0,1,0); hover.BackgroundTransparency=1; hover.Text=""; hover.ZIndex=0
        hover.MouseEnter:Connect(function() tw(Row,{BackgroundTransparency=0.3}) end)
        hover.MouseLeave:Connect(function() tw(Row,{BackgroundTransparency=0.5}) end)
        return Row
    end
end

-- â”€â”€ TABS â”€â”€
local TabRefs={contents={},btns={},underlines={},active="Speed",list={"Speed","Mechanics","Movement","Utils","Settings"}}
do
    for _,name in pairs(TabRefs.list) do
        local page=Instance.new("Frame"); page.Size=UDim2.new(1,0,1,0); page.BackgroundTransparency=1; page.Visible=(name=="Speed"); page.Parent=GuiRefs.contentFrame; TabRefs.contents[name]=page
        local layout=Instance.new("UIListLayout"); layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,4); layout.Parent=page
    end
end

-- â”€â”€ SPEED PAGE â”€â”€
do
    local sp=TabRefs.contents["Speed"]
    addSectionLabel(sp,"SPEED CONFIGURATION",0)
    addInputRow(sp,"Normal Speed",State.normalSpeed,1,function(v) State.normalSpeed=v; scheduleAutoSave() end)
    addInputRow(sp,"Carry Speed",State.carrySpeed,2,function(v) State.carrySpeed=v; scheduleAutoSave() end)
    addSectionLabel(sp,"LAGGER MODE",3)
    addInputRow(sp,"Lagger Normal Speed",State.laggerNormalSpeed,4,function(v) State.laggerNormalSpeed=v; scheduleAutoSave() end)
    addInputRow(sp,"Lagger Carry Speed",State.laggerCarrySpeed,5,function(v) State.laggerCarrySpeed=v; scheduleAutoSave() end)
    addSectionLabel(sp,"CONTROLS",6)
    addToggleRow(sp,"Carry Mode",State.speedToggled,7,"speed",function(on) State.speedToggled=on; scheduleAutoSave(); updateFloatingButtons() end)
    addToggleRow(sp,"Lagger Mode",State.laggerModeEnabled,8,"laggerToggle",function(on) State.laggerModeEnabled=on; scheduleAutoSave(); updateFloatingButtons() end)
    addToggleRow(sp,"Auto Switch (Enemy Base)",State.autoBaseSpeedEnabled,9,"autoBaseSpeed",function(on)
        State.autoBaseSpeedEnabled = on
        if on then startAutoBaseSpeed() else stopAutoBaseSpeed() end
        scheduleAutoSave()
    end)
end

-- â”€â”€ MECHANICS PAGE â”€â”€
do
    local mp=TabRefs.contents["Mechanics"]
    addSectionLabel(mp,"AUTO GRAB",0)
    addToggleRow(mp,"Auto Grab",CONFIG.AUTO_STEAL_ENABLED,1,nil,function(on) CONFIG.AUTO_STEAL_ENABLED=on; if on then startAutoSteal() else stopAutoSteal() end; scheduleAutoSave() end)
    addInputRow(mp,"Scan Range",CONFIG.PRIME_RANGE,2,function(v) CONFIG.PRIME_RANGE=math.clamp(math.floor(v),5,300); scheduleAutoSave() end)
    addSectionLabel(mp,"COMBAT",3)
    addToggleRow(mp,"Auto Bat",State.circleEnabled,4,"circle",function(on) setCircleState(on) end)
    addSectionLabel(mp,"DEFENSE",5)
    addToggleRow(mp,"Anti Ragdoll",State.antiRagdollEnabled,6,nil,function(on) State.antiRagdollEnabled=on; if on then startAntiRagdoll() else stopAntiRagdoll() end; scheduleAutoSave() end)
    addToggleRow(mp,"Medusa Counter",State.medusaCounterEnabled,7,nil,function(on) State.medusaCounterEnabled=on; if on then setupMedusaCounter(LP.Character) else stopMedusaCounter() end; scheduleAutoSave() end)
end

-- â”€â”€ MOVEMENT PAGE â”€â”€
do
    local mv = TabRefs.contents["Movement"]
    addSectionLabel(mv, "JUMP", 0)
    addToggleRow(mv, "Infinite Jump", State.infJumpEnabled, 1, nil, function(on) setInfJumpInternal(on) end)
    addSectionLabel(mv, "TELEPORT", 2)
    addActionRow(mv, "TP Up", "tpUp", function() tpUp() end, 3)
    addActionRow(mv, "TP Down", "tpDown", function() tpDown() end, 4)
    addToggleRow(mv, "Auto Dodge", State.doubleJumpTpEnabled, 5, "doubleJumpTp", function(on) setAutoDodgeState(on) end)
    addSectionLabel(mv, "ANIMATIONS", 6)
    addToggleRow(mv, "Tryhard Anim", State.animEnabled, 7, nil, function(on) State.animEnabled = on; if on then startAnimToggle() else stopAnimToggle() end; scheduleAutoSave() end)
    addToggleRow(mv, "Zombie", State.zombieModeEnabled, 8, nil, function(on) setZombieMode(on) end)
end

-- â”€â”€ UTILS PAGE â”€â”€
local BypassGuiRef = nil  

do
    local ut = TabRefs.contents["Utils"]
    local orderCounter = 0
    
    addSectionLabel(ut, "ACTIONS", orderCounter); orderCounter = orderCounter + 1
    addActionRow(ut, "Drop Brainrot", "dropBrainrot", function() runDropBrainrot() end, orderCounter); orderCounter = orderCounter + 1
    addActionRow(ut, "TP Down", "tpDown", function() tpDown() end, orderCounter); orderCounter = orderCounter + 1
    
    addSectionLabel(ut, "VISUAL", orderCounter); orderCounter = orderCounter + 1
    addToggleRow(ut, "Purple Sky", State.purpleSkyEnabled, orderCounter, nil, function(on) 
        State.purpleSkyEnabled = on
        applyPurpleSky(on)
        scheduleAutoSave()
    end); orderCounter = orderCounter + 1
    
    addSectionLabel(ut, "FLOATING BUTTONS", orderCounter); orderCounter = orderCounter + 1
    addToggleRow(ut, "Show Side Buttons", State.floatingBtnsVisible, orderCounter, nil, function(on) 
        applyFloatingBtnsVisibility(on) 
    end); orderCounter = orderCounter + 1
    
    addSectionLabel(ut, "STRETCH RESOLUTION", orderCounter); orderCounter = orderCounter + 1
    local stretchRow, stretchSetter = addToggleRow(ut, "Stretch Rez", State.stretchRezEnabled, orderCounter, nil, function(on)
        State.stretchRezEnabled = on
        applyStretchRez(on)
        scheduleAutoSave()
    end); orderCounter = orderCounter + 1
    
    addSectionLabel(ut, "SPEED BYPASS GUI", orderCounter); orderCounter = orderCounter + 1
    
    local bypassRow=Instance.new("Frame"); bypassRow.Size=UDim2.new(1,0,0,40); bypassRow.BackgroundColor3=C.row; bypassRow.BackgroundTransparency=0.5; bypassRow.BorderSizePixel=0; bypassRow.LayoutOrder=orderCounter; bypassRow.Parent=ut; guiCorner(bypassRow,10); guiStroke(bypassRow,C.divider,1); orderCounter = orderCounter + 1
    local bypassLbl=Instance.new("TextLabel",bypassRow); bypassLbl.Size=UDim2.new(0.6,0,0,16); bypassLbl.Position=UDim2.new(0,12,0,7); bypassLbl.BackgroundTransparency=1; bypassLbl.Text="Show Bypass GUI"; bypassLbl.TextColor3=C.text; bypassLbl.TextSize=12; bypassLbl.Font=Enum.Font.GothamBold; bypassLbl.TextXAlignment=Enum.TextXAlignment.Left
    local bypassUl=Instance.new("Frame",bypassRow); bypassUl.Size=UDim2.new(0,90,0,1); bypassUl.Position=UDim2.new(0,12,0,24); bypassUl.BackgroundColor3=C.pink; bypassUl.BackgroundTransparency=0.5; bypassUl.BorderSizePixel=0; guiCorner(bypassUl,2)
    local bypassTrack=Instance.new("Frame",bypassRow); bypassTrack.Size=UDim2.new(0,36,0,18); bypassTrack.Position=UDim2.new(1,-48,0,11); bypassTrack.BackgroundColor3=C.pinkDark; bypassTrack.BackgroundTransparency=0.5; bypassTrack.BorderSizePixel=0; guiCorner(bypassTrack,10); guiStroke(bypassTrack,C.pinkDim,1)
    local bypassKnob=Instance.new("Frame",bypassTrack); bypassKnob.Size=UDim2.new(0,14,0,14); bypassKnob.BackgroundColor3=C.pink; bypassKnob.BorderSizePixel=0; guiCorner(bypassKnob,7)
    local function refreshBypassKnob(on)
        bypassKnob.Position = on and UDim2.new(0.5,2,0.5,-7) or UDim2.new(0,2,0.5,-7)
        bypassKnob.BackgroundTransparency = on and 0.3 or 0.5
    end
    refreshBypassKnob(State.bypassGuiVisible)
    local bypassBtn=Instance.new("TextButton",bypassRow); bypassBtn.Size=UDim2.new(0,36,0,18); bypassBtn.Position=UDim2.new(1,-48,0,11); bypassBtn.BackgroundTransparency=1; bypassBtn.Text=""
    bypassBtn.MouseButton1Click:Connect(function()
        State.bypassGuiVisible = not State.bypassGuiVisible
        refreshBypassKnob(State.bypassGuiVisible)
        if BypassGuiRef then BypassGuiRef.Enabled = State.bypassGuiVisible end
        scheduleAutoSave()
    end)
    local bypassHover=Instance.new("TextButton",bypassRow); bypassHover.Size=UDim2.new(1,0,1,0); bypassHover.BackgroundTransparency=1; bypassHover.Text=""; bypassHover.ZIndex=0
    bypassHover.MouseEnter:Connect(function() tw(bypassRow,{BackgroundTransparency=0.3}) end)
    bypassHover.MouseLeave:Connect(function() tw(bypassRow,{BackgroundTransparency=0.5}) end)
end

-- â”€â”€ SETTINGS PAGE â”€â”€
local function applyFOV(v)
    pcall(function() workspace.CurrentCamera.FieldOfView = v end)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    applyFOV(State.fov)
end)

do
    local sg=TabRefs.contents["Settings"]
    addSectionLabel(sg,"PERFORMANCE",0)
    addToggleRow(sg,"FPS Boost",State.fpsBoostEnabled,1,nil,function(on) State.fpsBoostEnabled=on; if on then applyFPSBoost() end; scheduleAutoSave() end)
    addSectionLabel(sg,"INSTANT RESET",2)
    addActionRow(sg,"Instant Reset","instaReset",function() instaReset() end,3)
    addSectionLabel(sg,"GUI",4)
    local guiRow=Instance.new("Frame"); guiRow.Size=UDim2.new(1,0,0,44); guiRow.BackgroundColor3=C.row; guiRow.BackgroundTransparency=0.5; guiRow.BorderSizePixel=0; guiRow.LayoutOrder=5; guiRow.Parent=sg; guiCorner(guiRow,10); guiStroke(guiRow,C.divider,1)
    local guiRowLbl=Instance.new("TextLabel",guiRow); guiRowLbl.Size=UDim2.new(0.6,0,0,16); guiRowLbl.Position=UDim2.new(0,12,0,8); guiRowLbl.BackgroundTransparency=1; guiRowLbl.Text="Hide GUI Key"; guiRowLbl.TextColor3=C.text; guiRowLbl.TextSize=12; guiRowLbl.Font=Enum.Font.GothamBold; guiRowLbl.TextXAlignment=Enum.TextXAlignment.Left
    local guiUl=Instance.new("Frame",guiRow); guiUl.Size=UDim2.new(0,70,0,1); guiUl.Position=UDim2.new(0,12,0,25); guiUl.BackgroundColor3=C.pink; guiUl.BackgroundTransparency=0.5; guiUl.BorderSizePixel=0; guiCorner(guiUl,2)
    local guiKBtn=Instance.new("TextButton",guiRow); guiKBtn.Size=UDim2.new(0,50,0,24); guiKBtn.Position=UDim2.new(1,-58,0.5,-12); guiKBtn.BackgroundColor3=C.pink; guiKBtn.BackgroundTransparency=0.5; guiKBtn.BorderSizePixel=0; guiKBtn.Text=Keys.guiHide.Name; guiKBtn.TextColor3=C.white; guiKBtn.TextSize=9; guiKBtn.Font=Enum.Font.GothamBold; guiCorner(guiKBtn,5)
    guiKBtn.MouseButton1Click:Connect(function() startKeyListen(guiKBtn,function(newKey) Keys.guiHide=newKey; guiKBtn.Text=prettyKeyName(newKey); scheduleAutoSave() end) end)

    addSectionLabel(sg,"FIELD OF VIEW",6)
    local _, fovBox = addInputRow(sg,"FOV",State.fov,7,function(v)
        local clamped = math.clamp(math.floor(v), 70, 120)
        State.fov = clamped
        applyFOV(clamped)
        scheduleAutoSave()
    end)

    addToggleRow(sg, "Background", State.backgroundEnabled, 8, nil, function(on)
        State.backgroundEnabled = on
        if GuiRefs.backgroundImage and GuiRefs.bgGrad then
            GuiRefs.backgroundImage.Visible = on
            GuiRefs.bgGrad.Visible = not on
        end
        scheduleAutoSave()
    end)

    local cfgLbl=Instance.new("TextLabel"); cfgLbl.Size=UDim2.new(1,0,0,18); cfgLbl.BackgroundTransparency=1; cfgLbl.Text="Config auto-saves on every change"; cfgLbl.TextColor3=C.textMuted; cfgLbl.TextSize=9; cfgLbl.Font=Enum.Font.Gotham; cfgLbl.LayoutOrder=9; cfgLbl.Parent=sg
    local cfgFileLbl=Instance.new("TextLabel"); cfgFileLbl.Size=UDim2.new(1,0,0,16); cfgFileLbl.BackgroundTransparency=1; cfgFileLbl.Text="File: CypherConfig.json"; cfgFileLbl.TextColor3=C.pink; cfgFileLbl.TextSize=9; cfgFileLbl.Font=Enum.Font.Gotham; cfgFileLbl.LayoutOrder=10; cfgFileLbl.Parent=sg
end

-- â”€â”€ TAB BUTTONS â”€â”€
do
    for i,name in ipairs(TabRefs.list) do
        local wrapper=Instance.new("Frame"); wrapper.Size=UDim2.new(0,74,0,38); wrapper.BackgroundTransparency=1; wrapper.LayoutOrder=i; wrapper.Parent=GuiRefs.tabScroll
        local btn=Instance.new("TextButton",wrapper); btn.Size=UDim2.new(1,0,0,30); btn.BackgroundTransparency=1; btn.Text=name; btn.TextColor3=(name=="Speed") and C.white or C.textMuted; btn.TextSize=12; btn.Font=Enum.Font.GothamBold
        local underline=Instance.new("Frame",wrapper); underline.Size=UDim2.new(0.7,0,0,2); underline.Position=UDim2.new(0.15,0,1,-3); underline.BackgroundColor3=C.pink; underline.BackgroundTransparency=(name=="Speed") and 0 or 1; underline.BorderSizePixel=0; guiCorner(underline,2)
        TabRefs.btns[name]=btn; TabRefs.underlines[name]=underline
        btn.MouseButton1Click:Connect(function()
            for _,f in pairs(TabRefs.contents) do f.Visible=false end
            TabRefs.contents[name].Visible=true; TabRefs.active=name
            for n,b in pairs(TabRefs.btns) do local active=(n==name); tw(b,{TextColor3=active and C.white or C.textMuted}); tw(TabRefs.underlines[n],{BackgroundTransparency=active and 0 or 1}) end
        end)
        btn.MouseEnter:Connect(function() if TabRefs.active~=name then tw(btn,{TextColor3=C.textDim}) end end)
        btn.MouseLeave:Connect(function() if TabRefs.active~=name then tw(btn,{TextColor3=C.textMuted}) end end)
    end
end

-- â”€â”€ SPEED BYPASS GUI â”€â”€
local function createSpeedBypassGUI()
    local DEPTH=296
    local SBC={Keybind="V",Power=90000,Version="V1",LaggerKeybind="L",LaggerVersion="V1"}
    local SBState={running=false,bomb=nil,spamThread=nil,laggerRunning=false,laggerBomb=nil,laggerThread=nil}
    local VERSION_WAIT={V1=0.1265,V2=0.12}
    local LAGGER_PRESETS={V1={power=400000,wait=0.34,depth=296},V2={power=55000,wait=0.17,depth=296}}
    local SBUI={}; local updateUI
    local function buildBomb(power,depth) local mt={}; local st={}; table.insert(st,{}); local z=st[1]; for i=1,depth do local t={}; table.insert(z,t); z=t end; for i=1,math.floor(power/(depth+2)) do table.insert(mt,st) end; return mt end
    local function startBypass() if SBState.running then return end; SBState.running=true; NetworkClient:SetOutgoingKBPSLimit(math.huge); SBState.bomb=buildBomb(SBC.Power,DEPTH); local waitTime=VERSION_WAIT[SBC.Version]; SBState.spamThread=task.spawn(function() while SBState.running do pcall(function() game.RobloxReplicatedStorage.SetPlayerBlockList:FireServer(SBState.bomb) end); task.wait(waitTime) end end) end
    local function stopBypass() if not SBState.running then return end; SBState.running=false; if SBState.spamThread then task.cancel(SBState.spamThread) end; SBState.bomb=nil; if not SBState.laggerRunning then NetworkClient:SetOutgoingKBPSLimit(0) end end
    local function toggleBypass() if SBState.running then stopBypass() else startBypass() end; updateUI() end
    local function restartBypass() if SBState.running then stopBypass(); task.wait(0.1); startBypass() end end
    local function startLagger() if SBState.laggerRunning then return end; SBState.laggerRunning=true; NetworkClient:SetOutgoingKBPSLimit(math.huge); local preset=LAGGER_PRESETS[SBC.LaggerVersion]; SBState.laggerBomb=buildBomb(preset.power,preset.depth); local waitTime=preset.wait; SBState.laggerThread=task.spawn(function() while SBState.laggerRunning do pcall(function() game.RobloxReplicatedStorage.SetPlayerBlockList:FireServer(SBState.laggerBomb) end); task.wait(waitTime) end end) end
    local function stopLagger() if not SBState.laggerRunning then return end; SBState.laggerRunning=false; if SBState.laggerThread then task.cancel(SBState.laggerThread) end; SBState.laggerBomb=nil; if not SBState.running then NetworkClient:SetOutgoingKBPSLimit(0) end end
    local function toggleLaggerBypass() if SBState.laggerRunning then stopLagger() else startLagger() end; updateUI() end
    local function restartLagger() if SBState.laggerRunning then stopLagger(); task.wait(0.1); startLagger() end end

    function updateUI()
        if SBUI.btog then SBUI.btog.Text=(SBState.running and "Stop" or "Start").." ["..SBC.Keybind.."]"; SBUI.btog.BackgroundColor3=SBState.running and C.green or C.pink end
        if SBUI.vLabel then SBUI.vLabel.Text="Version: "..SBC.Version end
        if SBUI.v1 and SBUI.v2 then SBUI.v1.BackgroundColor3=SBC.Version=="V1" and C.pink or C.pinkDark; SBUI.v1.BackgroundTransparency=SBC.Version=="V1" and 0.3 or 0.5; SBUI.v2.BackgroundColor3=SBC.Version=="V2" and C.pink or C.pinkDark; SBUI.v2.BackgroundTransparency=SBC.Version=="V2" and 0.3 or 0.5 end
        if SBUI.lagBtn then SBUI.lagBtn.Text=(SBState.laggerRunning and "Stop" or "Start").." Lagger"; SBUI.lagBtn.BackgroundColor3=SBState.laggerRunning and C.green or C.pink end
        if SBUI.lvLabel then SBUI.lvLabel.Text="Lagger: "..SBC.LaggerVersion end
        if SBUI.lv1 and SBUI.lv2 then SBUI.lv1.BackgroundColor3=SBC.LaggerVersion=="V1" and C.pink or C.pinkDark; SBUI.lv1.BackgroundTransparency=SBC.LaggerVersion=="V1" and 0.3 or 0.5; SBUI.lv2.BackgroundColor3=SBC.LaggerVersion=="V2" and C.pink or C.pinkDark; SBUI.lv2.BackgroundTransparency=SBC.LaggerVersion=="V2" and 0.3 or 0.5 end
    end

    local bg=Instance.new("ScreenGui"); bg.Name="CypherBypassGUI"; bg.ResetOnSpawn=false; bg.Enabled=State.bypassGuiVisible; bg.Parent=PlayerGui
    BypassGuiRef = bg

    local bm=Instance.new("Frame",bg); bm.Size=UDim2.new(0,200,0,270); bm.Position=UDim2.new(1,-210,0.5,-135); bm.BackgroundColor3=C.bgDark; bm.BackgroundTransparency=0.1; bm.BorderSizePixel=0; bm.ClipsDescendants=true; guiCorner(bm,16); guiStroke(bm,Color3.fromRGB(45,45,62),1.5); makeDraggable(bm)
    local bmGrad=Instance.new("UIGradient",bm); bmGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(40,12,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(15,10,18))}); bmGrad.Rotation=135
    local bh=Instance.new("Frame",bm); bh.Size=UDim2.new(1,0,0,38); bh.BackgroundColor3=C.bgDark; bh.BackgroundTransparency=0.4; bh.BorderSizePixel=0; guiCorner(bh,16)
    local bhFill=Instance.new("Frame",bh); bhFill.Size=UDim2.new(1,0,0,16); bhFill.Position=UDim2.new(0,0,1,-16); bhFill.BackgroundColor3=C.bgDark; bhFill.BackgroundTransparency=0.4; bhFill.BorderSizePixel=0
    local bt=Instance.new("TextLabel",bh); bt.Size=UDim2.new(1,-40,1,0); bt.Position=UDim2.new(0,10,0,0); bt.BackgroundTransparency=1; bt.Text="Speed Bypass"; bt.TextColor3=C.text; bt.TextSize=12; bt.Font=Enum.Font.GothamBlack; bt.TextXAlignment=Enum.TextXAlignment.Left
    local bSep=Instance.new("Frame",bm); bSep.Size=UDim2.new(1,-20,0,1); bSep.Position=UDim2.new(0,10,0,38); bSep.BackgroundColor3=C.pink; bSep.BackgroundTransparency=0.6; bSep.BorderSizePixel=0
    local y=46
    local function bRow(h) local f=Instance.new("Frame",bm); f.Size=UDim2.new(0.84,0,0,h); f.Position=UDim2.new(0.08,0,0,y); f.BackgroundColor3=C.row; f.BackgroundTransparency=0.5; f.BorderSizePixel=0; guiCorner(f,8); guiStroke(f,C.divider,1); y=y+h+6; return f end
    local function bBtn(text,h,pink) local f=Instance.new("TextButton",bm); f.Size=UDim2.new(0.84,0,0,h); f.Position=UDim2.new(0.08,0,0,y); f.BackgroundColor3=pink and C.pink or C.row; f.BackgroundTransparency=0.4; f.BorderSizePixel=0; f.Text=text; f.TextColor3=C.white; f.TextSize=12; f.Font=Enum.Font.GothamBold; guiCorner(f,8); guiStroke(f,C.divider,1); y=y+h+6; return f end

    SBUI.btog=bBtn("Start [V]",28,true); SBUI.btog.MouseButton1Click:Connect(toggleBypass)
    local vRow=bRow(28); SBUI.vLabel=Instance.new("TextLabel",vRow); SBUI.vLabel.Size=UDim2.new(0.55,0,1,0); SBUI.vLabel.Position=UDim2.new(0,8,0,0); SBUI.vLabel.BackgroundTransparency=1; SBUI.vLabel.Text="Version: V1"; SBUI.vLabel.TextColor3=C.text; SBUI.vLabel.TextSize=10; SBUI.vLabel.Font=Enum.Font.Gotham; SBUI.vLabel.TextXAlignment=Enum.TextXAlignment.Left
    SBUI.v1=Instance.new("TextButton",vRow); SBUI.v1.Size=UDim2.new(0.2,0,0.7,0); SBUI.v1.Position=UDim2.new(0.56,0,0.15,0); SBUI.v1.BackgroundColor3=C.pink; SBUI.v1.BackgroundTransparency=0.3; SBUI.v1.Text="V1"; SBUI.v1.TextColor3=C.white; SBUI.v1.TextSize=9; SBUI.v1.Font=Enum.Font.GothamBold; SBUI.v1.BorderSizePixel=0; guiCorner(SBUI.v1,4); SBUI.v1.MouseButton1Click:Connect(function() SBC.Version="V1"; updateUI(); restartBypass() end)
    SBUI.v2=Instance.new("TextButton",vRow); SBUI.v2.Size=UDim2.new(0.2,0,0.7,0); SBUI.v2.Position=UDim2.new(0.77,0,0.15,0); SBUI.v2.BackgroundColor3=C.pinkDark; SBUI.v2.BackgroundTransparency=0.5; SBUI.v2.Text="V2"; SBUI.v2.TextColor3=C.white; SBUI.v2.TextSize=9; SBUI.v2.Font=Enum.Font.GothamBold; SBUI.v2.BorderSizePixel=0; guiCorner(SBUI.v2,4); SBUI.v2.MouseButton1Click:Connect(function() SBC.Version="V2"; updateUI(); restartBypass() end)
    local pwRow=bRow(28); local pwLbl=Instance.new("TextLabel",pwRow); pwLbl.Size=UDim2.new(0.5,0,1,0); pwLbl.Position=UDim2.new(0,8,0,0); pwLbl.BackgroundTransparency=1; pwLbl.Text="Power"; pwLbl.TextColor3=C.text; pwLbl.TextSize=10; pwLbl.Font=Enum.Font.Gotham; pwLbl.TextXAlignment=Enum.TextXAlignment.Left
    local pwBox=Instance.new("TextBox",pwRow); pwBox.Size=UDim2.new(0.4,0,0.7,0); pwBox.Position=UDim2.new(0.56,0,0.15,0); pwBox.BackgroundColor3=C.input; pwBox.BackgroundTransparency=0.5; pwBox.BorderSizePixel=0; pwBox.Text=tostring(SBC.Power); pwBox.TextColor3=C.white; pwBox.TextSize=10; pwBox.Font=Enum.Font.GothamBold; pwBox.ClearTextOnFocus=false; guiCorner(pwBox,4); guiStroke(pwBox,C.divider,1)
    pwBox.FocusLost:Connect(function() local v=tonumber(pwBox.Text); if v then v=math.clamp(math.floor(v),10000,120000); SBC.Power=v; pwBox.Text=tostring(v); restartBypass() else pwBox.Text=tostring(SBC.Power) end end)
    local kbRow=bRow(24); local kbLbl=Instance.new("TextLabel",kbRow); kbLbl.Size=UDim2.new(0.55,0,1,0); kbLbl.Position=UDim2.new(0,8,0,0); kbLbl.BackgroundTransparency=1; kbLbl.Text="Keybind"; kbLbl.TextColor3=C.text; kbLbl.TextSize=10; kbLbl.Font=Enum.Font.Gotham; kbLbl.TextXAlignment=Enum.TextXAlignment.Left
    local kbBtn=Instance.new("TextButton",kbRow); kbBtn.Size=UDim2.new(0.3,0,0.7,0); kbBtn.Position=UDim2.new(0.62,0,0.15,0); kbBtn.BackgroundColor3=C.pink; kbBtn.BackgroundTransparency=0.4; kbBtn.Text=SBC.Keybind; kbBtn.TextColor3=C.white; kbBtn.TextSize=9; kbBtn.Font=Enum.Font.GothamBold; kbBtn.BorderSizePixel=0; guiCorner(kbBtn,4)
    kbBtn.MouseButton1Click:Connect(function() startKeyListen(kbBtn,function(nk) SBC.Keybind=nk.Name; kbBtn.Text=prettyKeyName(nk); updateUI() end) end)
    SBUI.lagBtn=bBtn("Start Lagger",28,true); SBUI.lagBtn.MouseButton1Click:Connect(toggleLaggerBypass)
    local lvRow=bRow(28); SBUI.lvLabel=Instance.new("TextLabel",lvRow); SBUI.lvLabel.Size=UDim2.new(0.5,0,1,0); SBUI.lvLabel.Position=UDim2.new(0,8,0,0); SBUI.lvLabel.BackgroundTransparency=1; SBUI.lvLabel.Text="Lagger: V1"; SBUI.lvLabel.TextColor3=C.text; SBUI.lvLabel.TextSize=10; SBUI.lvLabel.Font=Enum.Font.Gotham; SBUI.lvLabel.TextXAlignment=Enum.TextXAlignment.Left
    SBUI.lv1=Instance.new("TextButton",lvRow); SBUI.lv1.Size=UDim2.new(0.2,0,0.7,0); SBUI.lv1.Position=UDim2.new(0.56,0,0.15,0); SBUI.lv1.BackgroundColor3=C.pink; SBUI.lv1.BackgroundTransparency=0.3; SBUI.lv1.Text="V1"; SBUI.lv1.TextColor3=C.white; SBUI.lv1.TextSize=9; SBUI.lv1.Font=Enum.Font.GothamBold; SBUI.lv1.BorderSizePixel=0; guiCorner(SBUI.lv1,4); SBUI.lv1.MouseButton1Click:Connect(function() SBC.LaggerVersion="V1"; updateUI(); restartLagger() end)
    SBUI.lv2=Instance.new("TextButton",lvRow); SBUI.lv2.Size=UDim2.new(0.2,0,0.7,0); SBUI.lv2.Position=UDim2.new(0.77,0,0.15,0); SBUI.lv2.BackgroundColor3=C.pinkDark; SBUI.lv2.BackgroundTransparency=0.5; SBUI.lv2.Text="V2"; SBUI.lv2.TextColor3=C.white; SBUI.lv2.TextSize=9; SBUI.lv2.Font=Enum.Font.GothamBold; SBUI.lv2.BorderSizePixel=0; guiCorner(SBUI.lv2,4); SBUI.lv2.MouseButton1Click:Connect(function() SBC.LaggerVersion="V2"; updateUI(); restartLagger() end)
    local lkRow=bRow(24); local lkLbl=Instance.new("TextLabel",lkRow); lkLbl.Size=UDim2.new(0.55,0,1,0); lkLbl.Position=UDim2.new(0,8,0,0); lkLbl.BackgroundTransparency=1; lkLbl.Text="Lagger Key"; lkLbl.TextColor3=C.text; lkLbl.TextSize=10; lkLbl.Font=Enum.Font.Gotham; lkLbl.TextXAlignment=Enum.TextXAlignment.Left
    local lkBtn=Instance.new("TextButton",lkRow); lkBtn.Size=UDim2.new(0.3,0,0.7,0); lkBtn.Position=UDim2.new(0.62,0,0.15,0); lkBtn.BackgroundColor3=C.pink; lkBtn.BackgroundTransparency=0.4; lkBtn.Text=SBC.LaggerKeybind; lkBtn.TextColor3=C.white; lkBtn.TextSize=9; lkBtn.Font=Enum.Font.GothamBold; lkBtn.BorderSizePixel=0; guiCorner(lkBtn,4)
    lkBtn.MouseButton1Click:Connect(function() startKeyListen(lkBtn,function(nk) SBC.LaggerKeybind=nk.Name; lkBtn.Text=prettyKeyName(nk); updateUI() end) end)

    updateUI()
    local bypassKeyConn
    bypassKeyConn=UIS.InputBegan:Connect(function(input,gp)
        if gp or KeyListen.cb then return end
        if input.KeyCode.Name==SBC.Keybind then toggleBypass()
        elseif input.KeyCode.Name==SBC.LaggerKeybind then toggleLaggerBypass() end
    end)
    bg.AncestryChanged:Connect(function() if not bg.Parent then stopBypass(); stopLagger(); bypassKeyConn:Disconnect() end end)
end

-- â”€â”€ FLOATING BUTTONS â”€â”€
task.spawn(function()
    repeat task.wait() until State~=nil
    local function createFloatingButton(name,initialState,isToggle,toggleFunc,actionFunc,posY)
        local sg=Instance.new("ScreenGui"); sg.Name="FloatingBtn_"..name; sg.ResetOnSpawn=false; sg.Enabled=State.floatingBtnsVisible; sg.Parent=PlayerGui; table.insert(FloatingBtnGuis,sg)
        local btn=Instance.new("TextButton",sg); btn.Size=UDim2.new(0,110,0,32); btn.Position=UDim2.new(0.85,-55,posY,0); btn.BackgroundColor3=Color3.fromRGB(15,10,18); btn.BackgroundTransparency=0.2; btn.TextColor3=C.text; btn.Font=Enum.Font.GothamBold; btn.TextSize=11; btn.BorderSizePixel=0; btn.AutoButtonColor=false
        if isToggle then btn.Text=name..": "..(initialState and "ON" or "OFF"); btn.BackgroundColor3=initialState and Color3.fromRGB(255,105,240) or Color3.fromRGB(15,10,18); btn.BackgroundTransparency=initialState and 0.4 or 0.2
        else btn.Text=name end
        guiCorner(btn,10); guiStroke(btn,C.pink,1); makeDraggable(btn)
        btn.MouseButton1Click:Connect(function()
            pcall(function()
                if isToggle then
                    local newState=toggleFunc()
                    if type(newState)=="boolean" then btn.Text=name..": "..(newState and "ON" or "OFF"); btn.BackgroundColor3=newState and C.pink or Color3.fromRGB(15,10,18); btn.BackgroundTransparency=newState and 0.4 or 0.2 end
                else
                    actionFunc()
                    btn.BackgroundColor3=C.pink; btn.BackgroundTransparency=0.3
                    task.delay(0.15,function() btn.BackgroundColor3=Color3.fromRGB(15,10,18); btn.BackgroundTransparency=0.2 end)
                end
            end)
        end)
        return btn
    end
    local function toggleCarry() State.speedToggled=not State.speedToggled; scheduleAutoSave(); updateFloatingButtons(); if GuiToggleSetters["speed"] then GuiToggleSetters["speed"](State.speedToggled) end; return State.speedToggled end
    local function toggleLaggerFloat() State.laggerModeEnabled=not State.laggerModeEnabled; scheduleAutoSave(); updateFloatingButtons(); if GuiToggleSetters["laggerToggle"] then GuiToggleSetters["laggerToggle"](State.laggerModeEnabled) end; return State.laggerModeEnabled end
    local function toggleAutoBatFloat() setCircleState(not State.circleEnabled); updateFloatingButtons(); return State.circleEnabled end
    local function toggleAutoDodgeFloat() setAutoDodgeState(not State.doubleJumpTpEnabled); updateFloatingButtons(); return State.doubleJumpTpEnabled end
    local spacing=0.07; local startY=0.15
    FloatingBtnsRefs.carry=createFloatingButton("Carry",State.speedToggled,true,toggleCarry,nil,startY)
    FloatingBtnsRefs.lagger=createFloatingButton("Lagger",State.laggerModeEnabled,true,toggleLaggerFloat,nil,startY+spacing)
    FloatingBtnsRefs.autoBat=createFloatingButton("Auto Bat",State.circleEnabled,true,toggleAutoBatFloat,nil,startY+2*spacing)
    FloatingBtnsRefs.autoDodge=createFloatingButton("Auto Dodge",State.doubleJumpTpEnabled,true,toggleAutoDodgeFloat,nil,startY+3*spacing)
    createFloatingButton("TP Down",false,false,nil,function() tpDown() end,startY+4*spacing)
    createFloatingButton("TP Up",false,false,nil,function() tpUp() end,startY+5*spacing)
    createFloatingButton("Drop Brain",false,false,nil,function() runDropBrainrot() end,startY+6*spacing)
    updateFloatingButtons()
end)

-- â”€â”€ GLOBAL KEYBINDS â”€â”€
UIS.InputBegan:Connect(function(inp,gp)
    if gp or KeyListen.cb then return end
    if inp.KeyCode==Keys.guiHide then
        GuiRefs.outer.Visible=not GuiRefs.outer.Visible
    elseif inp.KeyCode==Keys.speed then
        State.speedToggled=not State.speedToggled
        scheduleAutoSave(); updateFloatingButtons()
        if GuiToggleSetters["speed"] then GuiToggleSetters["speed"](State.speedToggled) end
    elseif inp.KeyCode==Keys.circle then
        toggleCircleCombat()
    elseif inp.KeyCode==Keys.dropBrainrot then
        runDropBrainrot()
    elseif inp.KeyCode==Keys.tpDown then
        tpDown()
    elseif inp.KeyCode==Keys.tpUp then
        tpUp()
    elseif inp.KeyCode==Keys.doubleJumpTp then
        setAutoDodgeState(not State.doubleJumpTpEnabled)
    elseif inp.KeyCode==Keys.laggerToggle then
        State.laggerModeEnabled=not State.laggerModeEnabled
        scheduleAutoSave(); updateFloatingButtons()
        if GuiToggleSetters["laggerToggle"] then GuiToggleSetters["laggerToggle"](State.laggerModeEnabled) end
    elseif inp.KeyCode==Keys.autoBaseSpeed then
        State.autoBaseSpeedEnabled=not State.autoBaseSpeedEnabled
        if State.autoBaseSpeedEnabled then startAutoBaseSpeed() else stopAutoBaseSpeed() end
        scheduleAutoSave()
    elseif inp.KeyCode==Keys.instaReset then
        instaReset()
    end
end)

-- â”€â”€ SPEED LOOP â”€â”€
do
    local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}
    RunService.RenderStepped:Connect(function()
        local h,hrp,lbl=CharRefs.humanoid,CharRefs.hrp,CharRefs.speedLabel
        if not (h and hrp) then return end
        if State.tpInProgress or State.circleEnabled then return end
        local md=h.MoveDirection; local spd=getCurrentSpeed()
        if md.Magnitude>0 then State.lastMoveDir=md; hrp.Velocity=Vector3.new(md.X*spd,hrp.Velocity.Y,md.Z*spd)
        elseif State.antiRagdollEnabled and State.lastMoveDir.Magnitude>0 then
            local anyHeld=false; for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld=true; break end end
            if anyHeld then hrp.Velocity=Vector3.new(State.lastMoveDir.X*spd,hrp.Velocity.Y,State.lastMoveDir.Z*spd) end
        end
        if lbl then lbl.Text="Speed: "..string.format("%.1f",Vector3.new(hrp.Velocity.X,0,hrp.Velocity.Z).Magnitude) end
    end)
end

-- â”€â”€ NO COLLIDE â”€â”€
do
    local trackedPlayers={}
    local function disableCanCollide(part) if part:IsA("BasePart") and part.CanCollide then part.CanCollide=false end end
    local function trackCharacter(character) for _,part in pairs(character:GetChildren()) do disableCanCollide(part) end; character.ChildAdded:Connect(function(child) disableCanCollide(child) end) end
    local function trackPlayer(player) if player==LP then return end; if player.Character then trackCharacter(player.Character) end; player.CharacterAdded:Connect(trackCharacter); trackedPlayers[player]=true end
    for _,player in pairs(Players:GetPlayers()) do trackPlayer(player) end
    Players.PlayerAdded:Connect(trackPlayer)
    RunService.RenderStepped:Connect(function() for player,_ in pairs(trackedPlayers) do local character=player.Character; if character then for _,part in pairs(character:GetChildren()) do disableCanCollide(part) end end end end)
end

-- â”€â”€ FPS/PING DISPLAY â”€â”€
do
    local clock=0
    RunService.RenderStepped:Connect(function(dt)
        clock=clock+dt
        if clock>=0.5 then
            clock=0; local fps=math.floor(1/dt)
            if GuiRefs.pingFpsLbl then GuiRefs.pingFpsLbl.Text=string.format("Ping: %dms | FPS: %d",C.realPingMs,fps) end
        end
    end)
end

task.wait(0.1)
if State.backgroundEnabled and GuiRefs.backgroundImage and GuiRefs.bgGrad then
    GuiRefs.backgroundImage.Visible = true
    GuiRefs.bgGrad.Visible = false
end

createSpeedBypassGUI()
applyFOV(State.fov)
applyStretchRez(State.stretchRezEnabled)

if CONFIG.AUTO_STEAL_ENABLED then startAutoSteal() end
if State.infJumpEnabled then setInfJumpInternal(true) end
if State.antiRagdollEnabled then startAntiRagdoll() end
if State.fpsBoostEnabled then applyFPSBoost() end
if State.medusaCounterEnabled then setupMedusaCounter(LP.Character) end
if State.animEnabled then startAnimToggle() end
if State.purpleSkyEnabled then applyPurpleSky(true) end
if State.zombieModeEnabled then setZombieMode(true) end
if State.doubleJumpTpEnabled then setAutoDodgeState(true) end
if State.autoBaseSpeedEnabled then startAutoBaseSpeed() end
setCircleState(State.circleEnabled)
