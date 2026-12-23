-- Startup errors are reported even if construction fails before the window opens.
local startupWindow,settingsStartupWindow
local startupOk,startupError=xpcall(function()
--// nine eyes v2.310 | by eye.9
--// NineUI, ESP, Death Counter, FPS and network controls

--// ================= SETTINGS =================
local SCRIPT_VERSION = "2.310"
local CONFIG_VERSION = 16

local Settings = {
    -- Box
    Box_Enabled=false, Box_Color=Color3.fromRGB(255,60,60), Box_Thickness=1, Box_Size_Mult=1.0, Box_Transparency=1, Box_Style="Corners",
    -- Tracer
    Tracer_Enabled=false, Tracer_Color=Color3.fromRGB(255,60,60), Tracer_Thickness=1, Tracer_Origin="Bottom", Tracer_FollowMouse=false,
    -- Health
    Health_Enabled=false, Health_Width=3, Health_Offset=4, Health_OffsetX=-4, Health_OffsetY=0, Health_Orientation="Vertical", Health_Height_Mode="Character", Health_Fixed_Height=20,
    Health_ShowText=false, Health_Text_Size=13, Health_Text_Color=Color3.fromRGB(255,255,255),
    Health_Text_Outline=true, Health_Text_OffsetX=14, Health_Text_Format="HP",
    -- Skeleton
    Skeleton_Enabled=false, Skeleton_Color=Color3.fromRGB(255,255,255), Skeleton_Thickness=1,
    -- Highlight
    Highlight_Enabled=false, Highlight_FillColor=Color3.fromRGB(255,60,60), Highlight_OutlineColor=Color3.fromRGB(255,60,60),
    Highlight_Transparency=0.5, Highlight_OutlineOpacity=1, Highlight_DepthMode="AlwaysOnTop",
    Chams_Mode="Solid", Chams_Material="SmoothPlastic", Chams_Opacity=1, Chams_Outline=true,
    Chams_KeepClothing=false, Chams_KeepHead=false,
    Health_Background=Color3.fromRGB(18,20,24), Health_BorderColor=Color3.fromRGB(12,14,16), Health_BorderWidth=1,
    Health_LowColor=Color3.fromRGB(245,75,75), Health_HighColor=Color3.fromRGB(80,220,130),
    Preview_BackgroundTop=Color3.fromRGB(32,37,44), Preview_BackgroundBottom=Color3.fromRGB(22,26,32), Preview_Health=100,
    AdaptiveESP_Enabled=false, AdaptiveESP_Distance=250,
    -- Distance
    Distance_Enabled=false, Distance_Color=Color3.fromRGB(255,255,255), Distance_Size=12, Distance_Unit="m",
    -- Arrow
    Arrow_Enabled=false, Arrow_Color=Color3.fromRGB(255,60,60), Arrow_Size=14, Arrow_Radius=150,
    -- Name ESP
    Name_Enabled=false, Name_Color=Color3.fromRGB(255,255,255), Name_Size=13, Name_Outline=true,
    Name_OffsetY=6, Name_OffsetX=0, Name_Format="Name",
    -- Death Counter ESP (TSB)
    DeathCounter_Enabled=false, DeathCounter_Color=Color3.fromRGB(255,255,255), DeathCounter_Size=28,
    DeathCounter_Offset=2.5, DeathCounter_StrongOnly=true,
    -- HUD / Overlay. Positions are normalized (0..1) and are saved in every config.
    Overlay_Enabled=true, Overlay_ShowFPS=true, Overlay_ShowMS=true, Overlay_ShowHP=false,
    Overlay_ShowHPBar=false, Overlay_ShowHPText=false, Overlay_ShowWatermark=true,
    Overlay_FPSColor=Color3.fromRGB(255,255,255), Overlay_MSColor=Color3.fromRGB(255,255,255),
    Overlay_HPStyleVersion=1, Overlay_HPLowColor=Color3.fromRGB(245,75,75), Overlay_HPBackground=Color3.fromRGB(18,20,24),
    Overlay_HPBorderColor=Color3.fromRGB(12,14,16), Overlay_HPBorderWidth=1,
    Overlay_HPColor=Color3.fromRGB(80,220,130), Overlay_WatermarkColor=Color3.fromRGB(220,220,220),
    Overlay_Size=12, Overlay_FPSSize=13, Overlay_PingSize=13, Overlay_HPSize=13, Overlay_WatermarkSize=12,
    Overlay_FPS_X=0.02, Overlay_FPS_Y=0.86, Overlay_Ping_X=0.02, Overlay_Ping_Y=0.90,
    Overlay_HP_X=0.453, Overlay_HP_Y=0.875, Overlay_Watermark_X=0.02, Overlay_Watermark_Y=0.94,
    Overlay_HPBarWidth=180, Overlay_HPBarHeight=8,
    Overlay_EditMode=false, Overlay_HPFormat="HP: percent",
    Studio_Style="Compact", Studio_X=.02, Studio_Y=.90, Studio_Scale=1,
    Studio_Opacity=.35, Studio_Snap=true, Studio_SnapDistance=12,
    Studio_Dynamic=true, Studio_Responsive=true, Studio_SafeZones=true,
    Studio_RefWidth=1920, Studio_RefHeight=1080, Studio_FPSWarning=45, Studio_FPSCritical=25,
    Studio_PingWarning=100, Studio_PingCritical=200,
    Studio_WarningColor=Color3.fromRGB(245,190,70), Studio_CriticalColor=Color3.fromRGB(245,75,75),
    Avatar_HideHead=false, Avatar_HideArm="None", Avatar_HideLeg="None",
    Studio_FPS_X=0, Studio_FPS_Y=0, Studio_FPS_Scale=1,
    Studio_Ping_X=0, Studio_Ping_Y=0, Studio_Ping_Scale=1,
    Studio_Mark_X=0, Studio_Mark_Y=0, Studio_Mark_Scale=1,
    Studio_HPText_X=.453, Studio_HPText_Y=.85,
    Overlay_FPS_Position="Bottom Left", Overlay_Ping_Position="Bottom Left",
    Overlay_HP_Position="Bottom Center", Overlay_Watermark_Position="Bottom Left",
    Overlay_Position="BottomLeft",
    -- UI
    UIScale=1.0, UIOpacity=1.0, MenuWidth=1120, MenuHeight=760, SectionScale=1.0, FastMode=false, Theme="Monochrome", UIAccentColor=Color3.fromRGB(222,222,222),
    FPSLimitEnabled=false, FPSLimit=144, AnimationChoice="Animation1", AnimationKey="None", AnimationStopWithF=true, AnimationOverride=false, AnimationHand="Right", AnimationRobotId="114782560541563", AnimationRightId="98825374512836", AnimationLeftId="123882387860634", AnimationHandstandId="93985831864495",
    AnimationLaughId="129423131", AnimationPointId="128853357", AnimationSpeed=1, AnimationLoop="Loop",
    Box_CornerLength=0.28, Health_Segmented=false, Name_Source="DisplayName",
    Latency_ReduceMotion=false, Latency_PerformanceGuard=false,
    UIAdaptiveUpdates=false, UIAdaptiveAnimations=false, UILowLatency=false,
    FPSPreset="Balanced", UIDensity="Custom", UIThemeTransitions=true,
    OverlayAdaptiveRate=false, OptimizationAdaptiveBatch=false,
    LODDistance=250, DistanceEffectsRange=350,
    SidebarCollapsed=false,
    TabOrder={"Main","Player List","ESP","Misc","Optimization","Customization"},
    DetachedTabGeometry={}, DetachedTabOverlay={}, SectionWidth=100, SectionHeight=100,
    PlayerHighlightUserIds={}, PlayerHighlightColors={}, PlayerNameColors={}, ConfiguredPlayers={}, PlayerTracers={}, PlayerTracerColors={},
    ToggleKey=Enum.KeyCode.K, Reconnect_Key=nil,
    Camera_ReduceShake=false, Camera_ExperimentalAnchor=false, Camera_ShoulderOffset=1.5, Camera_FOVEnabled=false, Camera_FOV=70,
    WorldPreset="Clean Day", WorldVisualsEnabled=false, WorldHideSkybox=false, WorldBrightness=2, CustomSkyboxAssetId="",
    PlayerHighlightColor=Color3.fromRGB(80,170,255), FriendHighlightColor=Color3.fromRGB(80,220,150), HighlightFriends=false,
    FriendColors=false, DeathCounter_ShowNames=false, DeathCounter_StrongColor=Color3.fromRGB(255,75,65), DeathCounter_WeakColor=Color3.fromRGB(255,190,70),
}

-- Explicit user choices take precedence over the one-time startup advisor.
local adaptiveOverrides={}
local adaptiveKeys={"UILowLatency","UIAdaptiveUpdates","UIAdaptiveAnimations","OverlayAdaptiveRate","OptimizationAdaptiveBatch"}

-- Interface values share the existing NineEyes config.
Settings.UILanguage="en"
Settings.UIStyle="Modern"
Settings.UIFont="GothamMedium"
Settings.UIPerformance="Balanced"
Settings.UIColumns=3
Settings.UICompact=true
Settings.UIAnimations=true
Settings.UIAnimatedBorders=true
Settings.UILockLayout=false
Settings.UICorner=10
Settings.UIBorder=1
Settings.UISpacing=3
Settings.UITextSize=13
Settings.UIOpacity=100
Settings.UIBackgroundPattern="Grid"
Settings.UIBackgroundImage=""
Settings.UIBackgroundImageOpacity=8
local DISCORD_URL="https://discord.gg/dxHRrjJBg2"
Settings.UIBackground=Color3.fromRGB(21,23,25)
Settings.UIPanels=Color3.fromRGB(29,31,33)
Settings.UIInputs=Color3.fromRGB(41,43,45)
Settings.UIGradient=false
Settings.UIGradientStart=Color3.fromRGB(124,239,212)
Settings.UIGradientEnd=Color3.fromRGB(176,143,255)
Settings.UIGradientAngle=0
Settings.UINotificationSide="Right"
Settings.UINotificationPosition="Bottom"
Settings.UINotificationLimit=3
Settings.UINotificationDuration=3
Settings.UINotificationSound=true
Settings.UINotificationVolume=18
Settings.UINotificationInfoColor=""
Settings.UINotificationSuccessColor=""
Settings.UINotificationWarningColor=""
Settings.UINotificationErrorColor=""
Settings.UINotificationPreviewKind="Info"

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local Lighting=game:GetService("Lighting")
local StarterGui=game:GetService("StarterGui")
local TeleportService=game:GetService("TeleportService")
local HttpService=game:GetService("HttpService")
local Stats=game:GetService("Stats")
local player=Players.LocalPlayer
local mouse=player:GetMouse()

-- Friend status is fetched asynchronously and cached so ESP never yields per frame.
local friendStatusCache={}
local friendStatusPending={}
local function isFriendCached(targetPlayer)
    if not targetPlayer then return false end
    local userId=targetPlayer.UserId
    local cached=friendStatusCache[userId]
    if cached~=nil then return cached end
    if not friendStatusPending[userId] then
        friendStatusPending[userId]=true
        task.spawn(function()
            local ok,result=pcall(function()
                return player:IsFriendsWithAsync(userId)
            end)
            if ok then friendStatusCache[userId]=(result==true) end
            friendStatusPending[userId]=nil
        end)
    end
    return false
end

local Unloaded=false
local AllDrawings={}
local AllConnections={}
local UI_Connections={}
local function track(c) table.insert(AllConnections,c) return c end
local function untrack(c)
    if not c then return end
    pcall(function() c:Disconnect() end)
    for i=#AllConnections,1,-1 do
        if AllConnections[i]==c then table.remove(AllConnections,i); break end
    end
end
local function forEach(cb) for _,d in ipairs(game:GetDescendants()) do pcall(cb,d) end end
local function cleanupConnections()
    for i=#AllConnections,1,-1 do
        local c=AllConnections[i]
        local ok,connected=pcall(function() return c.Connected end)
        if ok and connected==false then table.remove(AllConnections,i) end
    end
end

--// ================= DRAW HELPERS =================
local function NewQuad(t,c) local q=Drawing.new("Quad"); q.Visible=false; q.Filled=false
    q.PointA=Vector2.new(0,0); q.PointB=Vector2.new(0,0); q.PointC=Vector2.new(0,0); q.PointD=Vector2.new(0,0)
    q.Color=c; q.Thickness=t; q.Transparency=1; table.insert(AllDrawings,q); return q end
local function NewLine(t,c) local l=Drawing.new("Line"); l.Visible=false
    l.From=Vector2.new(0,0); l.To=Vector2.new(0,0); l.Color=c; l.Thickness=t; l.Transparency=1
    table.insert(AllDrawings,l); return l end
local function NewText(s,c) local t=Drawing.new("Text"); t.Visible=false
    t.Center=false; t.Outline=true; t.Size=s; t.Color=c
    t.Font=(Drawing.Fonts and (Drawing.Fonts.Plex or Drawing.Fonts.Monospace)) or nil
    table.insert(AllDrawings,t); return t end
local function NewSquare(color,filled)
    local obj=Drawing.new("Square")
    obj.Visible=false; obj.Filled=filled~=false; obj.Color=color or Color3.new(1,1,1)
    obj.Thickness=1; obj.Transparency=1; obj.Size=Vector2.new(1,1); obj.Position=Vector2.new(0,0)
    table.insert(AllDrawings,obj)
    return obj
end
local function Visibility(st,lib) for _,x in pairs(lib) do x.Visible=st end end

--// ================= ESP =================
local ESPRegistry={}
local function ESP(plr)
    local L={
        blacktracer=NewLine(Settings.Tracer_Thickness*2,Color3.new(0,0,0)),
        tracer=NewLine(Settings.Tracer_Thickness,Settings.Tracer_Color),
        black=NewQuad(Settings.Box_Thickness*2,Color3.new(0,0,0)),
        box=NewQuad(Settings.Box_Thickness,Settings.Box_Color),
        cornerBlack={NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0)),NewLine(Settings.Box_Thickness*2,Color3.new(0,0,0))},
        corners={NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color),NewLine(Settings.Box_Thickness,Settings.Box_Color)},
        healthBorder=NewLine(5,Settings.Health_BorderColor),
        healthbar=NewLine(3,Settings.Health_Background),
        greenhealth=NewLine(1.5,Color3.new(0,0,0)),
        healthtext=NewText(Settings.Health_Text_Size,Settings.Health_Text_Color),
        nametext=NewText(Settings.Name_Size,Settings.Name_Color),
        sk_head=NewLine(1,Settings.Skeleton_Color), sk_torso=NewLine(1,Settings.Skeleton_Color),
        sk_la=NewLine(1,Settings.Skeleton_Color), sk_ra=NewLine(1,Settings.Skeleton_Color),
        sk_ll=NewLine(1,Settings.Skeleton_Color), sk_rl=NewLine(1,Settings.Skeleton_Color),
        disttext=NewText(Settings.Distance_Size,Settings.Distance_Color),
        arrow=NewLine(1,Settings.Arrow_Color),
        arrow2=NewLine(1,Settings.Arrow_Color), arrow3=NewLine(1,Settings.Arrow_Color),
    }
    for i=1,5 do
        L["hpSegmentBack"..i]=NewLine(1,Settings.Health_Background)
        L["hpSegmentFill"..i]=NewLine(1,Color3.new(0,0,0))
        pcall(function()
            L["hpSegmentBack"..i].ZIndex=2
            L["hpSegmentFill"..i].ZIndex=3
        end)
    end
    local hl=nil
    ESPRegistry[plr]={Drawings=L,Highlight=nil,Connection=nil}

    local visualChanges={}
    local visualChar,visualSignature,visualConnection=nil,nil,nil
    local visualDirty=true
    local visualKnown=setmetatable({},{__mode="k"})
    local function restoreVisuals()
        for i=#visualChanges,1,-1 do
            local e=visualChanges[i]
            pcall(function() e[1][e[2]]=e[3] end)
        end
        table.clear(visualChanges)
    end
    local function changeVisual(obj,key,value)
        local ok,old=pcall(function() return obj[key] end)
        if ok and pcall(function() obj[key]=value end) then
            table.insert(visualChanges,{obj,key,old})
        end
    end
    local function updateChams()
        local char=plr.Character
        if char~=visualChar then
            restoreVisuals()
            if visualConnection then visualConnection:Disconnect(); visualConnection=nil end
            visualChar=char; visualDirty=true; table.clear(visualKnown)
            if char then
                visualConnection=char.DescendantAdded:Connect(function(obj)
                    if not visualKnown[obj] and (obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance")) then
                        visualDirty=true
                    end
                end)
            end
        end
        local solid=Settings.Highlight_Enabled
        local stripTextures=Settings.Chams_Mode=="Solid"
        local signature=solid and table.concat({tostring(Settings.Highlight_FillColor),Settings.Chams_Material,
            tostring(Settings.Chams_Opacity),Settings.Chams_Mode,tostring(Settings.Chams_KeepClothing),tostring(Settings.Chams_KeepHead)},"/") or "off"
        if signature==visualSignature and not visualDirty then return end
        restoreVisuals(); visualSignature=signature; visualDirty=false
        if not solid or not char then return end
        local material=Enum.Material[Settings.Chams_Material] or Enum.Material.SmoothPlastic
        local descendants=char:GetDescendants()
        for _,obj in ipairs(descendants) do visualKnown[obj]=true end
        for _,obj in ipairs(descendants) do
            if obj:IsA("BasePart") and obj.Name~="HumanoidRootPart" and obj.Transparency<1 then
                changeVisual(obj,"Color",Settings.Highlight_FillColor)
                changeVisual(obj,"Material",material)
                changeVisual(obj,"LocalTransparencyModifier",1-(1-obj.LocalTransparencyModifier)*math.clamp(Settings.Chams_Opacity,0,1))
                if stripTextures and obj:IsA("MeshPart") and not (obj.Name=="Head" and Settings.Chams_KeepHead) and not (obj.Name~="Head" and Settings.Chams_KeepClothing) then changeVisual(obj,"TextureID","") end
            elseif obj:IsA("SpecialMesh") then
                if stripTextures and not Settings.Chams_KeepHead then changeVisual(obj,"TextureId","") end
            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                if stripTextures and not Settings.Chams_KeepHead then changeVisual(obj,"Transparency",1) end
            elseif obj:IsA("SurfaceAppearance") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then
                if stripTextures and not Settings.Chams_KeepClothing then changeVisual(obj,"Parent",nil) end
            end
        end
    end
    local function cleanupChams()
        restoreVisuals()
        if visualConnection then visualConnection:Disconnect(); visualConnection=nil end
        visualChar=nil; visualSignature=nil; visualDirty=true
    end
    ESPRegistry[plr].CleanupChams=cleanupChams
    local function ensureHL()
        if not Settings.Highlight_Enabled or not Settings.Chams_Outline then
            if hl then hl:Destroy(); hl=nil; ESPRegistry[plr].Highlight=nil end
            return
        end
        local ch=plr.Character
        if ch and (not hl or hl.Adornee~=ch) then
            if hl then hl:Destroy() end
            hl=Instance.new("Highlight"); hl.Adornee=ch; hl.Parent=ch
            ESPRegistry[plr].Highlight=hl
        end
        if hl then
            hl.FillTransparency=1
            hl.OutlineColor=Settings.Highlight_OutlineColor
            hl.OutlineTransparency=1-math.clamp(Settings.Highlight_OutlineOpacity,0,1)
            hl.DepthMode=Settings.Highlight_DepthMode=="Occluded" and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
        end
    end

    local function Upd()
        local c
        c=RunService.RenderStepped:Connect(function()
            if Unloaded then return end
            local cam=workspace.CurrentCamera
            if not cam then return end
            local ch=plr.Character; local hum=ch and ch:FindFirstChild("Humanoid")
            local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local hd=ch and ch:FindFirstChild("Head")
            local viewer=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            local origin=viewer and viewer.Position or cam.CFrame.Position
            local distance=hrp and (origin-hrp.Position).Magnitude or math.huge
            local detailScale=Settings.AdaptiveESP_Enabled and
                math.clamp(Settings.AdaptiveESP_Distance/math.max(distance,1),0.7,1) or 1
            if Settings.AdaptiveESP_Enabled and distance>Settings.AdaptiveESP_Distance then
                Visibility(false,L)
                for _,d in ipairs(L.corners) do d.Visible=false end
                for _,d in ipairs(L.cornerBlack) do d.Visible=false end
                if hl then hl.Enabled=false end
                if visualChar or #visualChanges>0 then cleanupChams() end
                return
            end
            updateChams()
            ensureHL()
            if hl then hl.Enabled=Settings.Highlight_Enabled end
            if ch and hum and hrp and hd and hum.Health>0 then
                local HP,onScr=cam:WorldToViewportPoint(hrp.Position)
                if onScr then
                    -- Anchor the box to the root + humanoid dimensions, not animated head/limb positions.
                    local halfHeight=math.max(2, hum.HipHeight + (hrp.Size.Y * 0.5) + 0.75)
                    local topV=cam:WorldToViewportPoint(hrp.Position + Vector3.new(0,halfHeight,0))
                    local botV=cam:WorldToViewportPoint(hrp.Position - Vector3.new(0,halfHeight,0))
                    local boxTop=math.min(topV.Y,botV.Y)
                    local boxBot=math.max(topV.Y,botV.Y)
                    local DY=math.clamp((boxBot-boxTop)*0.25,2,500)*Settings.Box_Size_Mult
                    local boxLeft,boxRight=HP.X-DY,HP.X+DY
                    local hr=math.clamp(hum.Health/math.max(hum.MaxHealth,0.001),0,1)
                    local dist=distance
                    local unit=Settings.Distance_Unit=="m" and 1 or 3.28
                    local distStr=string.format("%d%s",math.floor(dist*unit),Settings.Distance_Unit)
                    local espColor=Settings.Box_Color

                    if Settings.Box_Enabled then
                        local full=Settings.Box_Style=="Full"
                        L.box.Visible=full; L.black.Visible=full
                        if full then
                            for _,d in ipairs(L.corners) do d.Visible=false end
                            for _,d in ipairs(L.cornerBlack) do d.Visible=false end
                            local function S(i) i.PointA=Vector2.new(boxRight,boxTop); i.PointB=Vector2.new(boxLeft,boxTop)
                                i.PointC=Vector2.new(boxLeft,boxBot); i.PointD=Vector2.new(boxRight,boxBot) end
                            S(L.box); S(L.black)
                            L.box.Thickness=Settings.Box_Thickness*detailScale; L.box.Color=espColor
                            L.box.Transparency=Settings.Box_Transparency; L.black.Thickness=Settings.Box_Thickness*detailScale*2
                        else
                            L.box.Visible=false; L.black.Visible=false
                            local w=boxRight-boxLeft; local h=boxBot-boxTop
                            local seg=math.max(1,math.min(w,h)*math.clamp(Settings.Box_CornerLength,0.05,0.5))
                            local a={
                                {Vector2.new(boxLeft,boxTop),Vector2.new(boxLeft+seg,boxTop)},
                                {Vector2.new(boxLeft,boxTop),Vector2.new(boxLeft,boxTop+seg)},
                                {Vector2.new(boxRight-seg,boxTop),Vector2.new(boxRight,boxTop)},
                                {Vector2.new(boxRight,boxTop),Vector2.new(boxRight,boxTop+seg)},
                                {Vector2.new(boxLeft,boxBot-seg),Vector2.new(boxLeft,boxBot)},
                                {Vector2.new(boxLeft,boxBot),Vector2.new(boxLeft+seg,boxBot)},
                                {Vector2.new(boxRight-seg,boxBot),Vector2.new(boxRight,boxBot)},
                                {Vector2.new(boxRight,boxBot-seg),Vector2.new(boxRight,boxBot)},
                            }
                            for i,pair in ipairs(a) do
                                local b=L.cornerBlack[i]; local f=L.corners[i]
                                b.From=pair[1]; b.To=pair[2]; b.Thickness=Settings.Box_Thickness*detailScale*2; b.Color=Color3.new(0,0,0); b.Visible=true
                                f.From=pair[1]; f.To=pair[2]; f.Thickness=Settings.Box_Thickness*detailScale; f.Color=espColor; f.Transparency=Settings.Box_Transparency; f.Visible=true
                            end
                        end
                    else
                        L.box.Visible=false; L.black.Visible=false
                        for _,d in ipairs(L.corners) do d.Visible=false end
                        for _,d in ipairs(L.cornerBlack) do d.Visible=false end
                    end

                    if Settings.Tracer_Enabled or (Settings.PlayerTracers and Settings.PlayerTracers[tostring(plr.UserId)]) then
                        if Settings.Tracer_Origin=="Middle" then L.tracer.From=cam.ViewportSize*0.5; L.blacktracer.From=cam.ViewportSize*0.5
                        else L.tracer.From=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y); L.blacktracer.From=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y) end
                        if Settings.Tracer_FollowMouse then L.tracer.From=Vector2.new(mouse.X,mouse.Y+36); L.blacktracer.From=Vector2.new(mouse.X,mouse.Y+36) end
                        L.tracer.To=Vector2.new(HP.X,boxBot); L.blacktracer.To=Vector2.new(HP.X,boxBot)
                        L.tracer.Thickness=Settings.Tracer_Thickness*detailScale; L.blacktracer.Thickness=Settings.Tracer_Thickness*detailScale*2
                        local tracerColor=espColor
                        local savedTracer=Settings.PlayerTracerColors and Settings.PlayerTracerColors[tostring(plr.UserId)]
                        if type(savedTracer)=="table" and type(savedTracer.r)=="number" and type(savedTracer.g)=="number" and type(savedTracer.b)=="number" then
                            tracerColor=Color3.new(math.clamp(savedTracer.r,0,1),math.clamp(savedTracer.g,0,1),math.clamp(savedTracer.b,0,1))
                        end
                        L.tracer.Color=tracerColor; L.tracer.Visible=true; L.blacktracer.Visible=true
                    else L.tracer.Visible=false; L.blacktracer.Visible=false end

                    if Settings.Health_Enabled then
                        local horizontal=Settings.Health_Orientation=="Horizontal"
                        local length=horizontal and (boxRight-boxLeft) or (boxBot-boxTop)
                        local width=math.min(Settings.Health_Width*detailScale, length*0.12)
                        local ox=Settings.Health_OffsetX or -4
                        local oy=Settings.Health_OffsetY or 0
                        local x0,y0,x1,y1
                        if horizontal then
                            x0=HP.X-length/2+ox; y0=boxBot+oy
                            x1=x0+length; y1=y0
                            L.healthbar.From=Vector2.new(x0,y0); L.healthbar.To=Vector2.new(x1,y1)
                            L.greenhealth.From=Vector2.new(x0,y0); L.greenhealth.To=Vector2.new(x0+length*hr,y0)
                            if Settings.Health_ShowText then
                                L.healthtext.Position=Vector2.new(x0+length*hr+4,y0-7)
                            end
                        else
                            x0=boxLeft+ox; y0=boxBot+oy
                            x1=x0; y1=y0-length
                            L.healthbar.From=Vector2.new(x0,y0); L.healthbar.To=Vector2.new(x1,y1)
                            L.greenhealth.From=Vector2.new(x0,y0); L.greenhealth.To=Vector2.new(x0,y0-length*hr)
                            if Settings.Health_ShowText then
                                L.healthtext.Position=Vector2.new(x0-Settings.Health_Text_OffsetX,y0-length*hr-6)
                            end
                        end
                        L.healthBorder.From=L.healthbar.From; L.healthBorder.To=L.healthbar.To
                        L.healthBorder.Color=Settings.Health_BorderColor
                        L.healthBorder.Thickness=width+2*Settings.Health_BorderWidth*detailScale
                        L.healthBorder.Visible=Settings.Health_BorderWidth>0
                        L.healthbar.Color=Settings.Health_Background; L.healthbar.Thickness=width
                        L.greenhealth.Thickness=width
                        L.greenhealth.Color=Settings.Health_LowColor:Lerp(Settings.Health_HighColor,hr)
                        pcall(function() L.healthBorder.ZIndex=0; L.healthbar.ZIndex=1; L.greenhealth.ZIndex=3 end)
                        if Settings.Health_ShowText then
                            local txt
                            if Settings.Health_Text_Format=="PERCENT" then txt=math.floor(hr*100).."%"
                            elseif Settings.Health_Text_Format=="HP/MAX" then txt=math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)
                            else txt=tostring(math.floor(hum.Health)) end
                            L.healthtext.Text=txt; L.healthtext.Size=math.max(8,math.round(Settings.Health_Text_Size*detailScale))
                            L.healthtext.Color=Settings.Health_Text_Color; L.healthtext.Outline=Settings.Health_Text_Outline
                            L.healthtext.Visible=true
                        else L.healthtext.Visible=false end
                        local segmented=Settings.Health_Segmented==true
                        L.greenhealth.Visible=not segmented and hr>0
                        L.healthbar.Visible=not segmented
                        local count=math.min(5,math.max(1,math.floor(length/4)))
                        local gap=math.min(length/count*0.35,math.max(1,width*0.6))
                        local function point(t)
                            return Vector2.new(x0+(x1-x0)*t,y0+(y1-y0)*t)
                        end
                        for i=1,5 do
                            local back=L["hpSegmentBack"..i]
                            local fill=L["hpSegmentFill"..i]
                            back.Visible=false; fill.Visible=false
                            if segmented and i<=count and length>0 then
                                local a=(i-1)/count+(i>1 and gap/(2*length) or 0)
                                local b=i/count-(i<count and gap/(2*length) or 0)
                                back.From=point(a); back.To=point(b)
                                back.Color=Settings.Health_Background; back.Thickness=width; back.Visible=true
                                local filled=math.min(b,hr)
                                if filled>a then
                                    fill.From=point(a); fill.To=point(filled)
                                    fill.Thickness=width; fill.Color=L.greenhealth.Color
                                    fill.Visible=true
                                end
                            end
                        end
                    else
                        L.healthBorder.Visible=false; L.greenhealth.Visible=false; L.healthbar.Visible=false; L.healthtext.Visible=false
                        for i=1,5 do
                            L["hpSegmentBack"..i].Visible=false
                            L["hpSegmentFill"..i].Visible=false
                        end
                    end

                    if Settings.Name_Enabled then
                        local nm=plr.DisplayName~="" and plr.DisplayName or plr.Name
                        if Settings.Name_Source=="Username" then nm=plr.Name
                        elseif Settings.Name_Source=="Both" and nm~=plr.Name then nm=nm.." (@"..plr.Name..")" end
                        local txt=nm
                        if Settings.Name_Format=="Name [HP]" then txt=string.format("%s [%d]",nm,math.floor(hum.Health))
                        elseif Settings.Name_Format=="Name [Dist]" then txt=string.format("%s [%s]",nm,distStr)
                        elseif Settings.Name_Format=="Name [HP] [Dist]" then txt=string.format("%s [%d] [%s]",nm,math.floor(hum.Health),distStr) end
                        L.nametext.Text=txt; L.nametext.Size=math.max(8,math.round(Settings.Name_Size*detailScale))
                        local nameColor=Settings.Name_Color
                        local savedNameColor=Settings.PlayerNameColors and Settings.PlayerNameColors[tostring(plr.UserId)]
                        if type(savedNameColor)=="table" and type(savedNameColor.r)=="number"
                            and type(savedNameColor.g)=="number" and type(savedNameColor.b)=="number" then
                            nameColor=Color3.new(math.clamp(savedNameColor.r,0,1),math.clamp(savedNameColor.g,0,1),math.clamp(savedNameColor.b,0,1))
                        end
                        L.nametext.Color=nameColor; L.nametext.Outline=Settings.Name_Outline
                        local yTop=boxTop-Settings.Name_OffsetY
                        L.nametext.Position=Vector2.new(HP.X-L.nametext.TextBounds.X/2+(Settings.Name_OffsetX or 0), yTop-L.nametext.TextBounds.Y)
                        L.nametext.Visible=true
                    else L.nametext.Visible=false end

                    if Settings.Skeleton_Enabled then
                        local function w2v(p) local v=cam:WorldToViewportPoint(p); return Vector2.new(v.X,v.Y) end
                        local parts={Head=ch:FindFirstChild("Head"),UpperTorso=ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso"),
                            LowerTorso=ch:FindFirstChild("LowerTorso"),LeftUpperArm=ch:FindFirstChild("LeftUpperArm") or ch:FindFirstChild("Left Arm"),
                            RightUpperArm=ch:FindFirstChild("RightUpperArm") or ch:FindFirstChild("Right Arm"),
                            LeftUpperLeg=ch:FindFirstChild("LeftUpperLeg") or ch:FindFirstChild("Left Leg"),
                            RightUpperLeg=ch:FindFirstChild("RightUpperLeg") or ch:FindFirstChild("Right Leg")}
                        local function draw(a,b,l) if parts[a] and parts[b] then
                            l.From=w2v(parts[a].Position); l.To=w2v(parts[b].Position)
                            l.Color=Settings.Skeleton_Color; l.Thickness=Settings.Skeleton_Thickness*detailScale; l.Visible=true
                        else l.Visible=false end end
                        draw("Head","UpperTorso",L.sk_head); draw("UpperTorso","LowerTorso",L.sk_torso)
                        draw("UpperTorso","LeftUpperArm",L.sk_la); draw("UpperTorso","RightUpperArm",L.sk_ra)
                        draw("LowerTorso","LeftUpperLeg",L.sk_ll); draw("LowerTorso","RightUpperLeg",L.sk_rl)
                    else
                        L.sk_head.Visible=false; L.sk_torso.Visible=false
                        L.sk_la.Visible=false; L.sk_ra.Visible=false
                        L.sk_ll.Visible=false; L.sk_rl.Visible=false
                    end

                    if Settings.Distance_Enabled then
                        L.disttext.Text=distStr; L.disttext.Size=math.max(8,math.round(Settings.Distance_Size*detailScale))
                        L.disttext.Color=Settings.Distance_Color
                        L.disttext.Position=Vector2.new(HP.X-DY,boxBot+4)
                        L.disttext.Visible=true
                    else L.disttext.Visible=false end
                    L.arrow.Visible=false; L.arrow2.Visible=false; L.arrow3.Visible=false
                else
                    Visibility(false,L)
                    for _,d in ipairs(L.corners) do d.Visible=false end
                    for _,d in ipairs(L.cornerBlack) do d.Visible=false end
                    if Settings.Arrow_Enabled then
                        local rel=cam.CFrame:PointToObjectSpace(hrp.Position)
                        local dir=Vector2.new(rel.X,-rel.Y)
                        if dir.Magnitude<0.001 then dir=Vector2.new(0,1) else dir=dir.Unit end
                        local center=cam.ViewportSize*0.5
                        local pos=center+dir*Settings.Arrow_Radius
                        local size=Settings.Arrow_Size*detailScale
                        local side=Vector2.new(-dir.Y,dir.X)
                        local tip=pos+dir*size
                        local left=pos-dir*size*0.65+side*size*0.65
                        local right=pos-dir*size*0.65-side*size*0.65
                        local lines={{L.arrow,tip,left},{L.arrow2,left,right},{L.arrow3,right,tip}}
                        for _,line in ipairs(lines) do
                            line[1].From=line[2]; line[1].To=line[3]
                            line[1].Color=Settings.Arrow_Color; line[1].Thickness=2; line[1].Visible=true
                        end
                    end
                end
            else
                Visibility(false,L)
                for _,d in ipairs(L.corners) do d.Visible=false end
                for _,d in ipairs(L.cornerBlack) do d.Visible=false end
                if hl then hl.Enabled=false end
                if not game.Players:FindFirstChild(plr.Name) then c:Disconnect(); if hl then hl:Destroy() end end
            end
        end)
        ESPRegistry[plr].Connection=c
        track(c)
    end
    coroutine.wrap(Upd)()
end
track(Players.PlayerAdded:Connect(function(p) if p~=player then coroutine.wrap(ESP)(p) end end))
track(Players.PlayerRemoving:Connect(function(p)
    local entry=ESPRegistry[p]
    if not entry then return end
    if entry.Connection then untrack(entry.Connection) end
    if entry.CleanupChams then pcall(entry.CleanupChams) end
    if entry.Highlight then pcall(function() entry.Highlight:Destroy() end) end
    for _,drawing in pairs(entry.Drawings or {}) do
        pcall(function() drawing.Visible=false; drawing:Remove() end)
    end
    ESPRegistry[p]=nil
end))
for _,v in ipairs(Players:GetPlayers()) do if v~=player then coroutine.wrap(ESP)(v) end end

--// ================= DEATH COUNTER ESP (TSB) =================
local DC = {}
DC.State = {Enabled=Settings.DeathCounter_Enabled, StrongOnly=Settings.DeathCounter_StrongOnly}
DC.Saved = {}
DC.SkillState = {}
DC.SkillName = {}
DC.Generation = 0
DC.Character = {}
DC.SpawnTime = {}
DC.CounterConfirmed = {}
DC.TagToken = {}
DC.History = {}
DC.HistoryLimit = 12
function DC.Record(plr, skill, kind)
    table.insert(DC.History,1,{Player=plr and plr.Name or "Unknown",Skill=skill or "Unknown ability",Kind=kind or "unknown",At=os.time()})
    while #DC.History>DC.HistoryLimit do table.remove(DC.History) end
end

DC.StrongSkills = {
    ["Omni Directional Punch"]=true, ["Death Counter"]=true,
    ["Serious Punch"]=true, ["Table Flip"]=true, ["Undo"]=true,
}
DC.WeakSkills = {
    ["Consecutive Punches"]=true, ["Normal Punch"]=true,
    ["Shove"]=true, ["Uppercut"]=true, ["Counter"]=true,
}

local function dcGetSkillType(character)
    local weakName
    for _,tool in ipairs(character:GetChildren()) do
        if DC.StrongSkills[tool.Name] then return "strong",tool.Name end
        if DC.WeakSkills[tool.Name] then weakName=weakName or tool.Name end
    end
    if weakName then return "weak",weakName end
    return nil
end

local function dcCreateBillboard(target, text, tagColor)
    if not (target and target:FindFirstChild("Head")) then return end
    local head=target.Head
    local existing=head:FindFirstChild("NineEyesSkillTag")
    local bb
    if existing and existing:IsA("BillboardGui") then
        bb=existing
    else
        if existing then existing:Destroy() end
        bb=Instance.new("BillboardGui")
    end
    bb.Name="NineEyesSkillTag"
    local size=math.clamp(tonumber(Settings.DeathCounter_Size) or 28,12,48)
    bb.Size=UDim2.fromOffset(math.floor(100*size/28),math.floor(40*size/28))
    bb.StudsOffset=Vector3.new(0,Settings.DeathCounter_Offset,0)
    bb.Adornee=head
    bb.AlwaysOnTop=true
    if not bb.Parent then bb.Parent=head end
    local existingLabel=bb:FindFirstChild("TextLabel")
    local label
    if existingLabel and existingLabel:IsA("TextLabel") then
        label=existingLabel
    else
        if existingLabel then existingLabel:Destroy() end
        label=Instance.new("TextLabel")
        label.Parent=bb
    end
    label.Size=UDim2.new(1,0,1,0)
    label.BackgroundTransparency=1
    label.Font=Enum.Font.GothamBold
    label.TextScaled=true
    label.TextColor3=tagColor or Settings.DeathCounter_Color
    label.TextStrokeTransparency=0.5
    label.Text=text
end

local function dcRemoveBillboard(target)
    if target and target:FindFirstChild("Head") then
        local bb=target.Head:FindFirstChild("NineEyesSkillTag")
        if bb then bb:Destroy() end
    end
end

local function dcUpdateSettings()
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=player and plr.Character and plr.Character:FindFirstChild("Head") then
            local head=plr.Character.Head
            local bb=head:FindFirstChild("NineEyesSkillTag")
            if bb then
                if bb:IsA("BillboardGui") then
                    bb.StudsOffset=Vector3.new(0,Settings.DeathCounter_Offset,0)
                    local size=math.clamp(tonumber(Settings.DeathCounter_Size) or 28,12,48)
                    bb.Size=UDim2.fromOffset(math.floor(100*size/28),math.floor(40*size/28))
                    local label=bb:FindFirstChild("TextLabel")
                    if label and label:IsA("TextLabel") then
                        label.TextColor3=Settings.DeathCounter_Color
                    end
                end
            end
        end
    end
end

function DC.Toggle(st)
    st=st==true
    if DC.State.Enabled==st then
        Settings.DeathCounter_Enabled=st
        return
    end
    DC.Generation=DC.Generation+1
    DC.State.Enabled=st
    Settings.DeathCounter_Enabled=st
    if not st then
        for _,plr in ipairs(Players:GetPlayers()) do
            if plr~=player then dcRemoveBillboard(plr.Character) end
        end
        DC.SkillState={}; DC.SkillName={}; DC.Character={}; DC.TagToken={}; DC.SpawnTime={}; DC.CounterConfirmed={}
    end
end

function DC.SetStrongOnly(st)
    st=st==true
    DC.State.StrongOnly=st
    Settings.DeathCounter_StrongOnly=st
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=player and plr.Character then
            local state=DC.SkillState[plr]
            if st and state~="strong" then
                dcRemoveBillboard(plr.Character)
            elseif not st and state=="weak" and DC.CounterConfirmed[plr] then
                dcCreateBillboard(plr.Character,Settings.DeathCounter_ShowNames and (DC.SkillName[plr] or "Ability") or "☠",Settings.DeathCounter_Color)
            end
        end
    end
end

track(Players.PlayerRemoving:Connect(function(plr)
    dcRemoveBillboard(plr.Character)
    DC.SkillState[plr]=nil; DC.SkillName[plr]=nil; DC.Character[plr]=nil; DC.TagToken[plr]=nil; DC.SpawnTime[plr]=nil; DC.CounterConfirmed[plr]=nil
end))

track(RunService.Heartbeat:Connect(function()
    if Unloaded or not DC.State.Enabled then return end
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=player then
            local char=plr.Character
            if DC.Character[plr]~=char then
                dcRemoveBillboard(DC.Character[plr])
                DC.Character[plr]=char
                DC.SkillState[plr]=nil
                DC.SkillName[plr]=nil
                DC.TagToken[plr]=nil
                DC.SpawnTime[plr]=os.clock()
                DC.CounterConfirmed[plr]=false
            end
            local humanoid=char and char:FindFirstChildOfClass("Humanoid")
            local spawnReady=DC.SpawnTime[plr] and (os.clock()-DC.SpawnTime[plr]>=2)
            if char and humanoid and humanoid.Health>0 and spawnReady and char:FindFirstChild("Head") then
                local skillType,skillName=dcGetSkillType(char)
                local last=DC.SkillState[plr]
                DC.SkillName[plr]=skillName
                if skillType=="strong" then
                    if last~="strong" then
                        DC.CounterConfirmed[plr]=false
                        DC.TagToken[plr]=(DC.TagToken[plr] or 0)+1
                        dcCreateBillboard(char,Settings.DeathCounter_ShowNames and (skillName or "Strong") or "💢",Settings.DeathCounter_Color)
                        DC.Record(plr,skillName,"strong")
                    end
                    DC.SkillState[plr]="strong"
                elseif skillType=="weak" then
                    if last=="strong" then
                        DC.CounterConfirmed[plr]=true
                        DC.SkillState[plr]="weak"
                        DC.TagToken[plr]=(DC.TagToken[plr] or 0)+1
                        local token=DC.TagToken[plr]
                        if not DC.State.StrongOnly then
                            dcCreateBillboard(char,Settings.DeathCounter_ShowNames and (skillName or "Ability") or "☠",Settings.DeathCounter_Color)
                        else
                            dcRemoveBillboard(char)
                        end
                        DC.Record(plr,skillName,"weak")
                        local generation=DC.Generation
                        task.delay(math.random(8,9),function()
                            if not Unloaded and DC.State.Enabled and DC.Generation==generation and DC.TagToken[plr]==token
                                and DC.SkillState[plr]=="weak" and plr.Character==char then
                                dcRemoveBillboard(char)
                                DC.CounterConfirmed[plr]=false
                            end
                        end)
                    elseif last==nil then
                        -- A weak tool equipped at spawn is not a confirmed Death Counter event.
                        DC.CounterConfirmed[plr]=false
                        DC.SkillState[plr]="weak"
                    end
                else
                    if last~=nil then dcRemoveBillboard(char) end
                    DC.SkillState[plr]=nil
                    DC.CounterConfirmed[plr]=false
                    DC.TagToken[plr]=(DC.TagToken[plr] or 0)+1
                end
            elseif char and humanoid and humanoid.Health<=0 and DC.SkillState[plr]~=nil then
                dcRemoveBillboard(char)
                DC.SkillState[plr]=nil
                DC.SkillName[plr]=nil
                DC.CounterConfirmed[plr]=false
                DC.TagToken[plr]=(DC.TagToken[plr] or 0)+1
            end
        end
    end
end))

--// ================= FPS BOOSTER =================
local Lat={}
local FPS={}
FPS.State={DistanceLOD=false,DistanceEffects=false,DistanceAnimations=false,DistanceRocks=false,HideSun=false,LocalLights=false,SurfaceEffects=false,EnvironmentAnimations=false,Particles=false,Rain=false,Clouds=false,PostFx=false,NoShadows=false,LowRender=false,LowMeshes=false,RemoveClothes=false,LowWater=false,
    Decals=false,TerrainDetail=false,NoFog=false,RemoveSounds=false,PhysicsThrottle=false,NoMaterialService=false,
    DisableTextLabels=false,UncappedFPS=true,FrameSkip=false,MeshCache=false}
FPS.Saved={
    Particles={},PostFx={},Decals={},TextLabels={},Sounds={},CastShadow={},
    LowMeshes={},MeshCache={},Clothes={},GlobalShadows=nil,ShadowSoftness=nil,QualityLevel=nil,
    MeshPartDetailLevel=nil,Technology=nil,Water={},TerrainDecoration=nil,
    FogStart=nil,FogEnd=nil,Physics={},MaterialUse2022=nil,FPSCap=nil
}
FPS.UI={}
local function syncUI(key,val) local f=FPS.UI[key]; if f then pcall(f,val) end end

-- Weather controls share the original-state cache with the global particle switch.
do
    local particleTypes={ParticleEmitter=true,Trail=true,Smoke=true,Fire=true,Sparkles=true,Explosion=true}
    local rainNames={rain=true,raindrop=true,raindrops=true,rainfall=true,rainparticles=true,rainemitter=true,weatherrain=true,rainfx=true}
    local function isRain(d)
        if not d:IsA("ParticleEmitter") or not d:IsDescendantOf(workspace) then return false end
        local node=d
        for _=1,6 do
            if not node or node==workspace then break end
            local name=string.lower(node.Name):gsub("[%s_%-]","")
            if rainNames[name] then return true end
            node=node.Parent
        end
        return false
    end
    local function applyVisual(d)
        local cloud=d:IsA("Clouds")
        if not cloud and not particleTypes[d.ClassName] then return end
        local hide=(cloud and FPS.State.Clouds) or
            (particleTypes[d.ClassName] and FPS.State.Particles) or
            (FPS.State.Rain and isRain(d))
        local prop=d:IsA("Explosion") and "Visible" or "Enabled"
        if hide then
            if FPS.Saved.Particles[d]==nil then FPS.Saved.Particles[d]=d[prop] end
            d[prop]=false
        elseif FPS.Saved.Particles[d]~=nil then
            d[prop]=FPS.Saved.Particles[d]
            FPS.Saved.Particles[d]=nil
        end
    end
    local function refreshVisuals()
        local enabled=FPS.State.Particles or FPS.State.Rain or FPS.State.Clouds
        if enabled then
            forEach(applyVisual)
            if not FPS.ParticleConn then
                FPS.ParticleConn=track(game.DescendantAdded:Connect(function(d) pcall(applyVisual,d) end))
            end
        else
            if FPS.ParticleConn then untrack(FPS.ParticleConn); FPS.ParticleConn=nil end
            for d in pairs(FPS.Saved.Particles) do pcall(applyVisual,d); FPS.Saved.Particles[d]=nil end
        end
    end
    function FPS.ToggleParticles(st)
        if FPS.SuspendDistanceEffects then FPS.SuspendDistanceEffects() end
        FPS.State.Particles=st==true; syncUI("Particles",st); refreshVisuals()
        if FPS.ResumeDistanceEffects then FPS.ResumeDistanceEffects() end
    end
    function FPS.ToggleRain(st)
        if FPS.SuspendDistanceEffects then FPS.SuspendDistanceEffects() end
        FPS.State.Rain=st==true; syncUI("Rain",st); refreshVisuals()
        if FPS.ResumeDistanceEffects then FPS.ResumeDistanceEffects() end
    end
    function FPS.ToggleClouds(st) FPS.State.Clouds=st==true; syncUI("Clouds",st); refreshVisuals() end
end

-- Custom sky weather. Only explicitly named cloud/fog branches are affected.
do
    local saved=setmetatable({},{__mode="k"})
    local connections={}
    local generation=0
    local names={cloud=true,clouds=true,cloudfx=true,cloudlayer=true,cloudlayers=true,
        stormcloud=true,stormclouds=true,thundercloud=true,thunderclouds=true,
        skyclouds=true,skycloud=true,fog=true,fogfx=true,foglayer=true,
        mist=true,haze=true,weatherclouds=true}
    local function namedWeather(obj)
        local node=obj
        local found=false
        for _=1,7 do
            if not node or node==workspace or node==game then break end
            if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then return false end
            local name=string.lower(node.Name):gsub("[%s_%-]","")
            if names[name] then found=true end
            node=node.Parent
        end
        return found
    end
    local function write(obj,prop,value)
        local entry=saved[obj]
        if not entry then entry={}; saved[obj]=entry end
        if entry[prop]==nil then
            local ok,old=pcall(function() return obj[prop] end)
            if not ok then return end
            entry[prop]=old
        end
        pcall(function() obj[prop]=value end)
    end
    local function apply(obj)
        if not FPS.State.Clouds then return end
        if obj:IsA("Atmosphere") and obj.Parent==Lighting then
            write(obj,"Density",0); write(obj,"Haze",0); write(obj,"Glare",0)
            return
        end
        if not obj:IsDescendantOf(workspace) or not namedWeather(obj) then return end
        if obj:IsA("BasePart") then
            write(obj,"LocalTransparencyModifier",1)
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail")
            or obj:IsA("Smoke") or obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
            -- Existing particle switches own Enabled for ParticleEmitter and Trail.
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
                write(obj,"LocalTransparencyModifier",1)
            else
                write(obj,"Enabled",false)
            end
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            write(obj,"LocalTransparencyModifier",1)
        end
    end
    local function restore()
        for obj,entry in pairs(saved) do
            for prop,value in pairs(entry) do
                pcall(function() obj[prop]=value end)
            end
            saved[obj]=nil
        end
    end
    local original=FPS.ToggleClouds
    function FPS.ToggleClouds(st)
        generation=generation+1
        local current=generation
        for _,conn in ipairs(connections) do untrack(conn) end
        table.clear(connections)
        if FPS.SuspendDistanceEffects then FPS.SuspendDistanceEffects() end
        restore()
        original(st)
        if FPS.ResumeDistanceEffects then FPS.ResumeDistanceEffects() end
        if not st then return end
        table.insert(connections,track(workspace.DescendantAdded:Connect(function(obj)
            if current==generation then pcall(apply,obj) end
        end)))
        table.insert(connections,track(Lighting.ChildAdded:Connect(function(obj)
            if current==generation then pcall(apply,obj) end
        end)))
        for _,obj in ipairs(Lighting:GetChildren()) do pcall(apply,obj) end
        task.spawn(function()
            local objects=workspace:GetDescendants()
            for i,obj in ipairs(objects) do
                if current~=generation or Unloaded or not FPS.State.Clouds then return end
                pcall(apply,obj)
                if i%250==0 then task.wait() end
            end
        end)
    end
end

-- Reversible visual optimizations. Work is sliced locally across Heartbeats.
do
    local collection=game:GetService("CollectionService")
    local saved={HideSun={},LocalLights={},SurfaceEffects={},EnvironmentAnimations={}}
    local generations={HideSun=0,LocalLights=0,SurfaceEffects=0,EnvironmentAnimations=0}
    local jobs={}
    local worker,createdSky
    local cache,added,removing,index,apply
    local function clearCacheIfIdle()
        if FPS.State.HideSun or FPS.State.LocalLights or FPS.State.SurfaceEffects or FPS.State.EnvironmentAnimations then return end
        if added then untrack(added); added=nil end
        if removing then untrack(removing); removing=nil end
        cache=nil; index=nil
    end
    local function relevant(obj)
        return obj:IsA("Light") or obj:IsA("SurfaceGui") or obj:IsA("AnimationController")
    end
    local function objects()
        if cache then return cache end
        cache={}; index={}
        for _,obj in ipairs(workspace:GetDescendants()) do
            if relevant(obj) then table.insert(cache,obj); index[obj]=#cache end
        end
        added=track(workspace.DescendantAdded:Connect(function(obj)
            if cache and relevant(obj) and not index[obj] then
                table.insert(cache,obj); index[obj]=#cache
                for _,key in ipairs({"LocalLights","SurfaceEffects","EnvironmentAnimations"}) do
                    if FPS.State[key] then pcall(apply,key,obj) end
                end
            end
        end))
        removing=track(workspace.DescendantRemoving:Connect(function(obj)
            if index and index[obj] then
                local i=index[obj]
                cache[i]=false; index[obj]=nil
            end
        end))
        return cache
    end
    local function restore(key)
        for obj,entry in pairs(saved[key]) do
            pcall(function()
                if entry.track then
                    if entry.playing then entry.track:Play(0.15,entry.weight,entry.speed); entry.track.TimePosition=entry.position end
                else obj[entry.property]=entry.value end
            end)
        end
        table.clear(saved[key])
    end
    local function setProperty(key,obj,property,value)
        if saved[key][obj] then return end
        local original=obj[property]
        obj[property]=value
        saved[key][obj]={property=property,value=original}
    end
    apply=function(key,obj)
        if key=="HideSun" then
            if obj:IsA("Sky") and obj.Parent==Lighting then setProperty(key,obj,"SunAngularSize",0) end
        elseif key=="LocalLights" then
            if obj:IsA("Light") then setProperty(key,obj,"Enabled",false) end
        elseif key=="SurfaceEffects" then
            -- Only explicitly marked decorative surface GUIs are affected.
            if obj:IsA("SurfaceGui") and collection:HasTag(obj,"NineEyesDecorative") then setProperty(key,obj,"Enabled",false) end
        elseif key=="EnvironmentAnimations" then
            if obj:IsA("AnimationController") and collection:HasTag(obj,"NineEyesDecorative") then
                local animator=obj:FindFirstChildOfClass("Animator")
                if animator then
                    for _,anim in ipairs(animator:GetPlayingAnimationTracks()) do
                        if not saved[key][anim] then
                            local entry={track=anim,playing=anim.IsPlaying,weight=anim.WeightCurrent,speed=anim.Speed,position=anim.TimePosition}
                            anim:Stop(0.15)
                            saved[key][anim]=entry
                        end
                    end
                end
            end
        end
    end
    local function step(dt)
        local limit=Settings.OptimizationAdaptiveBatch and math.clamp(math.floor(0.002/math.max(dt,0.001)*800),16,256) or 128
        local budget=os.clock()+0.002
        while #jobs>0 and limit>0 and os.clock()<budget do
            local job=jobs[1]
            if generations[job.key]~=job.generation or not FPS.State[job.key] then
                table.remove(jobs,1)
            else
                local obj=job.list[job.index]
                if obj==nil then table.remove(jobs,1)
                elseif obj==false then job.index=job.index+1; limit=limit-1
                else
                    job.index=job.index+1; limit=limit-1
                    pcall(apply,job.key,obj)
                end
            end
        end
        if #jobs==0 and worker then untrack(worker); worker=nil end
    end
    local function toggle(key,enabled)
        enabled=enabled==true
        if FPS.State[key]==enabled then return end
        FPS.State[key]=enabled; syncUI(key,enabled)
        generations[key]=generations[key]+1
        if not enabled then
            restore(key)
            if key=="HideSun" and createdSky then pcall(function() createdSky:Destroy() end); createdSky=nil end
            clearCacheIfIdle(); return
        end
        if key=="HideSun" and not Lighting:FindFirstChildOfClass("Sky") then
            createdSky=Instance.new("Sky")
            createdSky.SunAngularSize=0
            createdSky.Parent=Lighting
        end
        local list=key=="HideSun" and Lighting:GetChildren() or objects()
        table.insert(jobs,{key=key,generation=generations[key],list=list,index=1})
        if not worker then worker=track(RunService.Heartbeat:Connect(step)) end
    end
    function FPS.ToggleHideSun(v) toggle("HideSun",v) end
    function FPS.ToggleLocalLights(v) toggle("LocalLights",v) end
    function FPS.ToggleSurfaceEffects(v) toggle("SurfaceEffects",v) end
    function FPS.ToggleEnvironmentAnimations(v) toggle("EnvironmentAnimations",v) end
    track(Lighting.ChildAdded:Connect(function(obj)
        if FPS.State.HideSun then pcall(apply,"HideSun",obj) end
    end))
    function FPS.RestoreVisualOptimizations()
        toggle("HideSun",false); toggle("LocalLights",false); toggle("SurfaceEffects",false); toggle("EnvironmentAnimations",false)
        if worker then untrack(worker); worker=nil end
        table.clear(jobs)
    end
end

function FPS.TogglePostFx(st)
    FPS.State.PostFx=st; syncUI("PostFx",st)
    local function apply(d) if d:IsA("PostEffect") then
        if st then
            if FPS.Saved.PostFx[d]==nil then FPS.Saved.PostFx[d]=d.Enabled end
            d.Enabled=false
        elseif FPS.Saved.PostFx[d]~=nil then
            d.Enabled=FPS.Saved.PostFx[d]; FPS.Saved.PostFx[d]=nil
        end
    end end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.PostFx) do pcall(apply,d) end
    end
    if st then
        if FPS.PostFxConn then untrack(FPS.PostFxConn); FPS.PostFxConn=nil end
        FPS.PostFxConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.PostFxConn then untrack(FPS.PostFxConn); FPS.PostFxConn=nil end
end

function FPS.ToggleShadows(st)
    FPS.State.NoShadows=st; syncUI("NoShadows",st)
    if st then
        if FPS.Saved.GlobalShadows==nil then
            FPS.Saved.GlobalShadows=Lighting.GlobalShadows
            FPS.Saved.ShadowSoftness=Lighting.ShadowSoftness
        end
        Lighting.GlobalShadows=false
        Lighting.ShadowSoftness=0
    else
        if FPS.Saved.GlobalShadows~=nil then Lighting.GlobalShadows=FPS.Saved.GlobalShadows end
        if FPS.Saved.ShadowSoftness~=nil then Lighting.ShadowSoftness=FPS.Saved.ShadowSoftness end
        FPS.Saved.GlobalShadows=nil; FPS.Saved.ShadowSoftness=nil
    end
    local function applyPart(d)
        if d:IsA("BasePart") then
            if st then
                if FPS.Saved.CastShadow[d]==nil then FPS.Saved.CastShadow[d]=d.CastShadow end
                d.CastShadow=false
            else
                if FPS.Saved.CastShadow[d]~=nil then
                    d.CastShadow=FPS.Saved.CastShadow[d]; FPS.Saved.CastShadow[d]=nil
                end
            end
        end
    end
    if st then forEach(applyPart) else
        for d in pairs(FPS.Saved.CastShadow) do pcall(applyPart,d) end
    end
    if st then
        if FPS.ShadowConn then untrack(FPS.ShadowConn); FPS.ShadowConn=nil end
        FPS.ShadowConn=track(game.DescendantAdded:Connect(function(d) pcall(applyPart,d) end))
    elseif FPS.ShadowConn then untrack(FPS.ShadowConn); FPS.ShadowConn=nil end
    pcall(function()
        if sethiddenproperty then
            if st then
                if FPS.Saved.Technology==nil then
                    local ok,val=pcall(function() return Lighting.Technology end)
                    if ok then FPS.Saved.Technology=val end
                end
                if FPS.Saved.Technology~=nil then sethiddenproperty(Lighting,"Technology",2) end
            else
                if FPS.Saved.Technology~=nil then
                    sethiddenproperty(Lighting,"Technology",FPS.Saved.Technology)
                    FPS.Saved.Technology=nil
                end
            end
        end
    end)

end

function FPS.ToggleLowRender(st)
    FPS.State.LowRender=st; syncUI("LowRender",st)
    pcall(function()
        if st then
            if FPS.Saved.QualityLevel==nil then FPS.Saved.QualityLevel=settings().Rendering.QualityLevel end
            if FPS.Saved.MeshPartDetailLevel==nil then FPS.Saved.MeshPartDetailLevel=settings().Rendering.MeshPartDetailLevel end
            settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
            settings().Rendering.MeshPartDetailLevel=Enum.MeshPartDetailLevel.Level04
        else
            if FPS.Saved.QualityLevel~=nil then settings().Rendering.QualityLevel=FPS.Saved.QualityLevel end
            if FPS.Saved.MeshPartDetailLevel~=nil then settings().Rendering.MeshPartDetailLevel=FPS.Saved.MeshPartDetailLevel end
            FPS.Saved.QualityLevel=nil; FPS.Saved.MeshPartDetailLevel=nil
        end
    end)
end

-- Distance-based visual detail. Never changes collisions or character animation tracks.
do
    local candidates,index,originalLOD,originalEffects={},{},{},{}
    local originalEffectOpacity={}
    local pausedTracks,animatorTracks={},{}
    local originalRocks,rockClass={},{}
    FPS.DistanceStats={meshes=0,effects=0,rocks=0,unlocated=0,errors=0}
    local added,removed,worker
    local lodSuspended,effectsSuspended=false,false
    local cursor,waitTime,scan,scanIndex=1,0,nil,1
    local effectTypes={ParticleEmitter=true,Beam=true,Trail=true,Smoke=true,Fire=true,Sparkles=true,PointLight=true,SpotLight=true,SurfaceLight=true,Highlight=true}
    local rockNames={rock=true,rocks=true,boulder=true,boulders=true,rubble=true,debris=true}
    local function namedRock(obj)
        if not obj:IsA("BasePart") then return false end
        local node=obj
        local found=false
        while node and node~=workspace do
            if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then return false end
            local name=node.Name:lower():gsub("[%s_%-]",""):gsub("%d+$","")
            if rockNames[name] then found=true end
            node=node.Parent
        end
        return found
    end
    local function relevant(obj)
        return obj:IsA("MeshPart") or obj:IsA("Animator") or effectTypes[obj.ClassName]==true or namedRock(obj)
    end
    local function restoreOne(map,obj,prop)
        local value=map[obj]
        if value~=nil then pcall(function() obj[prop]=value end); map[obj]=nil end
    end
    local function restoreAll(map,prop)
        for obj in pairs(map) do restoreOne(map,obj,prop) end
    end
    local function restoreEffect(obj)
        restoreOne(originalEffects,obj,"Enabled")
        restoreOne(originalEffectOpacity,obj,"LocalTransparencyModifier")
    end
    local function restoreEffects()
        for obj in pairs(originalEffects) do restoreEffect(obj) end
        for obj in pairs(originalEffectOpacity) do restoreEffect(obj) end
    end
    local function add(obj)
        if relevant(obj) and not index[obj] then
            table.insert(candidates,obj); index[obj]=#candidates
            rockClass[obj]=namedRock(obj)
        end
    end
    local function inCharacter(obj)
        local node=obj.Parent
        while node and node~=workspace do
            if node:IsA("Model") and Players:GetPlayerFromCharacter(node) then return true end
            node=node.Parent
        end
        return false
    end
    local function position(obj)
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Highlight") and obj.Adornee then
            local target=obj.Adornee
            if target:IsA("BasePart") then return target.Position end
            if target:IsA("Model") then return target:GetPivot().Position end
        end
        local parent=obj.Parent
        while parent and parent~=workspace do
            if parent:IsA("Attachment") then return parent.WorldPosition end
            if parent:IsA("BasePart") then return parent.Position end
            if parent:IsA("Model") then return parent:GetPivot().Position end
            parent=parent.Parent
        end
        return nil
    end
    local function playerAnimator(obj)
        if not obj:IsA("Animator") then return nil end
        local humanoid=obj.Parent
        local model=humanoid and humanoid.Parent
        if not humanoid or not humanoid:IsA("Humanoid") or not model or not model:IsA("Model") then return nil end
        local owner=Players:GetPlayerFromCharacter(model)
        if not owner or owner==player then return nil end
        return model:FindFirstChild("HumanoidRootPart")
    end
    local function restoreTracks(obj)
        local tracks=animatorTracks[obj]
        if not tracks then return end
        for anim in pairs(tracks) do
            local speed=pausedTracks[anim]
            if speed~=nil then pcall(function() if anim.IsPlaying then anim:AdjustSpeed(speed) end end); pausedTracks[anim]=nil end
        end
        animatorTracks[obj]=nil
    end
    local function restoreAllTracks()
        for obj in pairs(animatorTracks) do restoreTracks(obj) end
    end
    local function distance(obj,origin)
        if obj:IsA("Animator") then
            local root=playerAnimator(obj)
            return root and (root.Position-origin).Magnitude or nil
        end
        if obj:IsA("Beam") or obj:IsA("Trail") then
            local a,b=obj.Attachment0,obj.Attachment1
            if not a or not b then return nil end
            -- Keep effects visible when either endpoint is nearby.
            local start,finish=a.WorldPosition,b.WorldPosition
            local segment=finish-start
            local t=segment:Dot(segment)>0 and math.clamp((origin-start):Dot(segment)/segment:Dot(segment),0,1) or 0
            return (start+segment*t-origin).Magnitude
        end
        local p=position(obj)
        return p and (p-origin).Magnitude or nil
    end
    local function process(obj,origin)
        local dist=distance(obj,origin)
        if not dist then
            if effectTypes[obj.ClassName] then FPS.DistanceStats.unlocated=FPS.DistanceStats.unlocated+1 end
            if obj:IsA("Animator") then restoreTracks(obj) end
            return
        end
        if rockClass[obj] and FPS.State.DistanceRocks and not inCharacter(obj) then
            local threshold=math.clamp(tonumber(Settings.DistanceEffectsRange) or 350,50,2000)
            -- Measure to the approximate surface of large rocks, not just their center.
            local rockDistance=math.max(0,dist-obj.Size.Magnitude*.5)
            if rockDistance>threshold then
                if originalRocks[obj]==nil then originalRocks[obj]=obj.LocalTransparencyModifier end
                obj.LocalTransparencyModifier=1
                FPS.DistanceStats.rocks=FPS.DistanceStats.rocks+1
            elseif rockDistance<threshold*.85 then restoreOne(originalRocks,obj,"LocalTransparencyModifier") end
        end
        if obj:IsA("Animator") then
            if not FPS.State.DistanceAnimations or not playerAnimator(obj) then restoreTracks(obj); return end
            local threshold=math.clamp(tonumber(Settings.DistanceEffectsRange) or 350,50,2000)
            if dist>threshold then
                local tracks=animatorTracks[obj] or {}
                animatorTracks[obj]=tracks
                for _,anim in ipairs(obj:GetPlayingAnimationTracks()) do
                    if pausedTracks[anim]==nil then
                        local speed=anim.Speed
                        anim:AdjustSpeed(0)
                        pausedTracks[anim]=speed; tracks[anim]=true
                    end
                end
            elseif dist<threshold*.85 then restoreTracks(obj) end
        elseif obj:IsA("MeshPart") then
            if not FPS.State.DistanceLOD or lodSuspended or inCharacter(obj) then
                restoreOne(originalLOD,obj,"RenderFidelity"); return
            end
            local threshold=math.clamp(tonumber(Settings.LODDistance) or 250,50,2000)
            if dist>threshold and originalLOD[obj]==nil then
                local old=obj.RenderFidelity
                obj.RenderFidelity=Enum.RenderFidelity.Performance
                originalLOD[obj]=old
            
            elseif dist<threshold*.85 then restoreOne(originalLOD,obj,"RenderFidelity") end
        elseif effectTypes[obj.ClassName] then
            if not FPS.State.DistanceEffects or effectsSuspended then
                restoreEffect(obj); return
            end
            local threshold=math.clamp(tonumber(Settings.DistanceEffectsRange) or 350,50,2000)
            if dist>threshold then
                -- Emit() can render even when Enabled is false. Local opacity also
                -- covers manually emitted particles and existing trail segments.
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                    if originalEffectOpacity[obj]==nil then
                        originalEffectOpacity[obj]=obj.LocalTransparencyModifier
                    end
                    obj.LocalTransparencyModifier=1
                end
                if originalEffects[obj]==nil then originalEffects[obj]=obj.Enabled end
                if obj.Enabled then obj.Enabled=false end
            elseif dist<threshold*.85 then restoreEffect(obj) end
        end
    end
    local function stopWorker()
        if worker then untrack(worker); worker=nil end
        if FPS.DistanceStatus then pcall(FPS.DistanceStatus,{meshes=0,effects=0,rocks=0,unlocated=0,errors=0}) end
        if added then untrack(added); added=nil end
        if removed then untrack(removed); removed=nil end
        table.clear(candidates); table.clear(index); table.clear(rockClass); cursor=1; waitTime=0; scan=nil; scanIndex=1
    end
    local function startWorker()
        if worker then return end
        scan=workspace:GetDescendants(); scanIndex=1
        added=track(workspace.DescendantAdded:Connect(function(obj)
            add(obj)
            if FPS.State.DistanceEffects and effectTypes[obj.ClassName] then
                task.defer(function()
                    if Unloaded or not worker or not obj:IsDescendantOf(workspace) then return end
                    local char=player.Character
                    local root=char and char:FindFirstChild("HumanoidRootPart")
                    local camera=workspace.CurrentCamera
                    local origin=root and root.Position or (camera and camera.CFrame.Position)
                    if origin then pcall(process,obj,origin) end
                end)
            end
        end))
        removed=track(workspace.DescendantRemoving:Connect(function(obj)
            local i=index[obj]
            if i then candidates[i]=false; index[obj]=nil end
            restoreOne(originalLOD,obj,"RenderFidelity")
            restoreEffect(obj)
            restoreOne(originalRocks,obj,"LocalTransparencyModifier")
            rockClass[obj]=nil
            restoreTracks(obj)
        end))
        worker=track(RunService.Heartbeat:Connect(function(dt)
            if Unloaded then return end
            if waitTime>0 then waitTime=waitTime-dt; return end
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            local camera=workspace.CurrentCamera
            local origin=root and root.Position or (camera and camera.CFrame.Position)
            if not origin then return end
            local budget=Settings.OptimizationAdaptiveBatch and math.clamp(math.floor(2/math.max(dt*1000,1)*800),32,256) or 128
            local deadline=os.clock()+.002
            while scan and budget>0 and os.clock()<deadline do
                local obj=scan[scanIndex]
                if not obj then scan=nil; break end
                scanIndex=scanIndex+1; budget=budget-1
                if obj.Parent then pcall(add,obj) end
            end
            if scan then return end
            while cursor<=#candidates and budget>0 and os.clock()<deadline do
                local obj=candidates[cursor]; cursor=cursor+1; budget=budget-1
                if obj then
                    local ok=pcall(process,obj,origin)
                    if not ok then FPS.DistanceStats.errors=FPS.DistanceStats.errors+1 end
                end
            end
            if cursor>#candidates then
                local stats=FPS.DistanceStats
                local n=0 for _ in pairs(originalLOD) do n=n+1 end; stats.meshes=n
                n=0 for _ in pairs(originalEffects) do n=n+1 end; stats.effects=n
                n=0 for _ in pairs(originalRocks) do n=n+1 end; stats.rocks=n
                if FPS.DistanceStatus then pcall(FPS.DistanceStatus,stats) end
                stats.unlocated=0; stats.errors=0
                cursor=1; waitTime=.5
            end
        end))
    end
    local function refresh()
        if FPS.State.DistanceLOD or FPS.State.DistanceEffects or FPS.State.DistanceAnimations or FPS.State.DistanceRocks then startWorker() else stopWorker() end
    end
    function FPS.ToggleDistanceLOD(v)
        FPS.State.DistanceLOD=v==true; syncUI("DistanceLOD",v)
        if not v then restoreAll(originalLOD,"RenderFidelity") end
        refresh()
    end
    function FPS.ToggleDistanceEffects(v)
        FPS.State.DistanceEffects=v==true; syncUI("DistanceEffects",v)
        if not v then restoreEffects() end
        refresh()
    end
    function FPS.ToggleDistanceRocks(v)
        FPS.State.DistanceRocks=v==true; syncUI("DistanceRocks",v)
        if not v then restoreAll(originalRocks,"LocalTransparencyModifier") end
        refresh()
    end
    function FPS.ToggleDistanceAnimations(v)
        FPS.State.DistanceAnimations=v==true; syncUI("DistanceAnimations",v)
        if not v then restoreAllTracks() end
        refresh()
    end
    function FPS.SuspendDistanceLOD()
        lodSuspended=true; restoreAll(originalLOD,"RenderFidelity")
    end
    function FPS.ResumeDistanceLOD() lodSuspended=FPS.State.MeshCache==true; cursor=1 end
    function FPS.SuspendDistanceEffects()
        effectsSuspended=true; restoreEffects()
    end
    function FPS.ResumeDistanceEffects() effectsSuspended=false; cursor=1 end
    function FPS.RestoreDistanceOptimizations()
        FPS.ToggleDistanceLOD(false); FPS.ToggleDistanceEffects(false); FPS.ToggleDistanceAnimations(false); FPS.ToggleDistanceRocks(false)
    end
end

function FPS.ToggleLowMeshes(st)
    FPS.State.LowMeshes=st; syncUI("LowMeshes",st)
    local function apply(d)
        if d:IsA("BasePart") then
            if st then
                if FPS.Saved.LowMeshes[d]==nil then
                    FPS.Saved.LowMeshes[d]={
                        Reflectance=d.Reflectance,Material=d.Material
                    }
                end
                d.Reflectance=0; d.Material=Enum.Material.Plastic
            else
                local saved=FPS.Saved.LowMeshes[d]
                if saved then
                    d.Reflectance=saved.Reflectance; d.Material=saved.Material
                    FPS.Saved.LowMeshes[d]=nil
                end
            end
        end
    end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.LowMeshes) do pcall(apply,d) end
    end
    if st then
        if FPS.MeshConn then untrack(FPS.MeshConn); FPS.MeshConn=nil end
        FPS.MeshConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.MeshConn then untrack(FPS.MeshConn); FPS.MeshConn=nil end
end

function FPS.ToggleClothes(st)
    FPS.State.RemoveClothes=st; syncUI("RemoveClothes",st)
    local function apply(d)
        if d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
            if d:IsDescendantOf(player.Character or player) then return end
            if st then
                if FPS.Saved.Clothes[d]==nil then
                    local prop=d:IsA("Shirt") and "ShirtTemplate"
                        or (d:IsA("Pants") and "PantsTemplate" or "Graphic")
                    FPS.Saved.Clothes[d]={Property=prop,Value=d[prop]}
                end
                local saved=FPS.Saved.Clothes[d]
                if saved then d[saved.Property]="" end
            else
                local saved=FPS.Saved.Clothes[d]
                if saved then pcall(function() d[saved.Property]=saved.Value end); FPS.Saved.Clothes[d]=nil end
            end
        end
    end
    if st then
        forEach(apply)
        if FPS.ClothesConn then untrack(FPS.ClothesConn); FPS.ClothesConn=nil end
        FPS.ClothesConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.ClothesConn then
        untrack(FPS.ClothesConn); FPS.ClothesConn=nil
        for d,saved in pairs(FPS.Saved.Clothes) do
            pcall(function() if d.Parent then d[saved.Property]=saved.Value end end)
            FPS.Saved.Clothes[d]=nil
        end
    end
end

function FPS.ToggleWater(st)
    FPS.State.LowWater=st; syncUI("LowWater",st)
    local terrain=workspace:FindFirstChildOfClass("Terrain"); if not terrain then return end
    if st then
        if not FPS.Saved.Water.Terrain then
            FPS.Saved.Water.Terrain=terrain
            FPS.Saved.Water.WaterWaveSize=terrain.WaterWaveSize
            FPS.Saved.Water.WaterWaveSpeed=terrain.WaterWaveSpeed
            FPS.Saved.Water.WaterReflectance=terrain.WaterReflectance
            FPS.Saved.Water.WaterTransparency=terrain.WaterTransparency
        end
        terrain.WaterWaveSize=0; terrain.WaterWaveSpeed=0
        terrain.WaterReflectance=0; terrain.WaterTransparency=0
    elseif FPS.Saved.Water.Terrain==terrain then
        for prop,value in pairs(FPS.Saved.Water) do
            if prop~="Terrain" then pcall(function() terrain[prop]=value end) end
        end
        FPS.Saved.Water={}
    end
end

function FPS.ToggleDecals(st)
    FPS.State.Decals=st; syncUI("Decals",st)
    local function apply(d)
        if d:IsA("Decal") or d:IsA("Texture") then
            if st then FPS.Saved.Decals[d]=FPS.Saved.Decals[d] or d.Transparency; d.Transparency=1
            elseif FPS.Saved.Decals[d]~=nil then
            d.Transparency=FPS.Saved.Decals[d]; FPS.Saved.Decals[d]=nil
        end
        end
    end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.Decals) do pcall(apply,d) end
    end
    if st then
        if FPS.DecalConn then untrack(FPS.DecalConn); FPS.DecalConn=nil end
        FPS.DecalConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.DecalConn then untrack(FPS.DecalConn); FPS.DecalConn=nil end
end

function FPS.ToggleTerrainDetail(st)
    FPS.State.TerrainDetail=st; syncUI("TerrainDetail",st)
    local terrain=workspace:FindFirstChildOfClass("Terrain"); if not terrain then return end
    pcall(function()
        if st then
            local terrainCompat=terrain :: any
            if FPS.Saved.TerrainDecoration==nil then FPS.Saved.TerrainDecoration=terrainCompat.Decoration end
            terrainCompat.Decoration=false
        elseif FPS.Saved.TerrainDecoration~=nil then
            local terrainCompat=terrain :: any
            terrainCompat.Decoration=FPS.Saved.TerrainDecoration; FPS.Saved.TerrainDecoration=nil
        end
    end)
end

function FPS.ToggleFog(st)
    FPS.State.NoFog=st; syncUI("NoFog",st)
    if st then
        if FPS.Saved.FogStart==nil then FPS.Saved.FogStart=Lighting.FogStart; FPS.Saved.FogEnd=Lighting.FogEnd end
        Lighting.FogStart=9e9; Lighting.FogEnd=9e9
    elseif FPS.Saved.FogStart~=nil then
        Lighting.FogStart=FPS.Saved.FogStart; Lighting.FogEnd=FPS.Saved.FogEnd
        FPS.Saved.FogStart=nil; FPS.Saved.FogEnd=nil
    end
end

function FPS.ToggleSounds(st)
    FPS.State.RemoveSounds=st; syncUI("RemoveSounds",st)
    local function apply(d) if d:IsA("Sound") then
        if st then FPS.Saved.Sounds[d]=FPS.Saved.Sounds[d] or d.Volume; d.Volume=0
        elseif FPS.Saved.Sounds[d]~=nil then
            d.Volume=FPS.Saved.Sounds[d]; FPS.Saved.Sounds[d]=nil
        end
    end end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.Sounds) do pcall(apply,d) end
    end
    if st then
        if FPS.SoundConn then untrack(FPS.SoundConn); FPS.SoundConn=nil end
        FPS.SoundConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.SoundConn then untrack(FPS.SoundConn); FPS.SoundConn=nil end
end

function FPS.TogglePhysicsThrottle(st)
    FPS.State.PhysicsThrottle=st; syncUI("PhysicsThrottle",st)
    if Lat.State then
        Lat.State.PhysicsUnthrottle=st
        syncUI("PhysicsUnthrottle",st)
    end
    local oldIdentity=nil
    pcall(function() if getthreadidentity then oldIdentity=getthreadidentity() end end)
    pcall(function() if setthreadidentity then setthreadidentity(8) end end)
    pcall(function()
        local physics=settings().Physics
        if st then
            if FPS.Saved.Physics.ThrottleAdjustTime==nil then
                FPS.Saved.Physics.ThrottleAdjustTime=physics.ThrottleAdjustTime
                FPS.Saved.Physics.AllowSleep=physics.AllowSleep
                FPS.Saved.Physics.PhysicsEnvironmentalThrottle=physics.PhysicsEnvironmentalThrottle
            end
            physics.ThrottleAdjustTime=math.huge; physics.AllowSleep=true
            physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.Disabled
        elseif FPS.Saved.Physics.ThrottleAdjustTime~=nil then
            physics.ThrottleAdjustTime=FPS.Saved.Physics.ThrottleAdjustTime
            physics.AllowSleep=FPS.Saved.Physics.AllowSleep
            physics.PhysicsEnvironmentalThrottle=FPS.Saved.Physics.PhysicsEnvironmentalThrottle
            FPS.Saved.Physics={}
        end
    end)
    if oldIdentity~=nil then pcall(function() if setthreadidentity then setthreadidentity(oldIdentity) end end) end
end

function FPS.ToggleMaterialService(st)
    FPS.State.NoMaterialService=st; syncUI("NoMaterialService",st)
    pcall(function()
        local service=game:GetService("MaterialService")
        if st then
            if FPS.Saved.MaterialUse2022==nil then FPS.Saved.MaterialUse2022=service.Use2022Materials end
            service.Use2022Materials=false
        elseif FPS.Saved.MaterialUse2022~=nil then
            service.Use2022Materials=FPS.Saved.MaterialUse2022; FPS.Saved.MaterialUse2022=nil
        end
    end)
end

function FPS.ToggleTextLabels(st)
    FPS.State.DisableTextLabels=st; syncUI("DisableTextLabels",st)
    local function apply(d)
        if st then
            if (d:IsA("BillboardGui") or d:IsA("TextLabel") or d:IsA("TextButton")) and d:IsDescendantOf(workspace) then
                local prop=d:IsA("BillboardGui") and "Enabled" or "Visible"
                if FPS.Saved.TextLabels[d]==nil then FPS.Saved.TextLabels[d]={prop=prop,value=d[prop]} end
                d[prop]=false
            end
        else
            local old=FPS.Saved.TextLabels[d]
            if old then d[old.prop]=old.value; FPS.Saved.TextLabels[d]=nil end
        end
    end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.TextLabels) do pcall(apply,d) end
    end
    if st then
        if FPS.TextConn then untrack(FPS.TextConn); FPS.TextConn=nil end
        FPS.TextConn=track(game.DescendantAdded:Connect(function(d) pcall(apply,d) end))
    elseif FPS.TextConn then untrack(FPS.TextConn); FPS.TextConn=nil end
end

-- FPS is unlimited by default. A cap is only applied when the user enables it.
function FPS.SetLimit(enabled, limit)
    if type(limit)=="number" then
        limit=math.clamp(math.floor(limit+0.5),30,360)
        if limit<360 then Settings.FPSLimit=limit end
    end
    -- The final slider stop (360) is a dedicated Unlimited position.
    Settings.FPSLimitEnabled = enabled == true and limit ~= 360
    FPS.State.UncappedFPS = not Settings.FPSLimitEnabled
    syncUI("UncappedFPS",FPS.State.UncappedFPS)
    pcall(function()
        if type(setfpscap)=="function" then
            setfpscap(Settings.FPSLimitEnabled and Settings.FPSLimit or 0)
        end
    end)
end
function FPS.ToggleFPSUncap(st)
    -- Compatibility for older presets; never reintroduce a hidden 60 FPS cap.
    if st then FPS.SetLimit(false, Settings.FPSLimit) end
end
-- Explicitly remove any executor cap left over from an earlier script session.
FPS.SetLimit(false, Settings.FPSLimit)

function FPS.ToggleFrameSkip(st)
    FPS.State.FrameSkip=false
    syncUI("FrameSkip",false)
    if st then
        pcall(function()
            StarterGui:SetCore("SendNotification",{
                Title="nine eyes",Text="Frame Skip is not exposed by this executor.",Duration=3
            })
        end)
    end
end

function FPS.ToggleMeshCache(st)
    if st then FPS.SuspendDistanceLOD() end
    FPS.State.MeshCache=st; syncUI("MeshCache",st)
    local function apply(d)
        if d:IsA("MeshPart") then
            if st then
                if FPS.Saved.MeshCache[d]==nil then FPS.Saved.MeshCache[d]=d.RenderFidelity end
                d.RenderFidelity=Enum.RenderFidelity.Performance
            elseif FPS.Saved.MeshCache[d]~=nil then
                d.RenderFidelity=FPS.Saved.MeshCache[d]
                FPS.Saved.MeshCache[d]=nil
            end
        end
    end
    if st then forEach(apply) else
        for d in pairs(FPS.Saved.MeshCache) do pcall(apply,d) end
    end
    if st then
        if FPS.MeshCacheConn then untrack(FPS.MeshCacheConn); FPS.MeshCacheConn=nil end
        FPS.MeshCacheConn=track(game.DescendantAdded:Connect(function(d)
            if d:IsA("MeshPart") then
                if FPS.Saved.MeshCache[d]==nil then FPS.Saved.MeshCache[d]=d.RenderFidelity end
                pcall(function() d.RenderFidelity=Enum.RenderFidelity.Performance end)
            end
        end))
    elseif FPS.MeshCacheConn then untrack(FPS.MeshCacheConn); FPS.MeshCacheConn=nil end
    if not st then FPS.ResumeDistanceLOD() end
end

function FPS.ClearNil() pcall(function() if getnilinstances then for _,v in ipairs(getnilinstances()) do pcall(v.Destroy,v) end end end) end

function FPS.ApplyFullPreset()
    FPS.ToggleParticles(true); FPS.TogglePostFx(true); FPS.ToggleShadows(true); FPS.ToggleLowRender(true)
    FPS.ToggleLowMeshes(true); FPS.ToggleWater(true); FPS.ToggleDecals(true); FPS.ToggleTerrainDetail(true)
    FPS.ToggleFog(true); FPS.ToggleSounds(true); FPS.TogglePhysicsThrottle(true); FPS.ToggleTextLabels(true)
end
function FPS.ApplyNonGraphicsPreset()
    FPS.ToggleSounds(true); FPS.TogglePhysicsThrottle(true); FPS.ToggleTextLabels(true); FPS.ToggleFPSUncap(true); FPS.ClearNil()
end

--// ================= LATENCY (network only) =================
Lat.State={MinRepLag=false,LowOutgoingLag=false,PhysicsUnthrottle=false,KBPSLimit=false}
Lat.Saved={RepLag=nil,OutLag=nil,KBPS=nil}

function Lat.ToggleMinRepLag(st)
    Lat.State.MinRepLag=st
    pcall(function()
        if st then
            if Lat.Saved.RepLag==nil then Lat.Saved.RepLag=settings().Network.IncomingReplicationLag end
            settings().Network.IncomingReplicationLag=0
        else
            if Lat.Saved.RepLag~=nil then settings().Network.IncomingReplicationLag=Lat.Saved.RepLag; Lat.Saved.RepLag=nil end
        end
    end)
end

function Lat.ToggleLowOutgoingLag(st)
    Lat.State.LowOutgoingLag=st
    pcall(function()
        if st then
            local networkCompat=settings().Network :: any
            if Lat.Saved.OutLag==nil then Lat.Saved.OutLag=networkCompat.OutgoingReplicationLag end
            networkCompat.OutgoingReplicationLag=0
        else
            if Lat.Saved.OutLag~=nil then
                local networkCompat=settings().Network :: any
                networkCompat.OutgoingReplicationLag=Lat.Saved.OutLag
                Lat.Saved.OutLag=nil
            end
        end
    end)
end

function Lat.TogglePhysicsUnthrottle(st)
    Lat.State.PhysicsUnthrottle=st
    FPS.TogglePhysicsThrottle(st)
end

function Lat.ToggleKBPSLimit(st)
    Lat.State.KBPSLimit=st
    pcall(function()
        local nc=game:GetService("NetworkClient")
        if nc and nc.SetOutgoingKBPSLimit then
            if st then nc:SetOutgoingKBPSLimit(math.huge)
            else nc:SetOutgoingKBPSLimit(0) end
        end
    end)
end

function Lat.Reconnect()
    task.spawn(function()
        local ok=pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,player) end)
        if not ok then pcall(function() TeleportService:Teleport(game.PlaceId,player) end) end
    end)
    StarterGui:SetCore("SendNotification",{Title="nine eyes",Text="Reconnecting...",Duration=2})
end

function Lat.GetServerInfo()
    local info={PlaceId=game.PlaceId,JobId=game.JobId}
    pcall(function() info.Region=game:GetService("NetworkClient"):GetServerRegion() end)
    return info
end

--// ================= PING (MS) =================
local function getPing()
    local ok,ping=pcall(function()
        local stats=Stats.Network.ServerStatsItem["Data Ping"]
        if stats then return stats:GetValue() end
    end)
    if ok and ping then return ping end
    local okFallback,pingFallback=pcall(function()
        local nc=game:GetService("NetworkClient")
        if nc and nc.GetPing then return nc:GetPing() end
        return nil
    end)
    if okFallback and type(pingFallback)=="number" and pingFallback>=0 then return pingFallback end
    return 0
end

--// ================= FPS/TPS COUNTER =================
local fpsCount=0
local currentFPS=0
local currentMS=0
task.spawn(function()
    while not Unloaded do
        task.wait(1)
        currentFPS=fpsCount
        currentMS=math.floor(getPing()+0.5)
        fpsCount=0
    end
end)

local Counter={
    fpsText=NewText(13,Color3.fromRGB(255,255,255)),
    msText=NewText(13,Color3.fromRGB(255,255,255)),
    hpText=NewText(13,Color3.fromRGB(80,220,130)),
    hpBorder=NewSquare(Color3.fromRGB(12,14,16),true),
    hpBack=NewSquare(Color3.fromRGB(18,20,24),true),
    hpFill=NewSquare(Color3.fromRGB(80,220,130),true),
    watermarkText=NewText(12,Color3.fromRGB(220,220,220)),
}

--// ================= CONFIG =================
local UIRefreshers={}
local applySavedPlayerHighlights=function() end
local applySavedWorldVisuals=function() end
local updateOverlay=function() end
local studio={}
local setSidebarCollapsed=function(_collapsed) end
local applyTabOrder=function() end
local CFG_DIR="nineeyes"
local function ensureDir()
    if not isfolder or not makefolder then return false end
    local ok=pcall(function()
        if not isfolder(CFG_DIR) then makefolder(CFG_DIR) end
    end)
    return ok
end

local function listConfigs()
    local out={}
    if not listfiles or not isfolder or not isfolder(CFG_DIR) then return out end
    local ok,files=pcall(function() return listfiles(CFG_DIR) end)
    if not ok or not files then return out end
    for _,f in ipairs(files) do
        local name=f:match("[^/\\]+$") or f
        local nm=name:match("^(.-)%.json$")
        if nm and nm~="" then table.insert(out,nm) end
    end
    table.sort(out)
    return out
end

local function normalizeConfigName(name)
    if type(name)~="string" then return nil end
    name=name:match("^%s*(.-)%s*$")
    name=name:gsub("[^%w%-%_ ]",""):gsub("%s+","_")
    if name=="" or #name>48 then return nil end
    return name
end

local function saveConfig(name)
    name=normalizeConfigName(name)
    if not name then return false,"invalid config name" end
    if not writefile then return false,"no writefile" end
    if not ensureDir() then return false,"no folder" end
    local data={__version=CONFIG_VERSION,__savedAt=os.time(),settings={},modules={FPS=FPS.State,Latency=Lat.State}}
    for k,v in pairs(Settings) do
        if typeof(v)=="Color3" then data.settings[k]={__c=true,r=v.R,g=v.G,b=v.B}
        elseif typeof(v)=="EnumItem" then
            local enumType=tostring(v.EnumType):match("^Enum%.(.+)$") or "KeyCode"
            data.settings[k]={__e=true,name=v.Name,enum=enumType}
        else data.settings[k]=v end
    end
    local ok=pcall(function() writefile(CFG_DIR.."/"..name..".json",HttpService:JSONEncode(data)) end)
    if ok then return true end
    return false,"write failed"
end

local function loadConfig(name)
    local data
    if type(name)=="table" then
        data=name
    else
    name=normalizeConfigName(name)
    if not name then return false,"invalid config name" end
    if not readfile then return false,"no readfile" end
    if not ensureDir() then return false,"no folder" end
    local ok,raw=pcall(function() return readfile(CFG_DIR.."/"..name..".json") end)
    if not ok or not raw then return false,"read failed" end
    local ok2,decoded=pcall(function() return HttpService:JSONDecode(raw) end)
    data=decoded
    if not ok2 or type(data)~="table" then return false,"decode failed" end
    local ver=data.__version or 1
    if type(ver)~="number" then return false,"invalid config version" end
    if ver>CONFIG_VERSION then return false,"config from newer version ("..tostring(ver)..")" end
    if ver<CONFIG_VERSION then
        StarterGui:SetCore("SendNotification",{Title="nine eyes",Text="Old config v"..tostring(ver)..", loading",Duration=3})
    end
    end
    local src=data.settings or data
    if type(src)~="table" then return false,"invalid settings data" end
    for _,key in ipairs(adaptiveKeys) do
        if type(src[key])=="boolean" then adaptiveOverrides[key]=true end
    end
    for k,v in pairs(src) do
        if type(k)=="string" and k:sub(1,2)~="__" and Settings[k]~=nil then
            if type(v)=="table" and v.__c then
                if type(v.r)=="number" and type(v.g)=="number" and type(v.b)=="number" then
                    Settings[k]=Color3.new(math.clamp(v.r,0,1),math.clamp(v.g,0,1),math.clamp(v.b,0,1))
                end
            elseif type(v)=="table" and v.__e then
                local ok3,item=pcall(function() return Enum[v.enum or "KeyCode"][v.name] end)
                if ok3 and item then Settings[k]=item end
            elseif type(v)==type(Settings[k]) then
                Settings[k]=v
            end
        end
    end
    if src.Overlay_HPStyleVersion==nil and src.Overlay_ShowHP==false then
        Settings.Overlay_ShowHPBar=false; Settings.Overlay_ShowHPText=false
    end
    if Settings.AnimationLoop~="Once" then Settings.AnimationLoop="Loop" end
    Settings.Health_Fixed_Height=math.clamp(Settings.Health_Fixed_Height,10,20)
    Settings.AdaptiveESP_Distance=math.clamp(Settings.AdaptiveESP_Distance,25,1000)
    Settings.Highlight_OutlineOpacity=math.clamp(Settings.Highlight_OutlineOpacity,0,1)
    DC.SetStrongOnly(Settings.DeathCounter_StrongOnly)
    DC.Toggle(Settings.DeathCounter_Enabled)
    local modules=data.modules or {}
    local fps=modules.FPS or {}
    local fpsApply={
        DistanceLOD=FPS.ToggleDistanceLOD,DistanceEffects=FPS.ToggleDistanceEffects,DistanceAnimations=FPS.ToggleDistanceAnimations,DistanceRocks=FPS.ToggleDistanceRocks,
        HideSun=FPS.ToggleHideSun,LocalLights=FPS.ToggleLocalLights,SurfaceEffects=FPS.ToggleSurfaceEffects,EnvironmentAnimations=FPS.ToggleEnvironmentAnimations,
        Particles=FPS.ToggleParticles,PostFx=FPS.TogglePostFx,NoShadows=FPS.ToggleShadows,
        LowRender=FPS.ToggleLowRender,LowMeshes=FPS.ToggleLowMeshes,RemoveClothes=FPS.ToggleClothes,
        LowWater=FPS.ToggleWater,Decals=FPS.ToggleDecals,TerrainDetail=FPS.ToggleTerrainDetail,
        NoFog=FPS.ToggleFog,RemoveSounds=FPS.ToggleSounds,PhysicsThrottle=FPS.TogglePhysicsThrottle,
        NoMaterialService=FPS.ToggleMaterialService,DisableTextLabels=FPS.ToggleTextLabels,
        UncappedFPS=FPS.ToggleFPSUncap,MeshCache=FPS.ToggleMeshCache
    }
    for key,fn in pairs(fpsApply) do if type(fps[key])=="boolean" then pcall(fn,fps[key]) end end
    for _,key in ipairs({"HideSun","LocalLights","SurfaceEffects","EnvironmentAnimations","DistanceLOD","DistanceEffects","DistanceAnimations","DistanceRocks"}) do pcall(fpsApply[key],fps[key]==true) end
    pcall(FPS.ToggleRain,fps.Rain==true)
    pcall(FPS.ToggleClouds,fps.Clouds==true)
    pcall(function() FPS.SetLimit(Settings.FPSLimitEnabled==true,Settings.FPSLimit or 144) end)
    -- Legacy replication overrides are intentionally not restored: they do not reduce real RTT.
    Lat.State.MinRepLag=false
    Lat.State.LowOutgoingLag=false
    Lat.State.PhysicsUnthrottle=false
    Lat.State.KBPSLimit=false
    pcall(applySavedPlayerHighlights)
    pcall(applySavedWorldVisuals)
    for _,refresh in ipairs(UIRefreshers) do pcall(refresh) end
    return true
end

local function deleteConfig(name)
    name=normalizeConfigName(name)
    if not name then return false end
    if not deletefile or not isfolder or not isfolder(CFG_DIR) then return false end
    local path=CFG_DIR.."/"..name..".json"
    if isfile and not isfile(path) then return false end
    return pcall(function() deletefile(path) end)
end

-- Restore an explicitly saved startup profile. Fresh installs remain fully disabled.
-- Startup profile is not auto-applied: every feature starts disabled on launch.


-- NineUI interface
local uiTranslations={
    ["Adaptive ESP"]="Адаптивный ESP",
    ["Anim Studio"]="Студия анимаций",
    ["Anim Studio previews animations and manages IDs, playback and keybinds."]="Студия анимаций показывает предпросмотр и позволяет менять ID, воспроизведение и клавиши.",
    ["Animated borders"]="Анимированные рамки",
    ["Animation"]="Анимация",
    ["Animation IDs"]="ID анимаций",
    ["Apply Skybox ID (six faces)"]="Применить ID неба (шесть сторон)",
    ["Arrow Color"]="Цвет стрелки",
    ["Avatar visibility"]="Видимость аватара",
    ["Bar Width"]="Ширина полоски",
    ["Camera FOV"]="Поле зрения камеры",
    ["Close Studio"]="Закрыть студию",
    ["Corner Length"]="Длина углов",
    ["Critical color"]="Критический цвет",
    ["Custom FOV"]="Своё поле зрения",
    ["Density"]="Плотность",
    ["Detection"]="Отслеживание событий",
    ["Disable Billboard UI"]="Скрыть надписи в мире",
    ["Disable Decorative Environment Animations"]="Отключить декоративные анимации мира",
    ["Disable Decorative Surface Effects"]="Отключить декоративные эффекты поверхностей",
    ["Disable Fog"]="Отключить туман",
    ["Disable Local Lights"]="Отключить локальные источники света",
    ["Disable Materials"]="Отключить материалы",
    ["Distance Effects"]="Эффекты по дистанции",
    ["Distance LOD"]="Детализация по дистанции",
    ["Distance filter: inactive"]="Фильтр дистанции выключен",
    ["Distance limit"]="Лимит дистанции",
    ["Dynamic colors"]="Динамические цвета",
    ["Effects Distance"]="Дистанция эффектов",
    ["Enable Box"]="Включить рамку",
    ["Enable Detection"]="Включить отслеживание событий",
    ["Enable Health"]="Включить полоску здоровья",
    ["FPS advisor: collecting samples"]="Советник FPS собирает данные",
    ["FPS critical"]="Критический FPS",
    ["FPS graph: collecting samples..."]="График FPS собирает данные…",
    ["FPS limit: Unlimited"]="Лимит FPS без ограничений",
    ["FPS warning"]="Предупреждение FPS",
    ["FPS: -- | Ping: -- ms"]="FPS: -- | Пинг: -- мс",
    ["Follow Mouse"]="За курсором",
    ["Full Performance"]="Полная оптимизация",
    ["Game: The Strongest Battlegrounds"]="Игра: The Strongest Battlegrounds",
    ["Health Bar"]="Полоска здоровья",
    ["Health Format"]="Формат здоровья",
    ["Health Text"]="Текст здоровья",
    ["Hide Clouds"]="Скрыть облака",
    ["Hide Distant Rock Visuals"]="Скрыть далёкие камни",
    ["Hide Rain"]="Скрыть дождь",
    ["Hide Sun"]="Скрыть солнце",
    ["Hide arm"]="Скрыть руку",
    ["Hide head and head accessories"]="Скрыть голову и аксессуары",
    ["Hide leg"]="Скрыть ногу",
    ["Job ID: "]="ID сервера: ",
    ["LOD Distance"]="Дистанция детализации",
    ["Live client performance and session diagnostics"]="Производительность клиента и диагностика сессии",
    ["Loop Mode"]="Режим повтора",
    ["Menu key is K."]="Клавиша меню — K.",
    ["Menu toggle key. Click the keybind control and press a new key."]="Нажми на поле клавиши и выбери новую клавишу меню.",
    ["Mesh Cache"]="Кэш мешей",
    ["Move the slider to the far right for Unlimited. Any lower position applies that FPS cap."]="Крайнее правое положение снимает лимит FPS.",
    ["Name Source"]="Источник имени",
    ["Named rocks and debris only. Local visuals only; collisions remain."]="Только камни и обломки. Коллизии сохраняются.",
    ["Other"]="Другое",
    ["Pause Distant Player Animations"]="Приостановить дальние анимации игроков",
    ["Pauses distant player poses locally. May hide animation cues; off by default."]="Локально приостанавливает дальние анимации. По умолчанию выключено.",
    ["Ping critical"]="Критический пинг",
    ["Ping warning"]="Предупреждение о пинге",
    ["Place ID: "]="ID места: ",
    ["Place: "]="Место: ",
    ["Play"]="Воспроизвести",
    ["Play key"]="Клавиша запуска",
    ["Play over other animations"]="Поверх других анимаций",
    ["Playback"]="Воспроизведение",
    ["Playback Speed"]="Скорость воспроизведения",
    ["Players Settings"]="Настройки игроков",
    ["Players Settings recovery"]="Восстановление настроек игроков",
    ["Players: "]="Игроки: ",
    ["Preview animation"]="Предпросмотр анимации",
    ["Preview distance"]="Дистанция предпросмотра",
    ["Preview notification"]="Предпросмотр уведомления",
    ["Preview type"]="Тип предпросмотра",
    ["Remove Clothes"]="Убрать одежду",
    ["Remove Decals"]="Убрать декали",
    ["Remove Sounds"]="Отключить звуки",
    ["Reset FOV"]="Сбросить поле зрения",
    ["Resize the window with the bottom-right handle. Each page uses one stable column with collapsible sections."]="Меняй размер за правый нижний угол. Разделы можно сворачивать.",
    ["Responsive scaling"]="Адаптивный масштаб",
    ["Save Module Profile: Current"]="Сохранить текущий профиль модулей",
    ["Scale adjusts the complete NineUI window and its contents."]="Масштаб меняет размер окна NineUI и содержимого.",
    ["Segmented HP"]="Сегменты здоровья",
    ["Server region: "]="Регион сервера: ",
    ["Session: --"]="Сессия: --",
    ["Show safe zones in Studio"]="Показать безопасные зоны в студии",
    ["Stats position"]="Положение показателей",
    ["Stop"]="Остановить",
    ["Stop preview"]="Остановить предпросмотр",
    ["Stop with F"]="Останавливать по F",
    ["Studio moves the stats as one group. HP text and bar remain separate. Save layouts using Configs."]="Студия перемещает показатели группой. Полоска и текст HP независимы. Сохраняй раскладку в конфиге.",
    ["Theme transitions"]="Переходы темы",
    ["Use published R6 animation IDs."]="Используй опубликованные ID анимаций R6.",
    ["Use theme notification colors"]="Цвета уведомлений из темы",
    ["User ID: "]="ID пользователя: ",
    ["Uses the v2.230 experimental camera-anchor method, but keeps the original CameraSubject untouched to preserve standard ShiftLock character rotation. Shoulder Offset moves the framing right while the mouse cursor remains centered."]="Стабилизация сохраняет стандартную цель камеры. Смещение плеча сдвигает кадр вправо.",
    ["Warning color"]="Цвет предупреждения",
    ["users"]="Игроки",
    ["Animation preview unavailable."]="Предпросмотр анимации недоступен.",
    ["Anim Studio opened."]="Студия анимаций открыта.",
    ["Loop"]="Повтор",
    ["Once"]="Один раз",
    ["Camera"]="Камера",
    ["Custom"]="Вручную",
    ["Solid"]="Однотонный",
    ["Original"]="Оригинал",
    ["Close"]="Закрыть",
    ["Box ESP"]="Рамка",
    ["Box Color"]="Цвет рамки",
    ["Box Size"]="Размер рамки",
    ["Box Style"]="Стиль рамки",
    ["Tracer"]="Трассер",
    ["Tracer Color"]="Цвет трассера",
    ["Tracer Origin"]="Начало трассера",
    ["Tracer Thickness"]="Толщина трассера",
    ["Skeleton"]="Скелет",
    ["Skeleton Color"]="Цвет скелета",
    ["Highlight"]="Подсветка",
    ["Health Background"]="Фон здоровья", ["Health Low Color"]="Цвет низкого HP",
    ["Health High Color"]="Цвет высокого HP", ["Health Border Color"]="Цвет рамки здоровья",
    ["Health Border Width"]="Толщина рамки здоровья", ["HP Low Color"]="Цвет низкого HP",
    ["HP Background"]="Фон HP", ["HP Border Color"]="Цвет рамки HP", ["HP Border Width"]="Толщина рамки HP",
    ["Keep Clothing Textures"]="Сохранить текстуры одежды", ["Keep Head Textures"]="Сохранить текстуры головы",
    ["Preview Background Top"]="Верхний цвет фона превью", ["Preview Background Bottom"]="Нижний цвет фона превью",
    ["Preview Health"]="HP в превью", ["Overlay Studio"]="Студия HUD",
    ["Chams"]="Чамсы",
    ["Enable Chams"]="Включить чамсы",
    ["Material mode"]="Режим текстуры", ["Texture Mode"]="Режим текстуры",
    ["Material"]="Материал",
    ["Solid"]="Однотонный",
    ["Original"]="Оригинал",
    ["SmoothPlastic"]="Гладкий пластик",
    ["Plastic"]="Пластик",
    ["Metal"]="Металл",
    ["Model Color"]="Цвет модели",
    ["Model Opacity"]="Непрозрачность модели",
    ["Outline"]="Контур",
    ["Outline Color"]="Цвет контура",
    ["Outline Opacity"]="Непрозрачность контура",
    ["Depth Mode"]="Режим глубины",
    ["AlwaysOnTop"]="Поверх объектов",
    ["Occluded"]="За объектами",
    ["Highlight Fill"]="Заливка",
    ["Highlight Outline"]="Контур подсветки",
    ["Highlight Opacity"]="Непрозрачность подсветки",
    ["Name ESP"]="Имена",
    ["Name Color"]="Цвет имени",
    ["Name Size"]="Размер имени",
    ["Name Format"]="Формат имени",
    ["Name Outline"]="Контур имени",
    ["Distance ESP"]="Дистанция",
    ["Distance Color"]="Цвет дистанции",
    ["Distance Size"]="Размер дистанции",
    ["Distance Unit"]="Единица дистанции",
    ["Offscreen Arrow"]="Стрелка за экраном",
    ["Indicator Color"]="Цвет индикатора",
    ["Indicator Size"]="Размер индикатора",
    ["Other ESP"]="Другие метки",
    ["Name / Distance"]="Имя / Дистанция",
    ["Strong Skills Only"]="Только сильные способности",
    ["Enable FPS Limit"]="Включить лимит FPS",
    ["FPS Limit"]="Лимит FPS",
    ["Frame Rate Control"]="Частота кадров",
    ["Particles"]="Частицы",
    ["Post Effects"]="Постэффекты",
    ["Shadows"]="Тени",
    ["Low Meshes"]="Упрощённые модели",
    ["Low Render Quality"]="Низкое качество рендера",
    ["Low Water"]="Упрощённая вода",
    ["Terrain Detail"]="Детали рельефа",
    ["Physics Throttle"]="Нагрузка физики",
    ["Graphics"]="Графика",
    ["Graphics Preset"]="Пресет графики",
    ["Disable All FPS Optimizations"]="Отключить оптимизации FPS",
    ["Non-Graphics Performance"]="Прочая производительность",
    ["Adaptive UI Performance Guard"]="Адаптивная производительность UI",
    ["Reconnect"]="Переподключиться",
    ["Select Player"]="Выбрать игрока",
    ["Players in this Server"]="Игроки на сервере",
    ["Refresh Player Dropdown"]="Обновить список игроков",
    ["Friend Colors"]="Цвета друзей",
    ["Friend Highlight Color"]="Цвет подсветки друга",
    ["Auto-highlight Friends"]="Подсвечивать друзей",
    ["Player Highlight Color"]="Цвет подсветки игрока",
    ["HUD / Overlay Manager"]="Настройки HUD",
    ["Enable HUD"]="Включить HUD",
    ["Show FPS"]="Показать FPS",
    ["Show Ping"]="Показать пинг",
    ["Show Own HP"]="Показать здоровье",
    ["Show HP Bar"]="Показать полосу здоровья",
    ["Show HP Text"]="Показать текст здоровья",
    ["Show Watermark"]="Показать подпись",
    ["FPS Position"]="Положение FPS",
    ["Ping Position"]="Положение пинга",
    ["HP Bar Position"]="Положение здоровья",
    ["FPS Text Color"]="Цвет FPS",
    ["Ping Text Color"]="Цвет пинга",
    ["FPS Text Size"]="Размер FPS",
    ["Ping Text Size"]="Размер пинга",
    ["HP Bar Color"]="Цвет полосы здоровья",
    ["HP Bar Height"]="Высота полосы здоровья",
    ["HP Bar Width"]="Ширина полосы здоровья",
    ["HP Text Format"]="Формат здоровья",
    ["HP Text Size"]="Размер текста здоровья",
    ["Watermark Color"]="Цвет подписи",
    ["Watermark Position"]="Положение подписи",
    ["Watermark Text Size"]="Размер подписи",
    ["Reset HUD Layout"]="Сбросить HUD",
    ["Edit HUD Positions (Drag on Screen)"]="Изменить положение HUD",
    ["Enable World Visuals"]="Включить оформление мира",
    ["Lighting / Skybox"]="Освещение / Небо",
    ["Sky / Lighting Preset"]="Пресет освещения",
    ["Hide Skybox"]="Скрыть небо",
    ["Restore Original Lighting"]="Восстановить освещение",
    ["Brightness"]="Яркость",
    ["Camera"]="Камера",
    ["Reduce Camera Shake"]="Уменьшить тряску камеры",
    ["Camera Shoulder Offset"]="Смещение камеры",
    ["Panic Mode (disable visual modules)"]="Паника (отключить визуальные модули)",
    ["Background Image Opacity"]="Непрозрачность изображения",
    ["Instant UI Animations"]="Мгновенные анимации UI",
    ["Offset X"]="Смещение X",
    ["Offset Y"]="Смещение Y",
    ["Transparency"]="Прозрачность",
    ["Thickness"]="Толщина",
    ["Orientation"]="Ориентация",
    ["Presets"]="Пресеты",
    ["Vertical Offset"]="Вертикальное смещение",
    ["Refresh Network Diagnostics"]="Обновить диагностику сети",
    ["Clear Nil Instances"]="Очистить пустые объекты",
    ["Main"]="Главная",
    ["Player List"]="Игроки",
    ["Player"]="Игрок",
    ["Misc"]="Разное",
    ["Optimization"]="Оптимизация",
    ["Customization"]="Оформление",
    ["Configs"]="Конфиги",
    ["Settings"]="Настройки",
    ["Place / Server"]="Место / Сервер",
    ["Live Performance"]="Производительность",
    ["About nine eyes"]="О nine eyes",
    ["Session Dashboard"]="Сессия",
    ["Network Diagnostics"]="Диагностика сети",
    ["Safety / Modules"]="Модули",
    ["Appearance / Theme"]="Внешний вид / Тема",
    ["Menu Accent"]="Акцент меню",
    ["Interface Style"]="Стиль интерфейса",
    ["Interface Colors"]="Цвета интерфейса",
    ["Notifications"]="Уведомления",
    ["Window Dimensions"]="Размер окна",
    ["Interface Scale"]="Масштаб интерфейса",
    ["Section Dimensions"]="Размер разделов",
    ["Menu Settings"]="Настройки меню",
    ["Menu Theme"]="Тема меню",
    ["Accent Color"]="Акцентный цвет",
    ["Language"]="Язык",
    ["Style"]="Стиль",
    ["Font"]="Шрифт",
    ["Performance"]="Производительность",
    ["Columns"]="Колонки",
    ["Compact Layout"]="Компактный вид",
    ["Animations"]="Анимации",
    ["Lock Layout"]="Закрепить элементы",
    ["Corner Radius"]="Скругление",
    ["Border Thickness"]="Толщина контура",
    ["Spacing"]="Отступы",
    ["Text Size"]="Размер текста",
    ["Opacity"]="Непрозрачность",
    ["Background Pattern"]="Фоновый узор",
    ["Background"]="Фон",
    ["Panels"]="Панели",
    ["Inputs"]="Поля",
    ["Gradient"]="Градиент",
    ["Gradient Start"]="Начало градиента",
    ["Gradient End"]="Конец градиента",
    ["Gradient Angle"]="Угол градиента",
    ["Window Width"]="Ширина окна",
    ["Window Height"]="Высота окна",
    ["Menu Scale"]="Масштаб меню",
    ["Section Width"]="Ширина раздела",
    ["Section Height"]="Высота раздела",
    ["Reset Window Layout"]="Сбросить размер окна",
    ["Reset Section Dimensions"]="Сбросить размеры разделов",
    ["Restore Default Theme"]="Сбросить тему",
    ["Center Menu"]="Центрировать меню",
    ["Reset Interface Scale"]="Сбросить масштаб",
    ["Notification Sound"]="Звук уведомлений",
    ["Mute"]="Без звука",
    ["Side"]="Сторона",
    ["Position"]="Положение",
    ["Limit"]="Лимит",
    ["Duration"]="Длительность",
    ["Monochrome"]="Монохромная",
    ["Modern"]="Современный",
    ["Classic"]="Классический",
    ["Soft"]="Мягкий",
    ["Compact"]="Компактный",
    ["Minimal"]="Минимальный",
    ["None"]="Нет",
    ["Grid"]="Сетка",
    ["Diagonal"]="Диагональ",
    ["Quality"]="Качество",
    ["Balanced"]="Баланс",
    ["Potato"]="Экономный",
    ["Left"]="Слева",
    ["Right"]="Справа",
    ["Top"]="Сверху",
    ["Bottom"]="Снизу",
    ["Unload script"]="Выгрузить скрипт",
}

-- NineUI is loaded separately from the repository. Pin the rollback commit
-- so a cached main URL cannot serve an incompatible API.
local uiUrl="https://raw.githubusercontent.com/eye-9/nineUI/a9821dba3bdedc04814df6343c2c35d6f4d6c9b5/NineUI.lua"
local uiChunk,uiError=loadstring(game:HttpGet(uiUrl))
assert(uiChunk,uiError)
local NineUI=uiChunk()
assert(type(NineUI)=="table" and type(NineUI.CreateWindow)=="function","Invalid NineUI module")
local Window=NineUI.CreateWindow({ID="nineeyes",Title="NineEyes",TabIndicator=false,Width=1120,Height=760,Theme="Carbon",Language="en",Translations=uiTranslations,StartupSound=true,DeferOpen=true})
startupWindow=Window
local menuVisible=true
local uiRootFrame=Window.Gui:FindFirstChildOfClass("Frame")
Window.Window=uiRootFrame and uiRootFrame:FindFirstChildOfClass("Frame")
function Window:SetUIScale(value) self:SetScale(value) end
function Window:Toggle() menuVisible=not menuVisible; self:SetVisible(menuVisible) end
local UI={}
function UI:Notify(data) Window:Notify(data.Content,data.Duration,data.Type) end
function UI:SetTheme(name)
    local names={Dark="Carbon",Midnight="Midnight",Light="Arctic"}
    Window:SetTheme(names[name] or name)
end
function UI:SetAccent(color) Window:SetAccent(color) end
function UI:ReduceMotion(value) Settings.Latency_ReduceMotion=value==true; UI.MotionDirty=true end
function UI:PerformanceGuard(value) Window:SetPerformance(value and "Potato" or "Balanced") end
function UI:Unload() Window:Destroy() end
local function createPopupGui(name)
    local gui=Instance.new("ScreenGui")
    gui.Name=name; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true
    gui.ZIndexBehavior=Enum.ZIndexBehavior.Global
    gui.DisplayOrder=1000
    gui.Parent=Window.Gui.Parent
    return gui
end
local function closeReleases() end
local function notify(message,kind)
    Window:Notify(tostring(message),3,kind or "Info")
end
local function page(name,_icon) return Window:Tab(name) end
local sectionRegistry={}
local function section(pg,name,_side)
    local object=pg:Section(name,{Responsive=name=="Notifications" or name=="Interface Colors"})
    table.insert(sectionRegistry,{name=name,object=object})
    return object
end
local function safeSet(obj,value)
    if obj and obj.Set then pcall(obj.Set,value) end
end
local function addToggle(sec,label,default,callback,pointer,hotkey)
    local function getValue() if type(default)=="function" then return default() end return default end
    local obj=sec:Toggle(label,getValue()==true,function(v)
        local ok,err=pcall(callback,v)
        if not ok then notify(err,"Error") end
    end)
    local ctl={Set=function(v) obj:Set(v,true) end,Get=function() return obj:Get() end}
    table.insert(UIRefreshers,function() ctl.Set(getValue()==true) end)
    return ctl
end
local function addSlider(sec,label,minv,maxv,step,value,callback,suffix)
    local function getValue() if type(value)=="function" then return value() end return value end
    local obj=sec:Slider(label,minv,maxv,step,getValue(),function(v)
        local ok,err=pcall(callback,v)
        if not ok then notify(err,"Error") end
    end)
    local ctl={Set=function(v) obj:Set(v,true) end,Get=function() return obj:Get() end}
    table.insert(UIRefreshers,function() ctl.Set(getValue()) end)
    return ctl
end
local function closeColorPicker() end
local function addColor(sec,label,value,callback)
    local function getValue() if type(value)=="function" then return value() end return value end
    local obj=sec:ColorPicker(label,getValue(),function(v)
        local ok,err=pcall(callback,v)
        if not ok then notify(err,"Error") end
    end)
    local ctl={Set=function(v) obj:Set(v,true) end,Get=function() return obj:Get() end}
    table.insert(UIRefreshers,function() ctl.Set(getValue()) end)
    return ctl
end
local function addDropdown(sec,label,options,value,callback)
    local function getValue() if type(value)=="function" then return value() end return value end
    local choices={}
    for _,v in ipairs(options) do table.insert(choices,v) end
    local initial=getValue()
    if not table.find(choices,initial) then
        if initial==nil or initial=="" then initial=choices[1] or "(empty)" end
        if not table.find(choices,initial) then table.insert(choices,initial) end
    end
    local obj=sec:Dropdown(label,choices,initial,function(v)
        if v~="(empty)" then
            local ok,err=pcall(callback,v)
            if not ok then notify(err,"Error") end
        end
    end)
    local ctl={
        Set=function(v) if table.find(choices,v) then obj:Set(v,true) end end,
        Get=function() return obj:Get() end,
        Refresh=function(a,b)
            local items=b or a
            table.clear(choices)
            for _,v in ipairs(items) do table.insert(choices,v) end
            if #choices==0 then table.insert(choices,"(empty)") end
            if not table.find(choices,obj:Get()) then obj:Set(choices[1],true) end
        end
    }
    table.insert(UIRefreshers,function() ctl.Set(getValue()) end)
    return ctl
end
local function addButton(sec,label,callback,confirmation)
    return sec:Button(label,function()
        local ok,err=pcall(callback)
        if not ok then notify(err,"Error") end
    end)
end
local labelPrefixes={
    ["Game:"]="Игра:",["Place:"]="Место:",["Place ID:"]="ID места:",["Job ID:"]="ID сервера:",
    ["Players:"]="Игроки:",["User ID:"]="ID пользователя:",["Account age:"]="Возраст аккаунта:",
    ["Session:"]="Сессия:",["Uptime:"]="Время работы:",["FPS graph:"]="График FPS:",
    ["Ping:"]="Пинг:",["Avg FPS:"]="Средний FPS:"
}
local function localizeLabel(value)
    local text=tostring(value)
    if Settings.UILanguage~="ru" then return text end
    if uiTranslations[text] then return uiTranslations[text] end
    for source,target in pairs(labelPrefixes) do
        local escaped=source:gsub("([^%w])","%%%1")
        text=text:gsub(escaped,function() return target end)
    end
    return text
end
local function addLabel(sec,textValue)
    local value=tostring(textValue)
    local obj=sec:Label(value)
    local function refreshLabel() obj:Set(localizeLabel(value)) end
    refreshLabel()
    table.insert(UIRefreshers,refreshLabel)
    return {Object=obj.Row,SetText=function(_,nextValue) value=tostring(nextValue); refreshLabel() end}
end
local function addInput(sec,id,label,default)
    local value=default or ""
    local obj=sec:Input(label,value,function(v) value=v end)
    local wrapper={Object=obj}
    function wrapper:GetText() return value end
    function wrapper:Set(v) value=v; obj:Set(v,true) end
    function wrapper:Get() return value end
    setmetatable(wrapper,{__index=function(_,key) if key=="Value" then return value end end,
        __newindex=function(t,key,v) if key=="Value" then t:Set(v) else rawset(t,key,v) end end})
    return wrapper
end

local mainPage=page("Main")
local playerListPage=page("Player List","users")
local espPage=page("ESP")
local dcPage=page("Misc")
local fpsPage=page("Optimization")
local customPage=page("Customization")
local settingsWindow=NineUI.CreateWindow({
    ID="nineeyes-settings",Title="Settings",Width=1600,Height=1000,HideTabs=true,HideToolbarControls=true,FixedWindow=true,Translations=uiTranslations,
    Theme="Carbon",Language="en",Key=Enum.KeyCode.Unknown,DeferOpen=true
})
settingsStartupWindow=settingsWindow
settingsWindow.Gui.DisplayOrder=Window.Gui.DisplayOrder+10
settingsWindow:LockLayout(true)
local previewPane=settingsWindow:SetSidePane(350)
local settingsPage=settingsWindow:Tab("Settings")
local settingsRoot=settingsWindow.Gui:FindFirstChildOfClass("Frame")
local settingsShade=Instance.new("Frame")
settingsShade.Name="SettingsBackdrop"
settingsShade.Size=UDim2.fromScale(1,1)
settingsShade.BackgroundColor3=Color3.new(0,0,0)
settingsShade.BackgroundTransparency=0.4
settingsShade.Active=true
settingsShade.ZIndex=1
settingsShade.Parent=settingsRoot
local settingsPanel=settingsRoot:FindFirstChildOfClass("Frame")
if settingsPanel then settingsPanel.ZIndex=2 end
local startPreview,hideSettings
do
-- A lightweight preview mirrors the main window's current appearance.
local previewActive=false
local previewGeneration=0
local function previewObject(class,parent,size,pos,color): any
    local obj: any=Instance.new(class)
    obj.Size=size; obj.Position=pos; obj.BorderSizePixel=0
    obj.BackgroundColor3=color or Color3.fromRGB(29,31,33)
    obj.Parent=parent
    return obj
end
local function previewCorner(obj,r)
    local c=Instance.new("UICorner",obj); c.CornerRadius=UDim.new(0,r); return c
end
local function previewText(parent,text,size,pos,fontSize)
    local obj=previewObject("TextLabel",parent,size,pos)
    obj.BackgroundTransparency=1; obj.Text=text; obj.TextSize=fontSize or 13
    obj.Font=Enum.Font.GothamMedium; obj.TextXAlignment=Enum.TextXAlignment.Left
    obj.TextColor3=Color3.fromRGB(238,240,249)
    return obj
end
local previewScroll=Instance.new("ScrollingFrame")
previewScroll.Size=UDim2.fromScale(1,1); previewScroll.BackgroundTransparency=1
previewScroll.BorderSizePixel=0; previewScroll.CanvasSize=UDim2.fromOffset(0,780)
previewScroll.ScrollBarThickness=3; previewScroll.Parent=previewPane
previewText(previewScroll,"Live preview",UDim2.new(1,-24,0,30),UDim2.fromOffset(12,9),15)
local sample=previewObject("Frame",previewScroll,UDim2.new(1,-24,0,390),UDim2.fromOffset(12,45))
sample.ClipsDescendants=true
local sampleCorner=previewCorner(sample,10)
local sampleStroke=Instance.new("UIStroke",sample)
sampleStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local sampleImage=previewObject("ImageLabel",sample,UDim2.fromScale(1,1),UDim2.fromOffset(0,0))
sampleImage.BackgroundTransparency=1; sampleImage.ScaleType=Enum.ScaleType.Crop
local samplePattern={}
for i=0,10 do
    local v=previewObject("Frame",sample,UDim2.new(0,1,1,0),UDim2.new(i/10,0,0,0))
    local h=previewObject("Frame",sample,UDim2.new(1,0,0,1),UDim2.new(0,0,i/10,0))
    local d=previewObject("Frame",sample,UDim2.fromOffset(1,600),UDim2.new(i/10,0,.5,0))
    d.AnchorPoint=Vector2.new(.5,.5); d.Rotation=45
    table.insert(samplePattern,{v,h,d})
end
local sampleHeader=previewObject("Frame",sample,UDim2.new(1,0,0,65),UDim2.fromOffset(0,0))
previewCorner(sampleHeader,10)
local sampleTitle=previewText(sampleHeader,"nine eyes",UDim2.new(1,-20,0,28),UDim2.fromOffset(10,2),15)
local sampleTab=previewObject("TextLabel",sampleHeader,UDim2.fromOffset(76,25),UDim2.fromOffset(10,34))
sampleTab.Text="Main"; sampleTab.Font=Enum.Font.GothamMedium; sampleTab.TextSize=12
previewCorner(sampleTab,6)
local sampleCard=previewObject("Frame",sample,UDim2.new(1,-20,0,300),UDim2.fromOffset(10,77))
local sampleCardCorner=previewCorner(sampleCard,10)
local sampleCardStroke=Instance.new("UIStroke",sampleCard)
sampleCardStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local sampleCardTitle=previewText(sampleCard,"Example section",UDim2.new(1,-20,0,28),UDim2.fromOffset(10,3),14)
local sampleButton=previewObject("TextButton",sampleCard,UDim2.new(1,-20,0,28),UDim2.fromOffset(10,38))
sampleButton.Text="Button"; sampleButton.Font=Enum.Font.GothamMedium; sampleButton.TextSize=12
previewCorner(sampleButton,6)
local sampleToggle=previewObject("TextButton",sampleCard,UDim2.new(1,-20,0,28),UDim2.fromOffset(10,73))
sampleToggle.Text="Toggle"; sampleToggle.Font=Enum.Font.GothamMedium; sampleToggle.TextSize=12
previewCorner(sampleToggle,6)
local sampleTrack=previewObject("Frame",sampleCard,UDim2.new(1,-20,0,5),UDim2.fromOffset(10,258))
previewCorner(sampleTrack,3)
local sampleDropdown=previewObject("TextButton",sampleCard,UDim2.new(1,-20,0,28),UDim2.fromOffset(10,108))
sampleDropdown.Text="Dropdown  ▾"; sampleDropdown.Font=Enum.Font.GothamMedium; sampleDropdown.TextSize=12
previewCorner(sampleDropdown,6)
local sampleInput=previewObject("TextBox",sampleCard,UDim2.new(1,-20,0,28),UDim2.fromOffset(10,143))
sampleInput.Text="Text input"; sampleInput.Font=Enum.Font.GothamMedium; sampleInput.TextSize=12
previewCorner(sampleInput,6)
local sampleColor=previewObject("TextButton",sampleCard,UDim2.new(1,-20,0,28),UDim2.fromOffset(10,178))
sampleColor.Text="Color picker"; sampleColor.Font=Enum.Font.GothamMedium; sampleColor.TextSize=12
previewCorner(sampleColor,6)
local sampleLabel=previewText(sampleCard,"Text label",UDim2.new(1,-20,0,25),UDim2.fromOffset(10,213),12)
local sampleFill=previewObject("Frame",sampleTrack,UDim2.fromScale(.58,1),UDim2.fromOffset(0,0))
previewCorner(sampleFill,3)
do
    local switch=previewObject("Frame",sampleToggle,UDim2.fromOffset(40,22),UDim2.new(1,-44,.5,-11))
    switch.Name="PreviewSwitch"
    previewCorner(switch,11)
    local knob=previewObject("Frame",switch,UDim2.fromOffset(16,16),UDim2.fromOffset(3,3))
    previewCorner(knob,8)
    local on=false
    sampleToggle.Text="Toggle"; sampleToggle.TextXAlignment=Enum.TextXAlignment.Left
    sampleToggle.BackgroundTransparency=1
    sampleToggle.Activated:Connect(function()
        on=not on
        sampleToggle:SetAttribute("PreviewOn",on)
        local colors=Window:GetAppearance().Colors
        switch.BackgroundColor3=on and colors[4] or colors[3]
        knob.Position=UDim2.fromOffset(on and 21 or 3,3)
    end)
    sampleButton.Activated:Connect(function()
        sampleButton.Text="Clicked"
        task.delay(.5,function() if sampleButton.Parent then sampleButton.Text="Button" end end)
    end)
    sampleInput.ClearTextOnFocus=false
    sampleInput.PlaceholderText="Text input"; sampleInput.Text=""
    local choices=previewObject("Frame",sampleCard,UDim2.new(1,-20,0,66),UDim2.fromOffset(10,136))
    choices.BackgroundColor3=Color3.fromRGB(41,43,45); choices.Visible=false; choices.ZIndex=30
    previewCorner(choices,6)
    for i,value in ipairs({"Option one","Option two"}) do
        local option=previewObject("TextButton",choices,UDim2.new(1,-8,0,28),UDim2.fromOffset(4,4+(i-1)*31))
        option.Text=value; option.TextColor3=Color3.new(1,1,1); option.BackgroundTransparency=1; option.ZIndex=31
        option.Activated:Connect(function() sampleDropdown.Text=value.."  ▾"; choices.Visible=false end)
    end
    sampleDropdown.Activated:Connect(function() choices.Visible=not choices.Visible end)
    local swatches=previewObject("Frame",sampleCard,UDim2.new(1,-20,0,35),UDim2.fromOffset(10,208))
    swatches.BackgroundColor3=Color3.fromRGB(41,43,45); swatches.Visible=false; swatches.ZIndex=30
    previewCorner(swatches,6)
    for i,color in ipairs({Color3.fromRGB(110,174,255),Color3.fromRGB(92,210,157),Color3.fromRGB(193,175,255),Color3.fromRGB(233,92,102)}) do
        local swatch=previewObject("TextButton",swatches,UDim2.new(.25,-8,0,25),UDim2.new((i-1)/4,4,0,5),color)
        swatch.Text=""; swatch.ZIndex=31; previewCorner(swatch,5)
        swatch.Activated:Connect(function()
            sampleColor.BackgroundColor3=color; sampleColor:SetAttribute("PreviewColorChosen",true); swatches.Visible=false
        end)
    end
    sampleColor.Activated:Connect(function() swatches.Visible=not swatches.Visible end)
    local knobSlide=previewObject("Frame",sampleTrack,UDim2.fromOffset(14,14),UDim2.fromScale(.58,.5))
    knobSlide.AnchorPoint=Vector2.new(.5,.5); previewCorner(knobSlide,7)
    local hit=previewObject("TextButton",sampleCard,UDim2.new(1,-20,0,25),UDim2.fromOffset(10,248))
    hit.Text=""; hit.BackgroundTransparency=1
    local dragging=false
    local function moveSlider(x)
        local value=math.clamp((x-sampleTrack.AbsolutePosition.X)/math.max(1,sampleTrack.AbsoluteSize.X),0,1)
        sampleFill.Size=UDim2.fromScale(value,1); knobSlide.Position=UDim2.fromScale(value,.5)
    end
    hit.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            dragging=true; moveSlider(input.Position.X)
        end
    end)
    track(UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then moveSlider(input.Position.X) end
    end))
    track(UIS.InputEnded:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
    end))
end
local function previewForeground(c)
    return c.R*.299+c.G*.587+c.B*.114>.56 and Color3.fromRGB(15,16,20) or Color3.fromRGB(238,240,249)
end
previewText(previewScroll,"Your screen",UDim2.new(1,-24,0,26),UDim2.fromOffset(12,445),14)
local screenFrame=previewObject("Frame",previewScroll,UDim2.new(1,-24,0,150),UDim2.fromOffset(12,476),Color3.fromRGB(16,18,20))
previewCorner(screenFrame,8)
local screenViewport=previewObject("Frame",screenFrame,UDim2.fromScale(1,1),UDim2.fromScale(.5,.5),Color3.fromRGB(28,30,33))
screenViewport.AnchorPoint=Vector2.new(.5,.5)
screenViewport.ClipsDescendants=true
previewCorner(screenViewport,5)
local screenMenu=previewObject("Frame",screenViewport,UDim2.fromScale(.6,.7),UDim2.fromScale(.2,.2))
screenMenu.AnchorPoint=Vector2.zero
previewCorner(screenMenu,5)
local screenMenuStroke=Instance.new("UIStroke",screenMenu)
local screenCaption=previewText(previewScroll,"",UDim2.new(1,-24,0,24),UDim2.fromOffset(12,630),12)
local function updatePreview()
    if settingsWindow.RefreshNoticePreview then settingsWindow.RefreshNoticePreview() end
    local a=Window:GetAppearance()
    local colors=a.Colors
    sampleImage.Image=a.Image or ""
    sampleImage.ImageTransparency=1-(a.ImageOpacity or .08)
    sampleImage.Visible=a.Image~=""
    for _,lines in ipairs(samplePattern) do
        for i,line in ipairs(lines) do
            line.Visible=(a.Pattern=="Grid" and i<3) or (a.Pattern=="Vertical" and i==1)
                or (a.Pattern=="Horizontal" and i==2) or (a.Pattern=="Diagonal" and i==3)
            line.BackgroundColor3=a.Border; line.BackgroundTransparency=.92
        end
    end
    sample.BackgroundColor3=colors[1]; sample.BackgroundTransparency=1-a.Opacity
    sampleHeader.BackgroundColor3=colors[2]:Lerp(colors[3],.3)
    sampleCard.BackgroundColor3=colors[2]; sampleButton.BackgroundColor3=colors[3]
    sampleToggle.BackgroundTransparency=1; sampleTrack.BackgroundColor3=colors[3]
    sampleTab.BackgroundColor3=colors[4]; sampleFill.BackgroundColor3=colors[4]
    sampleStroke.Color=a.Border; sampleStroke.Thickness=a.BorderWidth
    sampleCardStroke.Color=a.Border; sampleCardStroke.Thickness=a.BorderWidth; sampleCardStroke.Transparency=.68
    sampleCorner.CornerRadius=UDim.new(0,a.Radius); sampleCardCorner.CornerRadius=UDim.new(0,a.Radius)
    sampleTitle.TextColor3=previewForeground(colors[2]); sampleCardTitle.TextColor3=previewForeground(colors[2])
    sampleButton.TextColor3=previewForeground(colors[3]); sampleToggle.TextColor3=previewForeground(colors[2])
    sampleTab.TextColor3=previewForeground(colors[4])
    for _,obj in ipairs({sampleTitle,sampleTab,sampleCardTitle,sampleButton,sampleToggle}) do obj.Font=a.Font end
    sampleCardTitle.TextSize=math.clamp(a.TextSize+1,11,22)
    sampleButton.TextSize=math.clamp(a.TextSize,11,20)
    sampleToggle.TextSize=math.clamp(a.TextSize,11,20)
    if not sampleColor:GetAttribute("PreviewColorChosen") then sampleColor.BackgroundColor3=colors[3] end
    sampleColor.TextColor3=previewForeground(sampleColor.BackgroundColor3)
    sampleToggle.PreviewSwitch.BackgroundColor3=sampleToggle:GetAttribute("PreviewOn") and colors[4] or colors[3]
    for _,obj in ipairs({sampleDropdown,sampleInput}) do
        obj.BackgroundColor3=colors[3]; obj.TextColor3=previewForeground(colors[3])
        obj.Font=a.Font
    end
    sampleLabel.TextColor3=previewForeground(colors[2])
    local bounds
    if Window.GetWindowBounds then
        bounds=Window:GetWindowBounds()
    else
        local frame=Window.Window
        local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920,1080)
        bounds={Position=frame.AbsolutePosition,Size=frame.AbsoluteSize,Viewport=viewport}
    end
    local viewport=bounds.Viewport
    local vw,vh=math.max(1,viewport.X),math.max(1,viewport.Y)
    local frame=screenFrame.AbsoluteSize
    local ratio=math.max(1,frame.X)/math.max(1,frame.Y)
    local screenRatio=vw/vh
    screenViewport.Size=UDim2.fromScale(math.min(1,screenRatio/ratio),math.min(1,ratio/screenRatio))
    screenMenu.Position=UDim2.fromScale(math.clamp(bounds.Position.X/vw,0,1),math.clamp(bounds.Position.Y/vh,0,1))
    screenMenu.Size=UDim2.fromScale(math.min(1,bounds.Size.X/vw),math.min(1,bounds.Size.Y/vh))
    screenCaption.Text=string.format("%d × %d  /  %d × %d at %d, %d",vw,vh,bounds.Size.X,bounds.Size.Y,bounds.Position.X,bounds.Position.Y)
    screenMenu.BackgroundColor3=colors[2]
    screenMenuStroke.Color=a.Border
end
startPreview=function()
    if not settingsWindow.NoticePreview then
        local ok,frame,update=pcall(function() return Window:CreateNotificationPreview(previewScroll,Settings.UINotificationPreviewKind or "Info") end)
        if ok and frame then
            frame.Size=UDim2.new(1,-24,0,82)
            frame.Position=UDim2.fromOffset(12,690)
            settingsWindow.NoticePreview=frame
            settingsWindow.RefreshNoticePreview=update
            previewText(previewScroll,"Notification preview",UDim2.new(1,-24,0,26),UDim2.fromOffset(12,661),14)
        end
    end
    previewActive=true; previewGeneration=previewGeneration+1
    local generation=previewGeneration
    updatePreview()
    task.spawn(function()
        while previewActive and generation==previewGeneration and not Unloaded do
            pcall(updatePreview)
            task.wait(.15)
        end
    end)
end
hideSettings=function()
    previewActive=false; previewGeneration=previewGeneration+1
    settingsWindow:SetVisible(false)
    settingsWindow.Gui.Enabled=false
end
settingsWindow.RequestUnload=hideSettings

end
local function openSocial(url)
    if type(url)~="string" or url=="" then
        notify("Discord invite is not configured.","Warning"); return
    end
    if type(setclipboard)=="function" then
        local ok=pcall(setclipboard,url)
        if ok then notify("Link copied to clipboard.","Success"); return end
    end
    notify(url)
end
local gear=Instance.new("TextButton")
gear.Name="SettingsButton"
gear.Size=UDim2.fromOffset(34,28)
gear.AnchorPoint=Vector2.zero
gear.Position=UDim2.new(1,-122,0,8)
gear.BackgroundColor3=Color3.fromRGB(29,31,33)
gear.TextColor3=Color3.fromRGB(238,240,249)
gear.Text=""
gear.ZIndex=20
gear.Parent=Window.Window
Instance.new("UICorner",gear).CornerRadius=UDim.new(0,8)
local gearIcon=NineUI.CreateIcon(gear,"settings",Color3.fromRGB(238,240,249),18)
gearIcon.AnchorPoint=Vector2.new(.5,.5)
gearIcon.Position=UDim2.fromScale(.5,.5)
local gearOutline=Instance.new("UIStroke",gear)
gearOutline.Color=Color3.fromRGB(90,96,102)
gearOutline.Thickness=1
gearOutline.Transparency=0.55
gearOutline.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
gear.Activated:Connect(function()
    settingsWindow.Gui.Enabled=true
    settingsWindow:SetVisible(true)
    settingsPage:Select()
    startPreview()
end)
local releasesButton=Instance.new("TextButton")
releasesButton.Name="ReleaseNotesButton"
releasesButton.Size=UDim2.fromOffset(64,28)
releasesButton.Position=UDim2.new(1,-192,0,8)
releasesButton.BackgroundColor3=Color3.fromRGB(29,31,33)
releasesButton.TextColor3=Color3.fromRGB(238,240,249)
releasesButton.Text=""
releasesButton.Font=Enum.Font.GothamBold
releasesButton.TextSize=13
releasesButton.ZIndex=20
releasesButton.Parent=Window.Window
local aboutButtonText=Instance.new("TextLabel")
aboutButtonText.BackgroundTransparency=1; aboutButtonText.Size=UDim2.fromScale(1,1)
aboutButtonText.Text="About"; aboutButtonText.Font=Enum.Font.GothamBold; aboutButtonText.TextSize=15
aboutButtonText.Parent=releasesButton
Window:StyleNeonText(aboutButtonText,true)
Instance.new("UICorner",releasesButton).CornerRadius=UDim.new(0,8)
local releasesButtonOutline=Instance.new("UIStroke",releasesButton)
releasesButtonOutline.Color=Color3.fromRGB(90,96,102)
releasesButtonOutline.Thickness=1
releasesButtonOutline.Transparency=0.55
releasesButtonOutline.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
releasesButton.Activated:Connect(function()
    Window:ShowAbout({Creator="NineUI contributors",Repository="eye-9 / nineeyes",
        OnGitHub=function() openSocial("https://github.com/eye-9/nineeyes") end,
        OnDiscord=function() openSocial(DISCORD_URL) end})
end)
local advancedPage=mainPage
-- All pages use NineUI native single-column scrolling and collapsible sections.

-- Toast notifications remain enabled; the standalone history tab has been removed.

-- Main is an information dashboard; feature controls live on their own tabs.
local MarketplaceService=game:GetService("MarketplaceService")
local placeName="Unknown place"
pcall(function() placeName=MarketplaceService:GetProductInfoAsync(game.PlaceId).Name end)
local infoSec=section(mainPage,"Place / Server","Left")
addLabel(infoSec,"Game: The Strongest Battlegrounds")
addLabel(infoSec,"Place: "..tostring(placeName))
addLabel(infoSec,"Place ID: "..tostring(game.PlaceId))
addLabel(infoSec,"Job ID: "..tostring(game.JobId))
local serverRegion=Lat.GetServerInfo().Region
addLabel(infoSec,"Server region: "..tostring(serverRegion or "Unavailable"))
local serverPlayers=addLabel(infoSec,"Players: "..tostring(#Players:GetPlayers()))
local playerInfo=section(mainPage,"Player","Right")
local mainAvatar
playerInfo:Custom("Player identity",42,function(holder)
    mainAvatar=Instance.new("ImageLabel")
    mainAvatar.Name="NineEyesMainAvatar"; mainAvatar.BackgroundTransparency=1
    mainAvatar.Size=UDim2.fromOffset(32,32); mainAvatar.Position=UDim2.fromOffset(2,5)
    mainAvatar.Parent=holder
    Instance.new("UICorner",mainAvatar).CornerRadius=UDim.new(1,0)
    local name=Instance.new("TextLabel")
    name.BackgroundTransparency=1; name.Position=UDim2.fromOffset(42,0)
    name.Size=UDim2.new(1,-44,1,0); name.TextXAlignment=Enum.TextXAlignment.Left
    name.TextColor3=Color3.fromRGB(238,240,249); name.Font=Enum.Font.GothamMedium; name.TextSize=13
    name.Text="@"..tostring(player.Name).."  •  "..tostring(player.DisplayName)
    name.Parent=holder
end)
task.spawn(function()
    local ok,thumb=pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
    end)
    if ok and mainAvatar and mainAvatar.Parent then mainAvatar.Image=thumb end
end)
addLabel(playerInfo,"User ID: "..tostring(player.UserId).."  •  Account age: "..tostring(player.AccountAge).." days")
local liveInfo=section(mainPage,"Live Performance","Left")
addLabel(liveInfo,"Live client performance and session diagnostics")
local mainPerfLabel=addLabel(liveInfo,"FPS: -- | Ping: -- ms")
local mainSessionLabel=addLabel(liveInfo,"Session: --")
local mainGraphLabel=addLabel(liveInfo,"FPS graph: collecting samples...")
addButton(infoSec,"Reconnect",function() Lat.Reconnect() end,true)

-- ESP controls, wired directly to the existing Settings table.
do
local boxSec=section(espPage,"Box ESP","Left")
addToggle(boxSec,"Enable Box",function() return Settings.Box_Enabled end,function(v) Settings.Box_Enabled=v; if studio.updatePreview then studio.updatePreview() end end,"esp/box",true)
addColor(boxSec,"Box Color",function() return Settings.Box_Color end,function(v) Settings.Box_Color=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(boxSec,"Thickness",1,6,1,function() return Settings.Box_Thickness end,function(v) Settings.Box_Thickness=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(boxSec,"Box Size",0.5,3,0.1,function() return Settings.Box_Size_Mult end,function(v) Settings.Box_Size_Mult=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(boxSec,"Transparency",0,1,0.05,function() return Settings.Box_Transparency end,function(v) Settings.Box_Transparency=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(boxSec,"Box Style",{"Corners","Full"},function() return Settings.Box_Style end,function(v) Settings.Box_Style=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(boxSec,"Corner Length",0.05,0.5,0.01,function() return Settings.Box_CornerLength end,function(v) Settings.Box_CornerLength=v; if studio.updatePreview then studio.updatePreview() end end)
local nameSec=section(espPage,"Name / Distance","Right")
addToggle(nameSec,"Name ESP",function() return Settings.Name_Enabled end,function(v) Settings.Name_Enabled=v; if studio.updatePreview then studio.updatePreview() end end,"esp/name",true)
addDropdown(nameSec,"Name Source",{"DisplayName","Username","Both"},function() return Settings.Name_Source end,function(v) Settings.Name_Source=v end)
addColor(nameSec,"Name Color",function() return Settings.Name_Color end,function(v) Settings.Name_Color=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(nameSec,"Name Size",8,24,1,function() return Settings.Name_Size end,function(v) Settings.Name_Size=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(nameSec,"Name Outline",function() return Settings.Name_Outline end,function(v) Settings.Name_Outline=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(nameSec,"Name Format",{"Name","Name [HP]","Name [Dist]","Name [HP] [Dist]"},function() return Settings.Name_Format end,function(v) Settings.Name_Format=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(nameSec,"Distance ESP",function() return Settings.Distance_Enabled end,function(v) Settings.Distance_Enabled=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(nameSec,"Distance Color",function() return Settings.Distance_Color end,function(v) Settings.Distance_Color=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(nameSec,"Distance Size",8,24,1,function() return Settings.Distance_Size end,function(v) Settings.Distance_Size=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(nameSec,"Distance Unit",{"m","ft"},function() return Settings.Distance_Unit end,function(v) Settings.Distance_Unit=v; if studio.updatePreview then studio.updatePreview() end end)
local healthSec=section(espPage,"Health Bar","Left")
addToggle(healthSec,"Enable Health",function() return Settings.Health_Enabled end,function(v) Settings.Health_Enabled=v; if studio.updatePreview then studio.updatePreview() end end,"esp/health",true)
addDropdown(healthSec,"Orientation",{"Horizontal","Vertical"},function() return Settings.Health_Orientation end,function(v) Settings.Health_Orientation=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(healthSec,"Bar Width",1,8,0.5,function() return Settings.Health_Width end,function(v) Settings.Health_Width=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(healthSec,"Offset X",-100,100,1,function() return Settings.Health_OffsetX end,function(v) Settings.Health_OffsetX=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(healthSec,"Offset Y",-100,100,1,function() return Settings.Health_OffsetY end,function(v) Settings.Health_OffsetY=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(healthSec,"Health Text",function() return Settings.Health_ShowText end,function(v) Settings.Health_ShowText=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(healthSec,"Health Format",{"HP","HP/MAX","PERCENT"},function() return Settings.Health_Text_Format end,function(v) Settings.Health_Text_Format=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(healthSec,"Segmented HP",function() return Settings.Health_Segmented end,function(v) Settings.Health_Segmented=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(healthSec,"Health Background",function() return Settings.Health_Background end,function(v) Settings.Health_Background=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(healthSec,"Health Low Color",function() return Settings.Health_LowColor end,function(v) Settings.Health_LowColor=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(healthSec,"Health High Color",function() return Settings.Health_HighColor end,function(v) Settings.Health_HighColor=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(healthSec,"Health Border Color",function() return Settings.Health_BorderColor end,function(v) Settings.Health_BorderColor=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(healthSec,"Health Border Width",0,4,0.5,function() return Settings.Health_BorderWidth end,function(v) Settings.Health_BorderWidth=v; if studio.updatePreview then studio.updatePreview() end end)
local otherESPSec=section(espPage,"Other ESP","Right")
addToggle(otherESPSec,"Tracer",function() return Settings.Tracer_Enabled end,function(v) Settings.Tracer_Enabled=v; if studio.updatePreview then studio.updatePreview() end end,"esp/tracer",true)
addColor(otherESPSec,"Tracer Color",function() return Settings.Tracer_Color end,function(v) Settings.Tracer_Color=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(otherESPSec,"Tracer Thickness",1,6,1,function() return Settings.Tracer_Thickness end,function(v) Settings.Tracer_Thickness=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(otherESPSec,"Tracer Origin",{"Bottom","Middle"},function() return Settings.Tracer_Origin end,function(v) Settings.Tracer_Origin=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(otherESPSec,"Follow Mouse",function() return Settings.Tracer_FollowMouse end,function(v) Settings.Tracer_FollowMouse=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(otherESPSec,"Skeleton",function() return Settings.Skeleton_Enabled end,function(v) Settings.Skeleton_Enabled=v; if studio.updatePreview then studio.updatePreview() end end,"esp/skeleton",true)
addColor(otherESPSec,"Skeleton Color",function() return Settings.Skeleton_Color end,function(v) Settings.Skeleton_Color=v; if studio.updatePreview then studio.updatePreview() end end)
local chamsSec=section(espPage,"Chams","Right")
addToggle(chamsSec,"Enable Chams",function() return Settings.Highlight_Enabled end,function(v) Settings.Highlight_Enabled=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(chamsSec,"Texture Mode",{"Solid","Original"},function() return Settings.Chams_Mode end,function(v) Settings.Chams_Mode=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(chamsSec,"Material",{"SmoothPlastic","Plastic","Metal"},function() return Settings.Chams_Material end,function(v) Settings.Chams_Material=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(chamsSec,"Model Color",function() return Settings.Highlight_FillColor end,function(v) Settings.Highlight_FillColor=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(chamsSec,"Model Opacity",0,1,0.05,function() return Settings.Chams_Opacity end,function(v) Settings.Chams_Opacity=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(chamsSec,"Keep Clothing Textures",function() return Settings.Chams_KeepClothing end,function(v) Settings.Chams_KeepClothing=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(chamsSec,"Keep Head Textures",function() return Settings.Chams_KeepHead end,function(v) Settings.Chams_KeepHead=v; if studio.updatePreview then studio.updatePreview() end end)
addToggle(chamsSec,"Outline",function() return Settings.Chams_Outline end,function(v) Settings.Chams_Outline=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(chamsSec,"Outline Color",function() return Settings.Highlight_OutlineColor end,function(v) Settings.Highlight_OutlineColor=v; if studio.updatePreview then studio.updatePreview() end end)
addSlider(chamsSec,"Outline Opacity",0,1,0.05,function() return Settings.Highlight_OutlineOpacity end,function(v) Settings.Highlight_OutlineOpacity=v; if studio.updatePreview then studio.updatePreview() end end)
addDropdown(chamsSec,"Depth Mode",{"AlwaysOnTop","Occluded"},function() return Settings.Highlight_DepthMode end,function(v) Settings.Highlight_DepthMode=v end)
addToggle(otherESPSec,"Offscreen Arrow",function() return Settings.Arrow_Enabled end,function(v) Settings.Arrow_Enabled=v; if studio.updatePreview then studio.updatePreview() end end)
addColor(otherESPSec,"Arrow Color",function() return Settings.Arrow_Color end,function(v) Settings.Arrow_Color=v; if studio.updatePreview then studio.updatePreview() end end)

-- Preview only the local avatar; no other players are sampled.
local previewDistance=100
espPage:SetPreview(function(host)
    local scroll=Instance.new("ScrollingFrame")
    scroll.Size=UDim2.fromScale(1,1); scroll.BackgroundTransparency=1
    scroll.BorderSizePixel=0; scroll.ScrollBarThickness=3
    scroll.CanvasSize=UDim2.new(); scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y; scroll.Parent=host
    local body=Instance.new("Frame")
    body.Position=UDim2.fromOffset(4,0); body.Size=UDim2.new(1,-8,0,0)
    body.AutomaticSize=Enum.AutomaticSize.Y; body.BackgroundTransparency=1; body.Parent=scroll
    local layout=Instance.new("UIListLayout")
    layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,8); layout.Parent=body
    local avatar=Instance.new("Frame")
    avatar.LayoutOrder=1; avatar.Size=UDim2.new(1,0,0,210)
    avatar.BackgroundColor3=Color3.fromRGB(38,41,43)
    avatar.BorderSizePixel=0; avatar.Parent=body
    local preview=NineUI.CreateMannequinPreview(avatar)
    local general=espPage:PreviewSection("General ESP",body)
    general.Frame.LayoutOrder=2
    local function refreshPreview() if studio.updatePreview then studio.updatePreview() end end
    addToggle(general,"Adaptive ESP",function() return Settings.AdaptiveESP_Enabled end,function(v)
        Settings.AdaptiveESP_Enabled=v; refreshPreview()
    end)
    addSlider(general,"Distance limit",25,1000,25,function() return Settings.AdaptiveESP_Distance end,function(v)
        Settings.AdaptiveESP_Distance=v; refreshPreview()
    end)
    addColor(general,"Preview Background Top",function() return Settings.Preview_BackgroundTop end,function(v) Settings.Preview_BackgroundTop=v; refreshPreview() end)
    addColor(general,"Preview Background Bottom",function() return Settings.Preview_BackgroundBottom end,function(v) Settings.Preview_BackgroundBottom=v; refreshPreview() end)
    addSlider(general,"Preview Health",0,100,1,function() return Settings.Preview_Health end,function(v) Settings.Preview_Health=v; refreshPreview() end,"%")
    addSlider(general,"Preview distance",0,1000,25,function() return previewDistance end,function(v)
        previewDistance=v; refreshPreview()
    end)
    preview:SetCharacter(player.Character)
    track(player.CharacterAdded:Connect(function(character) preview:SetCharacter(character) end))
    if player.CharacterAppearanceLoaded then
        track(player.CharacterAppearanceLoaded:Connect(function(character) preview:SetCharacter(character) end))
    end
    studio.updatePreview=function()
        local inRange=not Settings.AdaptiveESP_Enabled or previewDistance<=Settings.AdaptiveESP_Distance
        local detailScale=Settings.AdaptiveESP_Enabled and math.clamp(Settings.AdaptiveESP_Distance/math.max(previewDistance,1),0.7,1) or 1
        preview:SetOptions({
            PreviewScale=1+previewDistance/200,
            PreviewBackgroundTop=Settings.Preview_BackgroundTop,PreviewBackgroundBottom=Settings.Preview_BackgroundBottom,
            HealthPercent=Settings.Preview_Health/100,HealthBackground=Settings.Health_Background,
            HealthBorderColor=Settings.Health_BorderColor,HealthBorderWidth=Settings.Health_BorderWidth,
            HealthLowColor=Settings.Health_LowColor,HealthHighColor=Settings.Health_HighColor,
            ChamsKeepClothing=Settings.Chams_KeepClothing,ChamsKeepHead=Settings.Chams_KeepHead,
            Outline=inRange and Settings.Box_Enabled,OutlineColor=Settings.Box_Color,
            BoxStyle=Settings.Box_Style,BoxSize=Settings.Box_Size_Mult,CornerLength=Settings.Box_CornerLength,
            Thickness=Settings.Box_Thickness*detailScale,Transparency=1-Settings.Box_Transparency,
            Name=inRange and Settings.Name_Enabled,NameText=(Settings.Name_Source=="Username" and player.Name or Settings.Name_Source=="Both" and (player.DisplayName.." (@"..player.Name..")") or player.DisplayName),
            NameColor=Settings.Name_Color,NameSize=math.max(8,math.round(Settings.Name_Size*detailScale)),
            NameX=Settings.Name_OffsetX,NameY=Settings.Name_OffsetY,
            NameOutline=Settings.Name_Outline,NameFormat=Settings.Name_Format,
            Distance=inRange and Settings.Distance_Enabled,DistanceColor=Settings.Distance_Color,
            DistanceSize=math.max(8,math.round(Settings.Distance_Size*detailScale)),DistanceText="24 "..Settings.Distance_Unit,
            Health=inRange and Settings.Health_Enabled,HealthWidth=math.max(1,Settings.Health_Width*detailScale),HealthSegmented=Settings.Health_Segmented,
            HealthLength=Settings.Health_Fixed_Height,HealthOrientation=Settings.Health_Orientation,
            HealthX=Settings.Health_OffsetX,HealthY=Settings.Health_OffsetY,
            HealthText=Settings.Health_ShowText,HealthFormat=Settings.Health_Text_Format,
            ChamsEnabled=inRange and Settings.Highlight_Enabled,ChamsMode=Settings.Chams_Mode,ChamsColor=Settings.Highlight_FillColor,
            ChamsMaterial=Settings.Chams_Material,ChamsOpacity=Settings.Chams_Opacity,
            Highlight=inRange and Settings.Highlight_Enabled and Settings.Chams_Outline,HighlightFill=Settings.Highlight_FillColor,
            HighlightOutline=Settings.Highlight_OutlineColor,HighlightOpacity=Settings.Highlight_Transparency,
            HighlightOutlineOpacity=Settings.Highlight_OutlineOpacity,
            Skeleton=inRange and Settings.Skeleton_Enabled,SkeletonColor=Settings.Skeleton_Color,
            SkeletonThickness=Settings.Skeleton_Thickness*detailScale,
            Tracer=inRange and Settings.Tracer_Enabled,TracerColor=Settings.Tracer_Color,
            TracerThickness=Settings.Tracer_Thickness*detailScale,TracerOrigin=Settings.Tracer_Origin
        })
    end
    studio.updatePreview()
end,240,{FullHeight=true})
table.insert(UIRefreshers,function() if studio.updatePreview then studio.updatePreview() end end)
-- Death Counter panel.

end
local dcSec=section(dcPage,"Detection","Left")
addToggle(dcSec,"Enable Detection",function() return Settings.DeathCounter_Enabled end,function(v) DC.Toggle(v) end)
addToggle(dcSec,"Strong Skills Only",function() return Settings.DeathCounter_StrongOnly end,function(v) DC.SetStrongOnly(v) end)
addColor(dcSec,"Indicator Color",function() return Settings.DeathCounter_Color end,function(v) Settings.DeathCounter_Color=v; dcUpdateSettings() end)
addSlider(dcSec,"Indicator Size",12,48,1,function() return Settings.DeathCounter_Size end,function(v) Settings.DeathCounter_Size=v; dcUpdateSettings() end)
addSlider(dcSec,"Vertical Offset",0,10,0.5,function() return Settings.DeathCounter_Offset end,function(v) Settings.DeathCounter_Offset=v; dcUpdateSettings() end)

-- R6 animations played through the character's existing Animator.
do
    local choices={"Animation1","Animation2","Animation3","Animation4","Animation5","Animation6"}
    local function selectedId()
        local choice=Settings.AnimationChoice
        local keys={"AnimationRobotId","AnimationRightId","AnimationLeftId","AnimationHandstandId","AnimationLaughId","AnimationPointId"}
        local legacy={Robot=1,["Hand Motion"]=Settings.AnimationHand=="Left" and 3 or 2,["Handstand Walk"]=4,Laugh=5,Point=6}
        local index=table.find(choices,choice) or legacy[choice] or 1
        return tonumber(tostring(Settings[keys[index]] or ""):match("^%s*(%d+)%s*$"))
    end
    local active,asset,ended
    local function stop()
        if ended then ended:Disconnect(); ended=nil end
        local old,oldAsset=active,asset
        active,asset=nil,nil
        if old then
            pcall(function() old:Stop(0.15) end)
            task.delay(0.2,function() pcall(function() old:Destroy() end) end)
        end
        if oldAsset then oldAsset:Destroy() end
    end
    local function play()
        stop()
        local character=player.Character
        local humanoid=character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.RigType~=Enum.HumanoidRigType.R6 then
            notify("R6 character required.","Warning"); return
        end
        local animator=humanoid:FindFirstChildOfClass("Animator")
        if not animator then notify("Server Animator is unavailable.","Warning"); return end
        local id=selectedId()
        if not id or id<=0 then
            notify("Publish the R6 animation and enter its asset ID in Animation IDs.","Warning"); return
        end
        local animation=Instance.new("Animation")
        animation.AnimationId="rbxassetid://"..tostring(id)
        local ok,result=pcall(function()
            local tr=animator:LoadAnimation(animation)
            tr.Priority=Settings.AnimationOverride and Enum.AnimationPriority.Action4 or Enum.AnimationPriority.Action
            tr.Looped=Settings.AnimationLoop~="Once"
            tr:Play(0.15,1,math.clamp(Settings.AnimationSpeed,0.1,3))
            return tr
        end)
        if not ok then animation:Destroy(); notify("Animation unavailable: "..tostring(result),"Warning"); return end
        active,asset=result,animation
        ended=active.Ended:Connect(stop)
    end
    local animSec=section(dcPage,"Animations","Left")
    local animWindow,blur,previewView,previewWorld,previewCamera,previewModel,previewTrack,previewAsset
    local studioOpen=false
    studio.resetPreviewPose=function(model)
        if not model or not model.Parent then return end
        for _,joint in ipairs(model:GetDescendants()) do
            if joint:IsA("Motor6D") or joint:IsA("Bone") then joint.Transform=CFrame.identity end
        end
    end
    local function stopPreview()
        if previewTrack then pcall(function() previewTrack:Stop(0); previewTrack:Destroy() end); previewTrack=nil end
        if previewAsset then previewAsset:Destroy(); previewAsset=nil end
        local model=previewModel
        studio.resetPreviewPose(model)
        if model then
            RunService.PreSimulation:Once(function()
                if not previewTrack and previewModel==model then studio.resetPreviewPose(model) end
            end)
        end
    end
    local function clearPreview()
        stopPreview()
        if previewModel then previewModel:Destroy(); previewModel=nil end
    end
    local function buildPreview()
        clearPreview()
        local character=player.Character
        if not character or not previewWorld then return end
        local arch=character.Archivable
        local ok,copy=pcall(function() character.Archivable=true; return character:Clone() end)
        pcall(function() character.Archivable=arch end)
        if not ok or not copy then return end
        for _,obj in ipairs(copy:GetDescendants()) do
            if obj:IsA("BaseScript") or obj:IsA("ModuleScript") or obj:IsA("Tool") or obj:IsA("Animator") then obj:Destroy()
            elseif obj:IsA("Motor6D") or obj:IsA("Bone") then
                obj.Transform=CFrame.identity
            elseif obj:IsA("BasePart") then
                obj.CanCollide=false; obj.CanTouch=false; obj.CanQuery=false
                obj.Anchored=obj.Name=="HumanoidRootPart"
            end
        end
        local humanoid=copy:FindFirstChildOfClass("Humanoid")
        if not humanoid then copy:Destroy(); return end
        humanoid.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
        humanoid.EvaluateStateMachine=false
        Instance.new("Animator",humanoid)
        copy.Parent=previewWorld; previewModel=copy
        copy:PivotTo(CFrame.new())
        local bounds,size=copy:GetBoundingBox()
        local viewport=previewView.AbsoluteSize
        local aspect=viewport.Y>0 and math.max(.1,viewport.X/viewport.Y) or .65
        local tangent=math.tan(math.rad(previewCamera.FieldOfView/2))
        local dist=(math.max(size.Y/(2*tangent),size.X/(2*tangent*aspect))+size.Z/2)*1.12
        local focus=bounds.Position+Vector3.new(0,size.Y*.025,0)
        previewCamera.CFrame=CFrame.lookAt(focus+Vector3.new(0,0,-dist),focus)
    end
    local function playPreview()
        stopPreview()
        local humanoid=previewModel and previewModel:FindFirstChildOfClass("Humanoid")
        local animator=humanoid and humanoid:FindFirstChildOfClass("Animator")
        local id=selectedId()
        if not animator or not id then notify("Animation preview unavailable.","Warning"); return end
        previewAsset=Instance.new("Animation")
        previewAsset.AnimationId="rbxassetid://"..tostring(id)
        local ok,result=pcall(function()
            local tr=animator:LoadAnimation(previewAsset)
            tr.Looped=Settings.AnimationLoop~="Once"
            tr:Play(.15,1,Settings.AnimationSpeed)
            return tr
        end)
        if ok then previewTrack=result else stopPreview(); notify("Animation preview unavailable: "..tostring(result),"Warning") end
    end
    local function closeStudio()
        if not studioOpen then return end
        studioOpen=false
        stopPreview()
        if blur then blur:Destroy(); blur=nil end
        if animWindow and not animWindow:IsDestroyed() then animWindow:SetVisible(false) end
        menuVisible=true
        Window:SetVisible(true)
    end
    local function openStudio()
        if studioOpen then return end
        if not animWindow or animWindow:IsDestroyed() then
            local ok,err=pcall(function()
                animWindow=NineUI.CreateWindow({ID="nineeyes-anim-studio",Title="Anim Studio",Width=1040,Height=690,
                    Theme="Carbon",Language=Settings.UILanguage,Translations=uiTranslations,Key=Enum.KeyCode.Unknown,
                    DeferOpen=true,FixedWindow=true,HideToolbarControls=true,HideFooter=true,HideTabs=true,
                    OnClose=function() closeStudio() end})
                studio.animWindow=animWindow
                animWindow:LockLayout(true)
                animWindow:SetAccent(Settings.UIAccentColor)
                local pane=animWindow:SetSidePane(300)
                local panel=Instance.new("Frame")
                panel.Position=UDim2.fromOffset(8,8); panel.Size=UDim2.new(1,-16,1,-170)
                panel.BackgroundColor3=Settings.Preview_BackgroundBottom; panel.BorderSizePixel=0
                panel.ClipsDescendants=true; panel.Parent=pane
                local gradient=Instance.new("UIGradient",panel)
                gradient.Rotation=90; gradient.Color=ColorSequence.new(Settings.Preview_BackgroundTop,Settings.Preview_BackgroundBottom)
                previewView=Instance.new("ViewportFrame")
                previewView.Size=UDim2.new(1,-8,1,-8); previewView.Position=UDim2.fromOffset(4,4)
                previewView.BackgroundTransparency=1; previewView.BorderSizePixel=0; previewView.Parent=panel
                previewView.Ambient=Color3.fromRGB(220,220,220)
                previewView.LightColor=Color3.new(1,1,1); previewView.LightDirection=Vector3.new(-1,-1,-1)
                previewWorld=Instance.new("WorldModel",previewView)
                previewCamera=Instance.new("Camera",previewView); previewCamera.FieldOfView=35; previewView.CurrentCamera=previewCamera
                local animationPage=animWindow:Tab("Animations")
                local actionsHost=Instance.new("Frame")
                actionsHost.AnchorPoint=Vector2.new(0,1); actionsHost.Position=UDim2.new(0,8,1,-8)
                actionsHost.Size=UDim2.new(1,-16,0,146); actionsHost.BackgroundTransparency=1
                actionsHost.Parent=pane
                local previewActions=animationPage:PreviewSection("Preview",actionsHost)
                previewActions:Button("Preview animation",playPreview)
                previewActions:Button("Stop preview",stopPreview)
                local controls=animationPage:Section("Playback",{Width="Full"})
                local controlPadding=controls.Frame:FindFirstChildOfClass("UIPadding")
                if controlPadding then controlPadding.PaddingLeft=UDim.new(0,16); controlPadding.PaddingRight=UDim.new(0,16) end
                addDropdown(controls,"Animation",choices,function()
                    return table.find(choices,Settings.AnimationChoice) and Settings.AnimationChoice or "Animation1"
                end,function(v) Settings.AnimationChoice=v end)
                addSlider(controls,"Playback Speed",0.1,3,0.1,function() return Settings.AnimationSpeed end,function(v)
                    Settings.AnimationSpeed=v
                    if active then pcall(function() active:AdjustSpeed(v) end) end
                    if previewTrack then pcall(function() previewTrack:AdjustSpeed(v) end) end
                end)
                addDropdown(controls,"Loop Mode",{"Loop","Once"},function() return Settings.AnimationLoop=="Once" and "Once" or "Loop" end,function(v)
                    Settings.AnimationLoop=v
                    if active then active.Looped=v=="Loop" end
                    if previewTrack then previewTrack.Looped=v=="Loop" end
                end)
                addToggle(controls,"Stop with F",function() return Settings.AnimationStopWithF~=false end,function(v) Settings.AnimationStopWithF=v end)
                addToggle(controls,"Play over other animations",function() return Settings.AnimationOverride end,function(v) Settings.AnimationOverride=v end)
                local key=controls:Keybind("Play key",Settings.AnimationKey or "None",function() end)
                key:OnChanged(function(v)
                    if v=="F" and Settings.AnimationStopWithF~=false then
                        Settings.AnimationKey="None"; task.defer(function() key:Set("None",true) end)
                    else Settings.AnimationKey=v end
                end)
                table.insert(UIRefreshers,function() if animWindow and not animWindow:IsDestroyed() then key:Set(Settings.AnimationKey or "None",true) end end)
                addButton(controls,"Play",play); addButton(controls,"Stop",stop)
                local ids=animationPage:Section("Animation IDs",{Width="Full"})
                for _,entry in ipairs({{"Animation1 ID","AnimationRobotId"},{"Animation2 ID","AnimationRightId"},
                    {"Animation3 ID","AnimationLeftId"},{"Animation4 ID","AnimationHandstandId"},
                    {"Animation5 ID","AnimationLaughId"},{"Animation6 ID","AnimationPointId"}}) do
                    local label,setting=entry[1],entry[2]
                    local input=ids:Input(label,Settings[setting] or "",function(v) Settings[setting]=tostring(v) end)
                    table.insert(UIRefreshers,function() if animWindow and not animWindow:IsDestroyed() then input:Set(Settings[setting] or "",true) end end)
                end
                local idsPadding=ids.Frame:FindFirstChildOfClass("UIPadding")
                if idsPadding then idsPadding.PaddingLeft=UDim.new(0,16); idsPadding.PaddingRight=UDim.new(0,16) end
                addLabel(ids,"Use published R6 animation IDs.")
                animWindow:OnUnload(function()
                    closeStudio(); clearPreview(); animWindow=nil; studio.animWindow=nil
                end)
                local started,reason=animWindow:Start()
                assert(started,reason or "Anim Studio failed to start")
                animWindow:SetVisible(false)
            end)
            if not ok then
                if animWindow then pcall(function() animWindow:Destroy() end); animWindow=nil end
                notify("Anim Studio: "..tostring(err),"Error"); return
            end
        end
        local previewOk,previewErr=pcall(buildPreview)
        if not previewOk then notify("Animation preview: "..tostring(previewErr),"Warning") end
        studioOpen=true
        blur=Instance.new("BlurEffect"); blur.Name="NineEyesAnimStudioBlur"; blur.Size=20; blur.Parent=Lighting
        pcall(function()
            animWindow:SetLanguage(Settings.UILanguage)
            animWindow:ApplyPalette(Window:GetAppearance().Colors)
            animWindow:SetStyle(Settings.UIStyle); animWindow:SetFont(Settings.UIFont)
            local gradient=previewView.Parent:FindFirstChildOfClass("UIGradient")
            if gradient then gradient.Color=ColorSequence.new(Settings.Preview_BackgroundTop,Settings.Preview_BackgroundBottom) end
        end)
        Window:SetVisible(false); animWindow:SetVisible(true)
        notify("Anim Studio opened.","Info")
    end
    local animButton=animSec:Button("Anim Studio",openStudio)
    if animButton.Caption then Window:StyleNeonText(animButton.Caption,true) end
    addLabel(animSec,"Anim Studio previews animations and manages IDs, playback and keybinds.")
    Window:OnUnload(function()
        if blur then blur:Destroy(); blur=nil end
        clearPreview()
        if animWindow and not animWindow:IsDestroyed() then animWindow:Destroy() end
    end)
    track(UIS.InputBegan:Connect(function(input,processed)
        if UIS:GetFocusedTextBox() then return end
        if studioOpen and input.KeyCode==Window:GetHotkey() then task.defer(closeStudio); return end
        if processed then return end
        if Settings.AnimationStopWithF~=false and input.KeyCode==Enum.KeyCode.F then stop(); return end
        if Settings.AnimationKey and Settings.AnimationKey~="None" and input.KeyCode.Name==Settings.AnimationKey then play() end
    end))
    track(player.CharacterRemoving:Connect(stop))
    Window:OnUnload(stop)
end

-- Existing graphics optimization toggles and presets.
do
local presetSec=section(fpsPage,"Presets","Left")
addButton(presetSec,"Full Performance",function() FPS.ApplyFullPreset() end)
addButton(presetSec,"Non-Graphics Performance",function() FPS.ApplyNonGraphicsPreset() end)
local function applyGraphicsPreset(name)
    local all={DistanceLOD=FPS.ToggleDistanceLOD,DistanceEffects=FPS.ToggleDistanceEffects,DistanceAnimations=FPS.ToggleDistanceAnimations,DistanceRocks=FPS.ToggleDistanceRocks,HideSun=FPS.ToggleHideSun,LocalLights=FPS.ToggleLocalLights,SurfaceEffects=FPS.ToggleSurfaceEffects,EnvironmentAnimations=FPS.ToggleEnvironmentAnimations,Particles=FPS.ToggleParticles,PostFx=FPS.TogglePostFx,NoShadows=FPS.ToggleShadows,LowRender=FPS.ToggleLowRender,LowMeshes=FPS.ToggleLowMeshes,LowWater=FPS.ToggleWater,Decals=FPS.ToggleDecals,TerrainDetail=FPS.ToggleTerrainDetail,NoFog=FPS.ToggleFog,RemoveSounds=FPS.ToggleSounds,PhysicsThrottle=FPS.TogglePhysicsThrottle,DisableTextLabels=FPS.ToggleTextLabels,UncappedFPS=FPS.ToggleFPSUncap,RemoveClothes=FPS.ToggleClothes,NoMaterialService=FPS.ToggleMaterialService,MeshCache=FPS.ToggleMeshCache}
    for key,fn in pairs(all) do pcall(fn,false) end
    local presets={
        Balanced={},
        ["Low Graphics"]={Particles=true,PostFx=true,NoShadows=true,LowRender=true,LowMeshes=true,LowWater=true,Decals=true,TerrainDetail=true,NoFog=true},
        ["Ultra Low"]={Particles=true,PostFx=true,NoShadows=true,LowRender=true,LowMeshes=true,LowWater=true,Decals=true,TerrainDetail=true,NoFog=true,RemoveClothes=true,DisableTextLabels=true,RemoveSounds=true,MeshCache=true},
        Custom={}
    }
    local chosen=presets[name] or {}
    for key,enabled in pairs(chosen) do if enabled and all[key] then pcall(all[key],true) end end
end
addDropdown(presetSec,"Graphics Preset",{"Balanced","Low Graphics","Ultra Low","Custom"},function() return Settings.FPSPreset or "Balanced" end,function(v) Settings.FPSPreset=v; applyGraphicsPreset(v) end)

end
local graphicsSec=section(fpsPage,"Graphics","Right")
addToggle(graphicsSec,"Hide Sun",function() return FPS.State.HideSun end,FPS.ToggleHideSun)
addToggle(graphicsSec,"Disable Local Lights",function() return FPS.State.LocalLights end,FPS.ToggleLocalLights)
addToggle(graphicsSec,"Disable Decorative Surface Effects",function() return FPS.State.SurfaceEffects end,FPS.ToggleSurfaceEffects)
addToggle(graphicsSec,"Disable Decorative Environment Animations",function() return FPS.State.EnvironmentAnimations end,FPS.ToggleEnvironmentAnimations)
addToggle(graphicsSec,"Particles",function() return FPS.State.Particles end,function(v) FPS.ToggleParticles(v) end)
addToggle(graphicsSec,"Hide Rain",function() return FPS.State.Rain end,function(v) FPS.ToggleRain(v) end)
addToggle(graphicsSec,"Hide Clouds",function() return FPS.State.Clouds end,function(v) FPS.ToggleClouds(v) end)
addToggle(graphicsSec,"Post Effects",function() return FPS.State.PostFx end,function(v) FPS.TogglePostFx(v) end)
addToggle(graphicsSec,"Shadows",function() return FPS.State.NoShadows end,function(v) FPS.ToggleShadows(v) end)
addToggle(graphicsSec,"Low Render Quality",function() return FPS.State.LowRender end,function(v) FPS.ToggleLowRender(v) end)
addToggle(graphicsSec,"Low Meshes",function() return FPS.State.LowMeshes end,function(v) FPS.ToggleLowMeshes(v) end)
addToggle(graphicsSec,"Distance LOD",function() return FPS.State.DistanceLOD end,FPS.ToggleDistanceLOD)
addSlider(graphicsSec,"LOD Distance",50,2000,25,function() return Settings.LODDistance end,function(v) Settings.LODDistance=v end," studs")
addToggle(graphicsSec,"Distance Effects",function() return FPS.State.DistanceEffects end,FPS.ToggleDistanceEffects)
addSlider(graphicsSec,"Effects Distance",50,2000,25,function() return Settings.DistanceEffectsRange end,function(v) Settings.DistanceEffectsRange=v end," studs")
addToggle(graphicsSec,"Pause Distant Player Animations",function() return FPS.State.DistanceAnimations end,FPS.ToggleDistanceAnimations)
addLabel(graphicsSec,"Pauses distant player poses locally. May hide animation cues; off by default.")
addToggle(graphicsSec,"Hide Distant Rock Visuals",function() return FPS.State.DistanceRocks end,FPS.ToggleDistanceRocks)
addLabel(graphicsSec,"Named rocks and debris only. Local visuals only; collisions remain.")
local distanceStatus=addLabel(graphicsSec,"Distance filter: inactive")
FPS.DistanceStatus=function(stats)
    distanceStatus:SetText(string.format("LOD: %d | Effects: %d | Rocks: %d | Unlocated: %d | Errors: %d",
        stats.meshes,stats.effects,stats.rocks,stats.unlocated,stats.errors))
end
addToggle(graphicsSec,"Remove Clothes",function() return FPS.State.RemoveClothes end,function(v) FPS.ToggleClothes(v) end)
addToggle(graphicsSec,"Low Water",function() return FPS.State.LowWater end,function(v) FPS.ToggleWater(v) end)
addToggle(graphicsSec,"Remove Decals",function() return FPS.State.Decals end,function(v) FPS.ToggleDecals(v) end)
addToggle(graphicsSec,"Terrain Detail",function() return FPS.State.TerrainDetail end,function(v) FPS.ToggleTerrainDetail(v) end)
addToggle(graphicsSec,"Disable Fog",function() return FPS.State.NoFog end,function(v) FPS.ToggleFog(v) end)
local extraFpsSec=section(fpsPage,"Other","Left")
addToggle(extraFpsSec,"Remove Sounds",function() return FPS.State.RemoveSounds end,function(v) FPS.ToggleSounds(v) end)
addToggle(extraFpsSec,"Physics Throttle",function() return FPS.State.PhysicsThrottle end,function(v) FPS.TogglePhysicsThrottle(v) end)
addToggle(extraFpsSec,"Disable Materials",function() return FPS.State.NoMaterialService end,function(v) FPS.ToggleMaterialService(v) end)
addToggle(extraFpsSec,"Disable Billboard UI",function() return FPS.State.DisableTextLabels end,function(v) FPS.ToggleTextLabels(v) end)
local fpsControlSec=section(fpsPage,"Frame Rate Control","Right")
local fpsLimitStatus
local fpsLimitSlider
local function refreshFPSLimitStatus()
    if fpsLimitStatus then
        fpsLimitStatus:SetText(Settings.FPSLimitEnabled and ("FPS limit: "..Settings.FPSLimit.." FPS") or "FPS limit: Unlimited")
    end
end
addToggle(fpsControlSec,"Enable FPS Limit",function() return Settings.FPSLimitEnabled end,function(v)
    FPS.SetLimit(v,Settings.FPSLimit)
    if fpsLimitSlider then safeSet(fpsLimitSlider,Settings.FPSLimitEnabled and Settings.FPSLimit or 360) end
    refreshFPSLimitStatus()
end)
fpsLimitSlider=addSlider(fpsControlSec,"FPS Limit",30,360,1,function()
    return Settings.FPSLimitEnabled and Settings.FPSLimit or 360
end,function(v)
    FPS.SetLimit(v<360,v)
    refreshFPSLimitStatus()
end," FPS")
fpsLimitStatus=addLabel(fpsControlSec,"FPS limit: Unlimited")
local fpsAdvisorLabel=addLabel(fpsControlSec,"FPS advisor: collecting samples")
table.insert(UIRefreshers,function() refreshFPSLimitStatus() end)
addLabel(fpsControlSec,"Move the slider to the far right for Unlimited. Any lower position applies that FPS cap.")
addToggle(extraFpsSec,"Mesh Cache",function() return FPS.State.MeshCache end,function(v) FPS.ToggleMeshCache(v) end)
addButton(extraFpsSec,"Clear Nil Instances",function() FPS.ClearNil() end,true)
-- Interface performance controls remain available in Optimization.
addToggle(extraFpsSec,"Instant UI Animations",function() return Settings.Latency_ReduceMotion end,function(v)
    Settings.Latency_ReduceMotion=v
    pcall(function() UI:ReduceMotion(v) end)
end)
addToggle(extraFpsSec,"Adaptive UI Performance Guard",function() return Settings.Latency_PerformanceGuard end,function(v)
    Settings.Latency_PerformanceGuard=v
    if v then pcall(function() UI:PerformanceGuard({MinFPS=40}) end)
    else pcall(function() UI:PerformanceGuard(false) end) end
end)

-- Unified camera stabilization:
-- Uses the working Experimental-anchor approach from v2.230, with adjustable
-- right-shoulder framing. Do NOT replace CameraSubject: TSB/Roblox ShiftLock
-- needs its original Humanoid camera subject to keep character facing in sync.
local setCameraStabilization
do
local cameraSec=section(dcPage,"Camera")
cameraSec:SetOrder(100000)
local cameraStabilizationEnabled=false
local cameraFilterBound=false
local CAMERA_FILTER_BIND="NineEyesUnifiedCameraStabilizer"
local CAMERA_FOCUS_HEIGHT=1.5

local function getCameraCharacterParts()
    local character=player.Character
    if not character then return nil,nil end
    return character:FindFirstChildOfClass("Humanoid"),character:FindFirstChild("HumanoidRootPart")
end

local function unifiedCameraStep()
    if not cameraStabilizationEnabled or Unloaded then return end
    local camera=workspace.CurrentCamera
    if not camera then return end

    local _humanoid,root=getCameraCharacterParts()
    if not root or not root:IsA("BasePart") then return end

    -- IMPORTANT: CameraSubject is deliberately untouched. Keep the standard
    -- Roblox/TSB camera controller and ShiftLock character-facing behavior.
    -- Read the camera's latest orientation each frame; never cache yaw/pitch.
    local liveCFrame=camera.CFrame
    local liveRotation=liveCFrame-liveCFrame.Position
    local lookVector=liveCFrame.LookVector

    local focusDistance=(liveCFrame.Position-camera.Focus.Position).Magnitude
    if focusDistance<1 or focusDistance>100 then
        focusDistance=(liveCFrame.Position-root.Position).Magnitude
    end
    focusDistance=math.clamp(focusDistance,3,80)

    local cameraRight=Vector3.new(liveCFrame.RightVector.X,0,liveCFrame.RightVector.Z)
    if cameraRight.Magnitude>0.001 then
        cameraRight=cameraRight.Unit
    else
        cameraRight=Vector3.xAxis
    end

    -- Offset the anchor toward the right shoulder, leaving the mouse-lock
    -- cursor centered while moving the character slightly left on screen.
    local shoulderOffset=math.clamp(tonumber(Settings.Camera_ShoulderOffset) or 1.5,0,3)
    local stableFocus=root.Position
        +Vector3.new(0,CAMERA_FOCUS_HEIGHT,0)
        +cameraRight*shoulderOffset
    local stablePosition=stableFocus-lookVector*focusDistance

    -- Preserve the exact live camera rotation so mouse look and ShiftLock can
    -- continue to determine the character's facing direction.
    camera.CFrame=CFrame.new(stablePosition)*liveRotation
    camera.Focus=CFrame.new(stableFocus)
end

setCameraStabilization=function(enabled)
    cameraStabilizationEnabled=enabled==true
    Settings.Camera_ReduceShake=cameraStabilizationEnabled
    Settings.Camera_ExperimentalAnchor=false

    if cameraStabilizationEnabled then
        if not cameraFilterBound then
            local ok=pcall(function()
                RunService:BindToRenderStep(CAMERA_FILTER_BIND,Enum.RenderPriority.Last.Value+1,unifiedCameraStep)
            end)
            cameraFilterBound=ok
        end
    else
        if cameraFilterBound then
            pcall(function() RunService:UnbindFromRenderStep(CAMERA_FILTER_BIND) end)
            cameraFilterBound=false
        end
    end
end

addToggle(cameraSec,"Reduce Camera Shake",function()
    return Settings.Camera_ReduceShake==true
end,function(value)
    setCameraStabilization(value)
    notify(value and "Camera anchor stabilization enabled." or "Camera stabilization disabled.")
end)
addSlider(cameraSec,"Camera Shoulder Offset",0,3,0.1,function()
    return Settings.Camera_ShoulderOffset or 1.5
end,function(value)
    Settings.Camera_ShoulderOffset=value
end," studs")
local fovOriginal=setmetatable({},{__mode="k"})
local function applyFov()
    local camera=workspace.CurrentCamera
    for old,value in pairs(fovOriginal) do
        if old~=camera then pcall(function() old.FieldOfView=value end); fovOriginal[old]=nil end
    end
    if not camera then return end
    if Settings.Camera_FOVEnabled then
        if not fovOriginal[camera] then fovOriginal[camera]=camera.FieldOfView end
        camera.FieldOfView=math.clamp(Settings.Camera_FOV,40,110)
    elseif fovOriginal[camera] then
        camera.FieldOfView=fovOriginal[camera]; fovOriginal[camera]=nil
    end
end
addToggle(cameraSec,"Custom FOV",function() return Settings.Camera_FOVEnabled end,function(v) Settings.Camera_FOVEnabled=v; applyFov() end)
addSlider(cameraSec,"Camera FOV",40,110,1,function() return Settings.Camera_FOV end,function(v) Settings.Camera_FOV=v; applyFov() end,"°")
addButton(cameraSec,"Reset FOV",function() Settings.Camera_FOVEnabled=false; Settings.Camera_FOV=70; applyFov()
    for _,refresh in ipairs(UIRefreshers) do pcall(refresh) end
end)
track(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(applyFov))
table.insert(UIRefreshers,applyFov)
Window:OnUnload(function()
    for camera,value in pairs(fovOriginal) do pcall(function() camera.FieldOfView=value end) end
    table.clear(fovOriginal)
end)
addLabel(cameraSec,"Uses the v2.230 experimental camera-anchor method, but keeps the original CameraSubject untouched to preserve standard ShiftLock character rotation. Shoulder Offset moves the framing right while the mouse cursor remains centered.")

end
local hudSec=section(customPage,"HUD / Overlay Manager")
local studioButton=hudSec:Button("Overlay Studio",function()
    if not studio.overlay then notify("Overlay editor unavailable.","Warning"); return end
    studio.previousStyle=Settings.Studio_Style
    studio.editing=true
    Window:SetVisible(false)
    local ok,err=pcall(function() studio.overlay:SetEditing(true) end)
    if not ok then
        studio.editing=false; Window:SetVisible(true); notify(err,"Error"); return
    end
    notify("Press "..Window:GetHotkey().Name.." to close Overlay Studio.")
end)
if studioButton.Caption then Window:StyleNeonText(studioButton.Caption,true) end
addToggle(hudSec,"Dynamic colors",function() return Settings.Studio_Dynamic end,function(v) Settings.Studio_Dynamic=v; updateOverlay() end)
addToggle(hudSec,"Responsive scaling",function() return Settings.Studio_Responsive end,function(v) Settings.Studio_Responsive=v; updateOverlay() end)
addToggle(hudSec,"Show safe zones in Studio",function() return Settings.Studio_SafeZones end,function(v) Settings.Studio_SafeZones=v; updateOverlay() end)
addSlider(hudSec,"FPS warning",10,120,1,function() return Settings.Studio_FPSWarning end,function(v) Settings.Studio_FPSWarning=v end," fps")
addSlider(hudSec,"FPS critical",5,100,1,function() return Settings.Studio_FPSCritical end,function(v) Settings.Studio_FPSCritical=v end," fps")
addSlider(hudSec,"Ping warning",20,400,5,function() return Settings.Studio_PingWarning end,function(v) Settings.Studio_PingWarning=v end," ms")
addSlider(hudSec,"Ping critical",40,800,5,function() return Settings.Studio_PingCritical end,function(v) Settings.Studio_PingCritical=v end," ms")
addColor(hudSec,"Warning color",function() return Settings.Studio_WarningColor end,function(v) Settings.Studio_WarningColor=v end)
addColor(hudSec,"Critical color",function() return Settings.Studio_CriticalColor end,function(v) Settings.Studio_CriticalColor=v end)
addToggle(hudSec,"Enable HUD",function() return Settings.Overlay_Enabled end,function(v) Settings.Overlay_Enabled=v; updateOverlay() end)
addToggle(hudSec,"Show FPS",function() return Settings.Overlay_ShowFPS end,function(v) Settings.Overlay_ShowFPS=v; updateOverlay() end)
addToggle(hudSec,"Show Ping",function() return Settings.Overlay_ShowMS end,function(v) Settings.Overlay_ShowMS=v; updateOverlay() end)
addToggle(hudSec,"Show HP Bar",function() return Settings.Overlay_ShowHPBar end,function(v) Settings.Overlay_ShowHPBar=v; updateOverlay() end)
addToggle(hudSec,"Show HP Text",function() return Settings.Overlay_ShowHPText end,function(v) Settings.Overlay_ShowHPText=v; updateOverlay() end)
addToggle(hudSec,"Show Watermark",function() return Settings.Overlay_ShowWatermark end,function(v) Settings.Overlay_ShowWatermark=v; updateOverlay() end)
addColor(hudSec,"FPS Text Color",function() return Settings.Overlay_FPSColor end,function(v) Settings.Overlay_FPSColor=v; updateOverlay() end)
addColor(hudSec,"Ping Text Color",function() return Settings.Overlay_MSColor end,function(v) Settings.Overlay_MSColor=v; updateOverlay() end)
addColor(hudSec,"HP Bar Color",function() return Settings.Overlay_HPColor end,function(v) Settings.Overlay_HPColor=v; updateOverlay() end)
addColor(hudSec,"HP Low Color",function() return Settings.Overlay_HPLowColor end,function(v) Settings.Overlay_HPLowColor=v; updateOverlay() end)
addColor(hudSec,"HP Background",function() return Settings.Overlay_HPBackground end,function(v) Settings.Overlay_HPBackground=v; updateOverlay() end)
addColor(hudSec,"HP Border Color",function() return Settings.Overlay_HPBorderColor end,function(v) Settings.Overlay_HPBorderColor=v; updateOverlay() end)
addSlider(hudSec,"HP Border Width",0,4,0.5,function() return Settings.Overlay_HPBorderWidth end,function(v) Settings.Overlay_HPBorderWidth=v; updateOverlay() end," px")
addColor(hudSec,"Watermark Color",function() return Settings.Overlay_WatermarkColor end,function(v) Settings.Overlay_WatermarkColor=v; updateOverlay() end)
addSlider(hudSec,"FPS Text Size",8,28,1,function() return Settings.Overlay_FPSSize end,function(v) Settings.Overlay_FPSSize=v; updateOverlay() end," px")
addSlider(hudSec,"Ping Text Size",8,28,1,function() return Settings.Overlay_PingSize end,function(v) Settings.Overlay_PingSize=v; updateOverlay() end," px")
addSlider(hudSec,"HP Text Size",8,28,1,function() return Settings.Overlay_HPSize end,function(v) Settings.Overlay_HPSize=v; updateOverlay() end," px")
addSlider(hudSec,"Watermark Text Size",8,28,1,function() return Settings.Overlay_WatermarkSize end,function(v) Settings.Overlay_WatermarkSize=v; updateOverlay() end," px")
addSlider(hudSec,"HP Bar Width",80,320,4,function() return Settings.Overlay_HPBarWidth end,function(v) Settings.Overlay_HPBarWidth=v; updateOverlay() end," px")
addSlider(hudSec,"HP Bar Height",4,18,1,function() return Settings.Overlay_HPBarHeight end,function(v) Settings.Overlay_HPBarHeight=v; updateOverlay() end," px")
addDropdown(hudSec,"Stats position",{"Bottom Left","Top Left","Top Right","Bottom Right"},function()
    return Settings.Overlay_FPS_Position
end,function(v)
    local anchors={["Bottom Left"]={.02,.90},["Top Left"]={.02,.04},["Top Right"]={.78,.04},["Bottom Right"]={.78,.90}}
    Settings.Studio_X,Settings.Studio_Y=table.unpack(anchors[v])
    Settings.Overlay_FPS_Position=v; updateOverlay()
end)
addDropdown(hudSec,"HP Text Format",{"HP: percent","HP: current / max","percent only"},function() return Settings.Overlay_HPFormat end,function(v) Settings.Overlay_HPFormat=v; updateOverlay() end)
addButton(hudSec,"Reset HUD Layout",function()
    Settings.Studio_X,Settings.Studio_Y,Settings.Studio_Scale=.02,.90,1
    Settings.Overlay_FPS_X,Settings.Overlay_FPS_Y=0.02,0.86
    Settings.Overlay_Ping_X,Settings.Overlay_Ping_Y=0.02,0.90
    Settings.Overlay_HP_X,Settings.Overlay_HP_Y=0.453,0.875
    Settings.Overlay_Watermark_X,Settings.Overlay_Watermark_Y=0.02,0.94
    Settings.Overlay_FPS_Position="Bottom Left"
    Settings.Overlay_Ping_Position="Bottom Left"
    Settings.Overlay_HP_Position="Bottom Center"
    Settings.Overlay_Watermark_Position="Bottom Left"
    updateOverlay()
    notify("HUD layout reset to bottom-left / lower-center.")
end)
addLabel(hudSec,"Studio moves the stats as one group. HP text and bar remain separate. Save layouts using Configs.")

-- Local-only avatar visibility. No joints, collisions or physical properties are changed.
do
    local saved=setmetatable({},{__mode="k"})
    local descendantConnection
    local currentCharacter
    local function restore()
        for obj,original in pairs(saved) do
            pcall(function()
                if obj:IsA("BasePart") then obj.LocalTransparencyModifier=original
                elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency=original end
            end)
        end
        table.clear(saved)
    end
    local function hide(obj)
        if saved[obj]~=nil then return end
        if obj:IsA("BasePart") then
            saved[obj]=obj.LocalTransparencyModifier
            obj.LocalTransparencyModifier=1
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            saved[obj]=obj.Transparency; obj.Transparency=1
        end
    end
    local function hidePart(part)
        if not part then return end
        hide(part)
        for _,d in ipairs(part:GetDescendants()) do
            if d:IsA("Decal") or d:IsA("Texture") then hide(d) end
        end
    end
    local limbs={
        LeftArm={"Left Arm","LeftUpperArm","LeftLowerArm","LeftHand"},
        RightArm={"Right Arm","RightUpperArm","RightLowerArm","RightHand"},
        LeftLeg={"Left Leg","LeftUpperLeg","LeftLowerLeg","LeftFoot"},
        RightLeg={"Right Leg","RightUpperLeg","RightLowerLeg","RightFoot"},
    }
    local headKinds={Hat=true,Hair=true,Face=true,Eyebrow=true,Eyelash=true}
    local headNames={"hair","hat","head","face","beard","mustache","eyebrow","eyelash","mask","glasses","helmet","crown","baseballcap"}
    local function headAccessory(obj,head)
        if not head then return false end
        local name=string.lower(obj.Name)
        for _,word in ipairs(headNames) do if name:find(word,1,true) then return true end end
        if obj:IsA("Accessory") then
            local ok,kind=pcall(function() return obj.AccessoryType.Name end)
            if ok and headKinds[kind] then return true end
        end
        for _,d in ipairs(obj:GetDescendants()) do
            if d:IsA("Attachment") and head:FindFirstChild(d.Name) then return true end
            if d:IsA("JointInstance") or d:IsA("WeldConstraint") then
                if d.Part0==head or d.Part1==head then return true end
            end
        end
        return false
    end
    local bodyNames={Head=true,HumanoidRootPart=true,Torso=true,UpperTorso=true,LowerTorso=true,
        ["Left Arm"]=true,["Right Arm"]=true,["Left Leg"]=true,["Right Leg"]=true}
    for _,names in pairs(limbs) do for _,name in ipairs(names) do bodyNames[name]=true end end
    local function hideTree(obj)
        if obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture") then hide(obj) end
        for _,d in ipairs(obj:GetDescendants()) do
            if d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture") then hide(d) end
        end
    end
    studio.applyAvatar=function()
        restore()
        local char=player.Character
        if not char then return end
        local head=char:FindFirstChild("Head")
        if Settings.Avatar_HideHead then
            hidePart(head)
            for _,obj in ipairs(char:GetChildren()) do
                if obj~=head and not bodyNames[obj.Name] then
                    local candidate=obj:IsA("Accessory") or obj:IsA("Accoutrement") or obj:IsA("Model") or obj:IsA("BasePart")
                    if candidate and headAccessory(obj,head) then hideTree(obj) end
                end
            end
            -- Custom head meshes may be welded directly to the character.
            if head then
                for _,joint in ipairs(char:GetDescendants()) do
                    if (joint:IsA("JointInstance") and not joint:IsA("Motor6D")) or joint:IsA("WeldConstraint") then
                        local other=joint.Part0==head and joint.Part1 or joint.Part1==head and joint.Part0
                        if other and other:IsA("BasePart") and not bodyNames[other.Name] then
                            local accessory=other:FindFirstAncestorOfClass("Accessory")
                            hideTree(accessory or other)
                        end
                    end
                end
            end
        end
        for _,key in ipairs({Settings.Avatar_HideArm.."Arm",Settings.Avatar_HideLeg.."Leg"}) do
            for _,name in ipairs(limbs[key] or {}) do hidePart(char:FindFirstChild(name)) end
        end
    end
    local function attach(char)
        if descendantConnection then descendantConnection:Disconnect(); descendantConnection=nil end
        restore(); currentCharacter=char
        if not char then return end
        local queued=false
        descendantConnection=char.DescendantAdded:Connect(function(obj)
            if obj:IsA("BasePart") or obj:IsA("Accoutrement") or obj:IsA("Attachment")
                or obj:IsA("JointInstance") or obj:IsA("WeldConstraint") then
                if queued then return end
                queued=true
                task.delay(.15,function()
                    queued=false
                    if not Unloaded and currentCharacter==char then pcall(studio.applyAvatar) end
                end)
            end
        end)
        pcall(studio.applyAvatar)
    end
    local renderBind="NineEyesAvatarVisibility"
    local bound=false
    studio.avatarCleanup=function()
        if bound then pcall(function() RunService:UnbindFromRenderStep(renderBind) end) end
        currentCharacter=nil
        if descendantConnection then descendantConnection:Disconnect(); descendantConnection=nil end
        restore()
    end
    track(player.CharacterAdded:Connect(attach))
    track(player.CharacterRemoving:Connect(function() attach(nil) end))
    if player.CharacterAppearanceLoaded then
        track(player.CharacterAppearanceLoaded:Connect(function(char)
            if char==currentCharacter then pcall(studio.applyAvatar) end
        end))
    end
    bound=pcall(function()
        RunService:BindToRenderStep(renderBind,Enum.RenderPriority.Last.Value+1,function()
            for obj in pairs(saved) do
                if obj.Parent and obj:IsA("BasePart") and obj.LocalTransparencyModifier~=1 then
                    obj.LocalTransparencyModifier=1
                end
            end
        end)
    end)
    table.insert(UIRefreshers,function() if studio.applyAvatar then studio.applyAvatar() end end)
    local avatarSec=section(customPage,"Avatar visibility")
    avatarSec:SetOrder(100000)
    addToggle(avatarSec,"Hide head and head accessories",function() return Settings.Avatar_HideHead end,function(v)
        Settings.Avatar_HideHead=v; studio.applyAvatar()
    end)
    addDropdown(avatarSec,"Hide arm",{"None","Left","Right"},function() return Settings.Avatar_HideArm end,function(v)
        Settings.Avatar_HideArm=v; studio.applyAvatar()
    end)
    addDropdown(avatarSec,"Hide leg",{"None","Left","Right"},function() return Settings.Avatar_HideLeg end,function(v)
        Settings.Avatar_HideLeg=v; studio.applyAvatar()
    end)
    task.defer(function() if not Unloaded then attach(player.Character) end end)
end

-- World visuals: save originals once and restore them when disabled.
local hideSkybox,restoreWorld
do
local worldSec=section(customPage,"Lighting / Skybox","Left")
local worldState={Enabled=Settings.WorldVisualsEnabled==true,Original=nil,HiddenSky=false,SavedSkies={}}
local function captureWorld()
    if worldState.Original then return end
    worldState.Original={ClockTime=Lighting.ClockTime,Brightness=Lighting.Brightness,Ambient=Lighting.Ambient,
        OutdoorAmbient=Lighting.OutdoorAmbient,FogStart=Lighting.FogStart,FogEnd=Lighting.FogEnd,
        FogColor=Lighting.FogColor,GlobalShadows=Lighting.GlobalShadows}
end
hideSkybox=function(enabled)
    Settings.WorldHideSkybox=enabled==true
    if enabled then
        if not worldState.HiddenSky then
            worldState.SavedSkies={}
            for _,obj in ipairs(Lighting:GetChildren()) do
                if obj:IsA("Sky") then table.insert(worldState.SavedSkies,obj:Clone()); obj:Destroy() end
            end
            worldState.HiddenSky=true
        end
    elseif worldState.HiddenSky then
        for _,sky in ipairs(worldState.SavedSkies) do pcall(function() sky:Clone().Parent=Lighting end) end
        worldState.SavedSkies={}; worldState.HiddenSky=false
    end
end
restoreWorld=function()
    Settings.WorldVisualsEnabled=false
    if not worldState.Original then
        worldState.Enabled=false
        return
    end
    for k,v in pairs(worldState.Original) do pcall(function() Lighting[k]=v end) end
    worldState.Original=nil
    worldState.Enabled=false
end
addToggle(worldSec,"Enable World Visuals",function() return worldState.Enabled end,function(v)
    Settings.WorldVisualsEnabled=v
    captureWorld(); worldState.Enabled=v
    if v then
        Lighting.Brightness=2; Lighting.ClockTime=14; Lighting.FogStart=0; Lighting.FogEnd=100000
        Lighting.Ambient=Color3.fromRGB(150,160,190); Lighting.OutdoorAmbient=Color3.fromRGB(170,180,210)
        Lighting.GlobalShadows=false
    else restoreWorld() end
end,"world/enabled")
addDropdown(worldSec,"Sky / Lighting Preset",{"Clean Day","Warm Sunset","Night"},function() return Settings.WorldPreset or "Clean Day" end,function(v)
    Settings.WorldPreset=v
    Settings.WorldVisualsEnabled=true
    if not worldState.Enabled then captureWorld(); worldState.Enabled=true end
    if v=="Clean Day" then Lighting.ClockTime=14; Lighting.Brightness=2; Lighting.FogEnd=100000
    elseif v=="Warm Sunset" then Lighting.ClockTime=17.8; Lighting.Brightness=2; Lighting.Ambient=Color3.fromRGB(190,125,90); Lighting.OutdoorAmbient=Color3.fromRGB(200,145,105)
    else Lighting.ClockTime=0; Lighting.Brightness=1; Lighting.Ambient=Color3.fromRGB(55,65,100); Lighting.OutdoorAmbient=Color3.fromRGB(35,45,75) end
end)
addSlider(worldSec,"Brightness",0,5,0.1,function() return Settings.WorldBrightness or Lighting.Brightness end,function(v)
    Settings.WorldBrightness=v
    captureWorld()
    Lighting.Brightness=v
end)
addToggle(worldSec,"Hide Skybox",function() return worldState.HiddenSky end,function(v) hideSkybox(v) end,"world/hide_skybox")
addButton(worldSec,"Restore Original Lighting",function() hideSkybox(false); restoreWorld() end)
local skyIdBox=addInput(worldSec,"nineeyes_skybox_asset_id","Skybox asset ID",Settings.CustomSkyboxAssetId or "")
addButton(worldSec,"Apply Skybox ID (six faces)",function()
    local id=tostring(skyIdBox.Value or ""):match("%d+"); if not id then notify("Enter a numeric skybox asset ID."); return end
    Settings.CustomSkyboxAssetId=id
    captureWorld(); local sky=Lighting:FindFirstChild("NineEyesCustomSky") or Instance.new("Sky"); sky.Name="NineEyesCustomSky"
    local uri="rbxassetid://"..id; sky.SkyboxBk=uri; sky.SkyboxDn=uri; sky.SkyboxFt=uri; sky.SkyboxLf=uri; sky.SkyboxRt=uri; sky.SkyboxUp=uri; sky.Parent=Lighting
    notify("Skybox ID applied (if the asset is permitted by Roblox).")
end)
applySavedWorldVisuals=function()
    if Settings.WorldVisualsEnabled then
        captureWorld()
        worldState.Enabled=true
        local preset=Settings.WorldPreset or "Clean Day"
        if preset=="Clean Day" then
            Lighting.ClockTime=14; Lighting.Brightness=Settings.WorldBrightness or 2; Lighting.FogStart=0; Lighting.FogEnd=100000
            Lighting.Ambient=Color3.fromRGB(150,160,190); Lighting.OutdoorAmbient=Color3.fromRGB(170,180,210)
        elseif preset=="Warm Sunset" then
            Lighting.ClockTime=17.8; Lighting.Brightness=Settings.WorldBrightness or 2
            Lighting.Ambient=Color3.fromRGB(190,125,90); Lighting.OutdoorAmbient=Color3.fromRGB(200,145,105)
        elseif preset=="Night" then
            Lighting.ClockTime=0; Lighting.Brightness=Settings.WorldBrightness or 1
            Lighting.Ambient=Color3.fromRGB(55,65,100); Lighting.OutdoorAmbient=Color3.fromRGB(35,45,75)
        end
        local asset=tostring(Settings.CustomSkyboxAssetId or ""):match("%d+")
        if asset then
            local sky=Lighting:FindFirstChild("NineEyesCustomSky") or Instance.new("Sky")
            sky.Name="NineEyesCustomSky"
            local uri="rbxassetid://"..asset
            sky.SkyboxBk=uri; sky.SkyboxDn=uri; sky.SkyboxFt=uri
            sky.SkyboxLf=uri; sky.SkyboxRt=uri; sky.SkyboxUp=uri
            sky.Parent=Lighting
        end
    else
        if worldState.Enabled then restoreWorld() end
    end
    hideSkybox(Settings.WorldHideSkybox==true)
end

-- Player List: one searchable dropdown, per-player colors and friend highlighting.

end
local friendHighlights={}
local function storedPlayerColor(map,userId,fallback)
    local data=type(map)=="table" and map[tostring(userId)] or nil
    if type(data)=="table" and type(data.r)=="number" and type(data.g)=="number" and type(data.b)=="number" then
        return Color3.new(math.clamp(data.r,0,1),math.clamp(data.g,0,1),math.clamp(data.b,0,1))
    end
    return fallback
end
local function savePlayerColor(map,userId,color)
    map[tostring(userId)]={r=color.R,g=color.G,b=color.B}
end
local function isFriendPlayer(plr)
    return isFriendCached(plr)
end
local function getPlayerHighlightColor(plr)
    local individual=storedPlayerColor(Settings.PlayerHighlightColors,plr.UserId,nil)
    if individual then return individual end
    local manuallySelected=Settings.PlayerHighlightUserIds and Settings.PlayerHighlightUserIds[tostring(plr.UserId)]
    if not manuallySelected and Settings.HighlightFriends and isFriendPlayer(plr) then
        return Settings.FriendHighlightColor or Color3.fromRGB(80,220,150)
    end
    return Settings.PlayerHighlightColor or Color3.fromRGB(80,170,255)
end
local function clearFriendHighlights()
    for plr,hl in pairs(friendHighlights) do
        pcall(function() hl:Destroy() end)
        friendHighlights[plr]=nil
    end
end
local function setPlayerHighlight(plr,enabled,color)
    if not plr then return end
    if not enabled then
        if friendHighlights[plr] then
            pcall(function() friendHighlights[plr]:Destroy() end)
            friendHighlights[plr]=nil
        end
        return
    end
    local char=plr.Character
    if not char then return end
    local hl=friendHighlights[plr]
    if not hl or hl.Parent~=char then
        if hl then pcall(function() hl:Destroy() end) end
        hl=Instance.new("Highlight")
        hl.Name="NineEyesPlayerHighlight"
        hl.Adornee=char
        hl.Parent=char
        friendHighlights[plr]=hl
    end
    local chosen=color or getPlayerHighlightColor(plr)
    hl.FillColor=chosen
    hl.OutlineColor=chosen
    hl.FillTransparency=0.65
    hl.OutlineTransparency=0
end

local selectedPlayerId=nil
local playerPickerGui=nil
local selectConfiguredPlayer,addConfiguredPlayer
local function closePlayerPicker()
    if playerPickerGui then playerPickerGui:Destroy(); playerPickerGui=nil end
end
local function closeSelectedPlayerPanel()
    selectedPlayerId=nil
end
-- Instance.new with a dynamic class is inferred as Instance by Luau.
local playerRoot=nil
local function buildPlayerSettings()
local function playerUiBlock(class:string,parent:Instance,size:UDim2,pos:UDim2,color:Color3): any
    local obj:any=Instance.new(class,parent)
    obj.Size=size; obj.Position=pos; obj.BackgroundColor3=color
    obj.BorderSizePixel=0
    if class=="TextLabel" or class=="TextButton" or class=="TextBox" then
        obj.Text=""
        obj.TextColor3=(color.R*.2126+color.G*.7152+color.B*.0722)>.55 and Color3.fromRGB(24,27,32) or Color3.fromRGB(235,238,245)
        obj.Font=Enum.Font.GothamMedium; obj.TextSize=13
    end
    if class~="TextLabel" and class~="TextBox" then
        Instance.new("UICorner",obj).CornerRadius=UDim.new(0,7)
    end
    return obj
end
local function playerAvatar(parent,id,size,pos)
    local image=playerUiBlock("ImageLabel",parent,size,pos,Window:ThemeSnapshot()[3])
    image.Image="rbxthumb://type=AvatarHeadShot&id="..tostring(id).."&w=100&h=100"
    return image
end
local function openPlayerDropdown()
    closePlayerPicker()
    local colors=Window:ThemeSnapshot()
    local gui=createPopupGui("NineEyesPlayerPicker")
    playerPickerGui=gui
    local panel=playerUiBlock("Frame",gui,UDim2.fromOffset(350,410),UDim2.fromScale(.5,.5),colors[2])
    panel.AnchorPoint=Vector2.new(.5,.5)
    Instance.new("UIStroke",panel).Color=colors[3]:Lerp(colors[4],.25)
    local title=playerUiBlock("TextLabel",panel,UDim2.new(1,-60,0,30),UDim2.fromOffset(14,8),colors[2])
    title.BackgroundTransparency=1; title.Text="Select Player"; title.TextXAlignment=Enum.TextXAlignment.Left
    title.Font=Enum.Font.GothamBold; title.TextSize=16
    local close=playerUiBlock("TextButton",panel,UDim2.fromOffset(30,28),UDim2.new(1,-40,0,9),colors[3])
    close.Text="×"; close.TextSize=20; close.Activated:Connect(closePlayerPicker)
    local search=playerUiBlock("TextBox",panel,UDim2.new(1,-28,0,32),UDim2.fromOffset(14,46),colors[3])
    search.PlaceholderText="Search players"; search.ClearTextOnFocus=false
    local list=playerUiBlock("ScrollingFrame",panel,UDim2.new(1,-28,1,-130),UDim2.fromOffset(14,86),colors[2])
    list.BackgroundTransparency=1; list.ScrollBarThickness=4
    list.CanvasSize=UDim2.new(); list.AutomaticCanvasSize=Enum.AutomaticSize.Y
    local add=playerUiBlock("TextButton",panel,UDim2.new(1,-28,0,32),UDim2.new(0,14,1,-40),colors[3])
    add.Text="Add"; add.AutoButtonColor=false
    local chosen
    local rebuild
    local rows={}
    local layout=Instance.new("UIListLayout",list); layout.Padding=UDim.new(0,5)
    local function acquireRow(i)
        if rows[i] then return rows[i] end
        local slot:{[string]:any}={}
        local row=playerUiBlock("TextButton",list,UDim2.new(1,-6,0,42),UDim2.new(),colors[3])
        local avatar=playerAvatar(row,0,UDim2.fromOffset(30,30),UDim2.fromOffset(7,6))
        local label=playerUiBlock("TextLabel",row,UDim2.new(1,-48,1,0),UDim2.fromOffset(44,0),colors[3])
        label.BackgroundTransparency=1; label.TextXAlignment=Enum.TextXAlignment.Left
        row.Activated:Connect(function() if slot.player then chosen=slot.player; rebuild() end end)
        slot.row,slot.avatar,slot.label=row,avatar,label
        rows[i]=slot
        return slot
    end
    rebuild=function()
        local query=search.Text:lower()
        local people=Players:GetPlayers()
        table.sort(people,function(a,b) return a.DisplayName:lower()<b.DisplayName:lower() end)
        local count=0
        for _,p in ipairs(people) do
            local text=p.DisplayName.."  @"..p.Name
            if p~=player and text:lower():find(query,1,true) then
                count=count+1
                local slot=acquireRow(count)
                slot.player=p; slot.row.Visible=true; slot.row.LayoutOrder=count
                slot.row.BackgroundColor3=p==chosen and colors[3]:Lerp(colors[4],.35) or colors[3]
                slot.avatar.Image="rbxthumb://type=AvatarHeadShot&id="..tostring(p.UserId).."&w=100&h=100"
                slot.label.Text=text
            end
        end
        for i=count+1,#rows do rows[i].player=nil; rows[i].row.Visible=false end
        add.BackgroundColor3=chosen and colors[4] or colors[3]
        add.TextColor3=chosen and Color3.new(0,0,0) or Color3.fromRGB(235,238,245)
    end
    add.Activated:Connect(function()
        if chosen and chosen.Parent==Players then
            addConfiguredPlayer(chosen)
            closePlayerPicker()
        end
    end)
    search:GetPropertyChangedSignal("Text"):Connect(rebuild)
    rebuild()
end

Settings.ConfiguredPlayers=Settings.ConfiguredPlayers or {}
Settings.PlayerTracers=Settings.PlayerTracers or {}
Settings.PlayerTracerColors=Settings.PlayerTracerColors or {}
Settings.PlayerHighlightColors=Settings.PlayerHighlightColors or {}
Settings.PlayerNameColors=Settings.PlayerNameColors or {}
Settings.PlayerHighlightUserIds=Settings.PlayerHighlightUserIds or {}
playerRoot=playerListPage:Section("Players Settings",{Width="Full"})
table.insert(sectionRegistry,{name="Players Settings",object=playerRoot})
local render
local host
local uiAlive=true
local function onlinePlayer(id)
    local n=tonumber(id)
    return n and Players:GetPlayerByUserId(n) or nil
end
local function updateHighlight(id)
    local p=onlinePlayer(id)
    if not p then return end
    local manual=Settings.PlayerHighlightUserIds[id]
    local automatic=manual~=false and Settings.HighlightFriends and isFriendPlayer(p)
    setPlayerHighlight(p,manual==true or automatic)
end
local function resetPlayer(id)
    if not id then return end
    Settings.PlayerHighlightColors[id]=nil
    Settings.PlayerNameColors[id]=nil
    Settings.PlayerTracerColors[id]=nil
    Settings.PlayerTracers[id]=nil
    Settings.PlayerHighlightUserIds[id]=nil
    updateHighlight(id)
end
local function removePlayer(id)
    if not id then return end
    resetPlayer(id)
    Settings.ConfiguredPlayers[id]=nil
    if selectedPlayerId==id then selectedPlayerId=nil end
end
local function confirmAction(title,message,action)
    Window:Confirm(title,message,function() action(); if render then render() end end,"Confirm")
end
local function makeLabel(parent,text,x,y,w,h,bold,size)
    local colors=Window:ThemeSnapshot()
    local o=playerUiBlock("TextLabel",parent,UDim2.fromOffset(w,h),UDim2.fromOffset(x,y),colors[2])
    o.BackgroundTransparency=1
    o.Text=text; o.TextXAlignment=Enum.TextXAlignment.Left
    o.TextTruncate=Enum.TextTruncate.AtEnd
    o.Font=bold and Enum.Font.GothamBold or Enum.Font.GothamMedium
    o.TextSize=size or 13
    return o
end
local function box(parent,x,y,w,h)
    local colors=Window:ThemeSnapshot()
    local o=playerUiBlock("Frame",parent,UDim2.fromOffset(w,h),UDim2.fromOffset(x,y),colors[2])
    local stroke=Instance.new("UIStroke",o)
    stroke.Color=colors[3]:Lerp(colors[4],.24); stroke.Transparency=.35
    return o
end
local function button(parent,text,x,y,w,h,fn)
    local colors=Window:ThemeSnapshot()
    local o=playerUiBlock("TextButton",parent,UDim2.fromOffset(w,h),UDim2.fromOffset(x,y),colors[3])
    o.Text=text; o.AutoButtonColor=true
    o.Activated:Connect(fn)
    return o
end
local function swatch(parent,x,y,color,fn)
    local o=playerUiBlock("TextButton",parent,UDim2.fromOffset(27,22),UDim2.fromOffset(x,y),color)
    o.Text=""; o.AutoButtonColor=false
    o:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,3)
    o.Activated:Connect(function()
        Window:PickColor(color,fn,{OnClose=function() if render then render() end end})
    end)
end
local function toggle(parent,x,y,on,fn)
    local colors=Window:ThemeSnapshot()
    local o=playerUiBlock("TextButton",parent,UDim2.fromOffset(40,22),UDim2.fromOffset(x,y),on and colors[4] or colors[3])
    o.Text=""; o.AutoButtonColor=false
    local knob=playerUiBlock("Frame",o,UDim2.fromOffset(16,16),UDim2.fromOffset(on and 21 or 3,3),on and Color3.fromRGB(25,28,33) or Color3.new(1,1,1))
    knob:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
    o.Activated:Connect(function() fn(not on); if render then render() end end)
end
local playerListControl=playerRoot:Custom("Player workspace",500,function(holder) host=holder end)
local function getColors(id,p)
    return (p and getPlayerHighlightColor(p) or storedPlayerColor(Settings.PlayerHighlightColors,id,Settings.PlayerHighlightColor)),
        storedPlayerColor(Settings.PlayerNameColors,id,Settings.Name_Color or Color3.new(1,1,1)),
        storedPlayerColor(Settings.PlayerTracerColors,id,Settings.Tracer_Color or Color3.fromRGB(255,60,60))
end
render=function()
    if not uiAlive or not host or not host.Parent then return end
    host:ClearAllChildren()
    local colors=Window:ThemeSnapshot()
    local width=math.max(280,host.AbsoluteSize.X)
    local stacked=width<620
    local totalWidth=math.max(280,math.floor(width/(Window:GetAppearance().Scale or 1)))
    if totalWidth<620 then stacked=true end
    local leftW=stacked and totalWidth or math.floor(totalWidth*.58)-5
    local rightW=stacked and totalWidth or totalWidth-leftW-10
    local ids={}
    for id in pairs(Settings.ConfiguredPlayers) do table.insert(ids,id) end
    table.sort(ids)
    local rowStep=leftW<500 and 108 or 88
    local listH=math.clamp(#ids*rowStep,52,4*rowStep)
    local defaultsY=104+listH+10
    local leftH=defaultsY+182
    local rightH=472
    local height=stacked and leftH+10+rightH or math.max(leftH,rightH)
    playerListControl:SetHeight(height)
    local left=box(host,0,0,leftW,leftH)
    makeLabel(left,"Configured players",12,8,leftW-24,28,true,17)
    makeLabel(left,"Select players and configure their appearance.",12,35,leftW-24,22,false,12)
    local selectButton=button(left,"Select Player",12,62,leftW-24,32,openPlayerDropdown)
    local arrow=playerUiBlock("Frame",selectButton,UDim2.fromOffset(12,2),UDim2.new(1,-22,.5,0),colors[4])
    arrow.Rotation=45
    local arrow2=playerUiBlock("Frame",selectButton,UDim2.fromOffset(12,2),UDim2.new(1,-15,.5,0),colors[4])
    arrow2.Rotation=-45
    local listBox=box(left,12,104,leftW-24,listH+10)
    local sc=playerUiBlock("ScrollingFrame",listBox,UDim2.new(1,-10,0,listH),UDim2.fromOffset(5,5),colors[2])
    listBox.BackgroundColor3=colors[1]
    sc.BackgroundTransparency=1; sc.ScrollBarThickness=4
    sc.CanvasSize=UDim2.fromOffset(0,#ids*rowStep); sc.ScrollingDirection=Enum.ScrollingDirection.Y
    if #ids==0 then makeLabel(sc,"No configured players",10,8,leftW-50,32,false,12) end
    for i,id in ipairs(ids) do
        local entry=Settings.ConfiguredPlayers[id]
        local row=box(sc,3,(i-1)*rowStep+3,leftW-44,rowStep-9)
        local p=onlinePlayer(id)
        local rim=row:FindFirstChildOfClass("UIStroke")
        local selected=selectedPlayerId==id
        rim.Thickness=selected and 2 or 1
        rim.Transparency=selected and .05 or .35
        row.MouseEnter:Connect(function()
            rim.Thickness=selected and 2 or 1.5
            rim.Transparency=.05
        end)
        row.MouseLeave:Connect(function()
            rim.Thickness=selected and 2 or 1
            rim.Transparency=selected and .05 or .35
        end)
        local hit=playerUiBlock("TextButton",row,UDim2.fromScale(1,1),UDim2.new(),colors[2])
        hit.BackgroundTransparency=1; hit.Text=""; hit.AutoButtonColor=false
        hit.Activated:Connect(function() selectedPlayerId=id; render() end)
        local hc,nc=getColors(id,p)
        local rowW=leftW-44
        local compact=leftW<500
        playerAvatar(row,id,UDim2.fromOffset(52,52),UDim2.fromOffset(8,compact and 8 or 13))
        local closeX=rowW-36
        local colorX=compact and 8 or rowW-266
        local colorY=compact and 65 or 26
        local nameW=math.max(42,(compact and closeX or colorX)-74)
        local choose=button(row,entry.DisplayName or entry.Name,68,compact and 5 or 14,nameW,24,function()
            selectedPlayerId=id; render()
        end)
        choose.TextXAlignment=Enum.TextXAlignment.Left; choose.TextSize=15
        choose.Font=Enum.Font.GothamBold; choose.BackgroundTransparency=1
        if p then
            local uid=p.UserId
            local function markFriend(isFriend)
                if isFriend and choose.Parent then choose.TextColor3=Color3.fromRGB(80,220,150) end
            end
            if friendStatusCache[uid]~=nil then markFriend(friendStatusCache[uid])
            else
                isFriendCached(p)
                task.spawn(function()
                    for _=1,50 do
                        if not friendStatusPending[uid] then break end
                        task.wait(.1)
                    end
                    markFriend(friendStatusCache[uid]==true)
                end)
            end
        end
        makeLabel(row,"@"..entry.Name,68,compact and 28 or 38,nameW,20,false,12)
        swatch(row,colorX,colorY,hc,function(v) savePlayerColor(Settings.PlayerHighlightColors,id,v); updateHighlight(id) end)
        swatch(row,colorX+35,colorY,nc,function(v) savePlayerColor(Settings.PlayerNameColors,id,v) end)
        local function status(text,x,on)
            local tone=on and Color3.fromRGB(87,203,144) or Color3.fromRGB(216,112,119)
            local tag=playerUiBlock("TextLabel",row,UDim2.fromOffset(74,22),UDim2.fromOffset(x,colorY),colors[3]:Lerp(tone,.15))
            tag.Text=text..(on and ": On" or ": Off"); tag.TextColor3=tone; tag.TextSize=10
            Instance.new("UICorner",tag).CornerRadius=UDim.new(0,4)
        end
        local manual=Settings.PlayerHighlightUserIds[id]
        local highlighted=manual==true or (manual~=false and Settings.HighlightFriends and friendStatusCache[tonumber(id)]==true)
        status("Tracer",colorX+70,Settings.PlayerTracers[id]==true)
        status("Highlight",colorX+148,highlighted)
        local remove=button(row,"×",closeX,compact and 8 or 23,28,30,function()
            confirmAction("Remove player?","Remove this player's settings?",function() removePlayer(id) end)
        end)
        remove.Font=Enum.Font.GothamBold; remove.TextSize=27
    end
    local defaults=box(left,12,defaultsY,leftW-24,134)
    makeLabel(defaults,"Defaults",10,4,leftW-44,24,true,15)
    makeLabel(defaults,"Player highlight",10,30,leftW-90,24)
    swatch(defaults,leftW-64,31,Settings.PlayerHighlightColor,function(v)
        Settings.PlayerHighlightColor=v
        for _,p in ipairs(Players:GetPlayers()) do if p~=player then updateHighlight(tostring(p.UserId)) end end
    end)
    makeLabel(defaults,"Friend highlight",10,56,leftW-90,24)
    swatch(defaults,leftW-64,57,Settings.FriendHighlightColor,function(v)
        Settings.FriendHighlightColor=v
        for _,p in ipairs(Players:GetPlayers()) do if p~=player then updateHighlight(tostring(p.UserId)) end end
    end)
    makeLabel(defaults,"Auto-highlight friends",10,82,leftW-90,24)
    toggle(defaults,leftW-77,83,Settings.HighlightFriends==true,function(v)
        Settings.HighlightFriends=v
        for _,p in ipairs(Players:GetPlayers()) do if p~=player then updateHighlight(tostring(p.UserId)) end end
    end)
    button(defaults,"Restore defaults",10,108,leftW-44,22,function()
        confirmAction("Restore defaults?","Restore default colors and friend highlighting?",function()
            Settings.PlayerHighlightColor=Color3.fromRGB(80,170,255)
            Settings.FriendHighlightColor=Color3.fromRGB(80,220,150)
            Settings.HighlightFriends=false
            for _,p in ipairs(Players:GetPlayers()) do if p~=player then updateHighlight(tostring(p.UserId)) end end
        end)
    end)
    button(left,"Reset all",12,leftH-34,leftW-24,26,function()
        confirmAction("Reset all players?","Remove all configured player overrides?",function()
            for id in pairs(Settings.ConfiguredPlayers) do resetPlayer(id) end
            table.clear(Settings.ConfiguredPlayers); selectedPlayerId=nil
        end)
    end)
    local right=box(host,stacked and 0 or leftW+10,stacked and leftH+38 or 0,rightW,rightH)
    makeLabel(right,"Player Settings",12,8,rightW-52,28,true,17)
    button(right,"×",rightW-38,8,26,26,function() selectedPlayerId=nil; render() end)
    local id=selectedPlayerId
    local entry=id and Settings.ConfiguredPlayers[id]
    if not entry then
        makeLabel(right,"Select a player to edit settings.",12,48,rightW-24,32,false,13)
        return
    end
    local p=onlinePlayer(id)
    playerAvatar(right,id,UDim2.fromOffset(60,60),UDim2.fromOffset(12,44))
    makeLabel(right,entry.DisplayName or entry.Name,82,42,rightW-94,24,true,16)
    makeLabel(right,"@"..entry.Name,82,66,rightW-94,20)
    makeLabel(right,"ID: "..id,82,86,rightW-94,18,false,11)
    makeLabel(right,"Team: "..(p and p.Team and p.Team.Name or "None").."  •  "..(p and (isFriendPlayer(p) and "Friend" or "Online") or "Offline"),12,108,rightW-24,24,false,12)
    local hc,nc,tc=getColors(id,p)
    local function changeColor(map,v,highlight)
        savePlayerColor(map,id,v)
        if highlight then updateHighlight(id) end
    end
    makeLabel(right,"Highlight",12,142,rightW-80,26)
    toggle(right,rightW-52,144,Settings.PlayerHighlightUserIds[id]==true,function(v)
        Settings.PlayerHighlightUserIds[id]=v; updateHighlight(id)
    end)
    makeLabel(right,"Highlight color",12,174,rightW-70,26)
    swatch(right,rightW-42,176,hc,function(v) changeColor(Settings.PlayerHighlightColors,v,true) end)
    makeLabel(right,"Nickname color",12,204,rightW-70,26)
    swatch(right,rightW-42,206,nc,function(v) changeColor(Settings.PlayerNameColors,v,false) end)
    makeLabel(right,"Tracer",12,238,rightW-80,26)
    toggle(right,rightW-52,240,Settings.PlayerTracers[id]==true,function(v) Settings.PlayerTracers[id]=v or nil end)
    makeLabel(right,"Tracer color",12,270,rightW-70,26)
    swatch(right,rightW-42,272,tc,function(v) changeColor(Settings.PlayerTracerColors,v,false) end)
    makeLabel(right,"Player note",12,306,rightW-24,22,true,13)
    local note=playerUiBlock("TextBox",right,UDim2.fromOffset(rightW-24,48),UDim2.fromOffset(12,330),colors[3])
    note.ClearTextOnFocus=false; note.MultiLine=true; note.TextWrapped=true
    note.TextColor3=colors[4]; note.TextSize=12; note.Text=tostring(entry.Note or "")
    note.PlaceholderText="Write a note..."
    note:GetPropertyChangedSignal("Text"):Connect(function()
        if Settings.ConfiguredPlayers[id]==entry then entry.Note=note.Text:sub(1,300) end
    end)
    button(right,"Reset selected",12,384,rightW-24,30,function() resetPlayer(id); render() end)
    button(right,"Remove player",12,420,rightW-24,30,function()
        confirmAction("Remove player?","Remove this player's settings?",function() removePlayer(id) end)
    end)
end
selectConfiguredPlayer=function(id) selectedPlayerId=tostring(id); if render then render() end end
addConfiguredPlayer=function(p)
    local id=tostring(p.UserId)
    Settings.ConfiguredPlayers[id]=Settings.ConfiguredPlayers[id] or {Name=p.Name,DisplayName=p.DisplayName}
    if Settings.PlayerHighlightUserIds[id]==nil then Settings.PlayerHighlightUserIds[id]=true end
    updateHighlight(id); selectConfiguredPlayer(id)
end
for _,p in ipairs(Players:GetPlayers()) do
    local id=tostring(p.UserId)
    if Settings.PlayerHighlightUserIds[id] and not Settings.ConfiguredPlayers[id] then
        Settings.ConfiguredPlayers[id]=Settings.ConfiguredPlayers[id] or {Name=p.Name,DisplayName=p.DisplayName}
    end
end
local resizeQueued=false
track(host:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    if resizeQueued then return end
    resizeQueued=true
    task.defer(function() resizeQueued=false; if uiAlive then render() end end)
end))
table.insert(UIRefreshers,function() render() end)
track(Players.PlayerRemoving:Connect(function(p)
    if selectedPlayerId==tostring(p.UserId) then selectedPlayerId=nil end
    closePlayerPicker(); render()
end))
render()

end
local panelOk,panelError=xpcall(buildPlayerSettings,function(err)
    return debug and debug.traceback and debug.traceback(tostring(err),2) or tostring(err)
end)
if not panelOk then
    warn("NineEyes Players Settings: "..tostring(panelError))
    if playerRoot and playerRoot.Frame then
        pcall(function() playerRoot.Frame.Parent=nil end)
    end
    local recovery=playerListPage:Section("Players Settings recovery")
    recovery:Toggle("Auto-highlight friends",Settings.HighlightFriends==true,function(v)
        Settings.HighlightFriends=v
    end)
    recovery:ColorPicker("Player highlight color",Settings.PlayerHighlightColor,function(v)
        Settings.PlayerHighlightColor=v
    end)
    recovery:ColorPicker("Friend highlight color",Settings.FriendHighlightColor,function(v)
        Settings.FriendHighlightColor=v
    end)
end

applySavedPlayerHighlights=function()
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=player and Settings.PlayerHighlightUserIds and Settings.PlayerHighlightUserIds[tostring(p.UserId)] then
            setPlayerHighlight(p,true)
        end
    end
    if Settings.HighlightFriends then
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=player and Settings.PlayerHighlightUserIds[tostring(p.UserId)]~=false and isFriendPlayer(p) then setPlayerHighlight(p,true) end
        end
    end
end
local playerCharacterConnections={}
local function watchPlayerCharacter(p)
    if p==player or playerCharacterConnections[p] then return end
    local connection=p.CharacterAdded:Connect(function()
        task.wait(0.35)
        if p.Parent~=Players then return end
        local manual=Settings.PlayerHighlightUserIds and Settings.PlayerHighlightUserIds[tostring(p.UserId)]
        if manual or (manual~=false and Settings.HighlightFriends and isFriendPlayer(p)) then
            setPlayerHighlight(p,true)
        end
    end)
    playerCharacterConnections[p]=connection
    track(connection)
end
for _,existingPlayer in ipairs(Players:GetPlayers()) do watchPlayerCharacter(existingPlayer) end
track(Players.PlayerAdded:Connect(function(p)
    watchPlayerCharacter(p)
    if Settings.HighlightFriends then
        task.spawn(function()
            if p.Parent==Players and Settings.PlayerHighlightUserIds[tostring(p.UserId)]~=false and isFriendPlayer(p) then setPlayerHighlight(p,true) end
        end)
    end
end))
track(Players.PlayerRemoving:Connect(function(p)
    local connection=playerCharacterConnections[p]
    if connection then pcall(function() connection:Disconnect() end); playerCharacterConnections[p]=nil end
end))
local themes={
    Monochrome={Base="Dark",Accent=Color3.fromRGB(220,220,220)},
    Crimson={Base="Dark",Accent=Color3.fromRGB(235,65,85)},
    Emerald={Base="Dark",Accent=Color3.fromRGB(55,195,130)},
    Violet={Base="Midnight",Accent=Color3.fromRGB(165,105,245)},
    Arctic={Base="Midnight",Accent=Color3.fromRGB(70,190,225)},
    Rose={Base="Dark",Accent=Color3.fromRGB(235,125,170)},
    Sunset={Base="Dark",Accent=Color3.fromRGB(255,145,75)},
    Light={Base="Light",Accent=Color3.fromRGB(70,70,70)}
}
local function applyTheme(name)
    local theme=themes[name]
    if not theme then name="Monochrome"; theme=themes.Monochrome end
    if name=="Monochrome" or not Settings.UIAccentColor then
        Settings.UIAccentColor=theme.Accent
    end
    pcall(function()
        UI:SetTheme(theme.Base)
        UI:SetAccent(Settings.UIAccentColor)
    end)
    Settings.Theme=name
end
Settings.Theme=Settings.Theme or "Monochrome"
Settings.UIAccentColor=Settings.UIAccentColor or themes[Settings.Theme].Accent
local themeSec=section(settingsPage,"Appearance / Theme")
addDropdown(themeSec,"Menu Theme",{"Monochrome","Crimson","Emerald","Violet","Arctic","Rose","Sunset","Light"},function() return Settings.Theme end,function(value)
    Settings.UIAccentColor=themes[value] and themes[value].Accent or themes.Monochrome.Accent
    applyTheme(value)
end)
local paletteSec=section(settingsPage,"Menu Accent")
addColor(paletteSec,"Accent Color",function() return Settings.UIAccentColor or themes[Settings.Theme].Accent end,function(color)
    Settings.UIAccentColor=color
    pcall(function() UI:SetAccent(color) end)
end)
local virtualApplied=false
local function applyAdaptiveCards()
    local enabled=Settings.UIAdaptiveUpdates==true
    if virtualApplied~=enabled then
        local ok=pcall(function() Window:SetCardVirtualization(enabled,180) end)
        if ok then virtualApplied=enabled end
    end
end
local adaptiveMotionReduced=false
local motionApplied=nil
local function applyMotionPolicy()
    local enabled=Settings.UIAnimations==true and not Settings.UILowLatency and
        not Settings.Latency_ReduceMotion and not (Settings.UIAdaptiveAnimations and adaptiveMotionReduced)
    if motionApplied~=enabled or UI.MotionDirty then
        UI.MotionDirty=false
        motionApplied=enabled
        Window:SetAnimations(enabled); settingsWindow:SetAnimations(enabled)
    end
end
local function applyDesignSettings()
    applyAdaptiveCards()
    if Settings.UIThemeTransitions~=nil then Window:SetThemeTransitions(Settings.UIThemeTransitions) end
    if Settings.UIDensity and Settings.UIDensity~="Custom" then Window:SetDensity(Settings.UIDensity) end
    Window:SetLanguage(Settings.UILanguage)
    settingsWindow:SetLanguage(Settings.UILanguage)
    Window:SetStyle(Settings.UIStyle)
    Window:SetFont(Settings.UIFont)
    Window:SetPerformance(Settings.UIPerformance)
    Window:SetColumns(Settings.UIColumns)
    Window:SetCompact(Settings.UICompact)
    applyMotionPolicy()
    Window:LockLayout(Settings.UILockLayout)
    Window:SetGeometry({radius=Settings.UICorner,border=Settings.UIBorder,gap=Settings.UISpacing,
        text=Settings.UITextSize,opacity=Settings.UIOpacity/100})
    Window:SetBackgroundPattern(Settings.UIBackgroundPattern or "None")
    local image=Settings.UIBackgroundImage or ""
    if not image:match("^%d+$") and not image:match("^rbxassetid://%d+$") then image="" end
    Window:SetBackgroundImage(image,math.clamp(tonumber(Settings.UIBackgroundImageOpacity) or 8,0,100)/100)
    Window:Surface(1,Settings.UIBackground)
    Window:Surface(2,Settings.UIPanels)
    Window:Surface(3,Settings.UIInputs)
    Window:Gradient(Settings.UIGradient,Settings.UIGradientStart,Settings.UIGradientEnd,Settings.UIGradientAngle)
    Window:SetNotifications({Side=Settings.UINotificationSide,Vertical=Settings.UINotificationPosition,
        Limit=Settings.UINotificationLimit,Duration=Settings.UINotificationDuration,SoundEnabled=Settings.UINotificationSound,
        SoundVolume=(Settings.UINotificationVolume or 18)/100})
end
local designSec=section(settingsPage,"Interface Style")
local adaptiveControls={}
local function adaptiveToggle(label,key,motion)
    adaptiveControls[key]=addToggle(designSec,label,function() return Settings[key] end,function(v)
        adaptiveOverrides[key]=true
        Settings[key]=v
        if key=="UIAdaptiveUpdates" then applyAdaptiveCards() end
        if motion then applyMotionPolicy() end
    end)
end
adaptiveToggle("Adaptive Update Rate","UIAdaptiveUpdates",false)
adaptiveToggle("Adaptive Animation Quality","UIAdaptiveAnimations",true)
adaptiveToggle("Low Latency UI","UILowLatency",true)
adaptiveToggle("Adaptive Overlay Rate","OverlayAdaptiveRate",false)
adaptiveToggle("Adaptive Batch Size","OptimizationAdaptiveBatch",false)
addDropdown(designSec,"Language",{"en","ru"},function() return Settings.UILanguage end,function(v)
    Settings.UILanguage=v
    Window:SetLanguage(v)
    settingsWindow:SetLanguage(v)
    for _,refresh in ipairs(UIRefreshers) do pcall(refresh) end
end)
addDropdown(designSec,"Style",{"Modern","Classic","Soft","Compact","Minimal"},function() return Settings.UIStyle end,function(v) Settings.UIStyle=v; Window:SetStyle(v) end)
addDropdown(designSec,"Font",{"GothamMedium","Gotham","Code","SourceSans","Arial"},function() return Settings.UIFont end,function(v) Settings.UIFont=v; Window:SetFont(v) end)
addDropdown(designSec,"Performance",{"Quality","Balanced","Potato"},function() return Settings.UIPerformance end,function(v) Settings.UIPerformance=v; Window:SetPerformance(v) end)
local columns=designSec:Stepper("Columns",1,3,1,Settings.UIColumns,function(v)
            Settings.UIColumns=v; Window:SetColumns(v)
        end)
        table.insert(UIRefreshers,function() columns:Set(Settings.UIColumns,true) end)
addToggle(designSec,"Compact Layout",function() return Settings.UICompact end,function(v) Settings.UICompact=v; Window:SetCompact(v) end)
addToggle(designSec,"Animations",function() return Settings.UIAnimations end,function(v)
    Settings.UIAnimations=v
    applyMotionPolicy()
end)
addToggle(designSec,"Lock Layout",function() return Settings.UILockLayout end,function(v) Settings.UILockLayout=v; Window:LockLayout(v) end)
addSlider(designSec,"Corner Radius",0,16,1,function() return Settings.UICorner end,function(v) Settings.UICorner=v; Window:SetGeometry({radius=v}) end)
addSlider(designSec,"Border Thickness",0,4,1,function() return Settings.UIBorder end,function(v) Settings.UIBorder=v; Window:SetGeometry({border=v}) end)
addSlider(designSec,"Spacing",0,14,1,function() return Settings.UISpacing end,function(v) Settings.UISpacing=v; Window:SetGeometry({gap=v}) end)
addSlider(designSec,"Text Size",11,18,1,function() return Settings.UITextSize end,function(v) Settings.UITextSize=v; Window:SetGeometry({text=v}) end)
addSlider(designSec,"Opacity",30,100,1,function() return Settings.UIOpacity end,function(v) Settings.UIOpacity=v; Window:SetGeometry({opacity=v/100}) end)
local colorsSec=section(settingsPage,"Interface Colors")
addDropdown(colorsSec,"Background Pattern",{"None","Grid","Vertical","Horizontal","Diagonal"},function() return Settings.UIBackgroundPattern or "None" end,function(v)
    Settings.UIBackgroundPattern=v
    Window:SetBackgroundPattern(v)
end)
local backgroundId=colorsSec:Input("Background Image ID",Settings.UIBackgroundImage or "",function(v)
    if v~="" and not v:match("^%d+$") and not v:match("^rbxassetid://%d+$") then
        notify("Enter a Roblox image asset ID.","Warning"); return
    end
    Settings.UIBackgroundImage=v
    Window:SetBackgroundImage(v,(Settings.UIBackgroundImageOpacity or 8)/100)
end)
table.insert(UIRefreshers,function() backgroundId:Set(Settings.UIBackgroundImage or "",true) end)
addSlider(colorsSec,"Background Image Opacity",0,100,1,function() return Settings.UIBackgroundImageOpacity or 8 end,function(v)
    Settings.UIBackgroundImageOpacity=v
    local image=Settings.UIBackgroundImage or ""
    if image~="" then Window:SetBackgroundImage(image,v/100) end
end)
do
local colorTabs=colorsSec:TabSections({"Surfaces","Gradient"})
addColor(colorTabs.Surfaces,"Background",function() return Settings.UIBackground end,function(v) Settings.UIBackground=v; Window:Surface(1,v) end)
addColor(colorTabs.Surfaces,"Panels",function() return Settings.UIPanels end,function(v) Settings.UIPanels=v; Window:Surface(2,v) end)
addColor(colorTabs.Surfaces,"Inputs",function() return Settings.UIInputs end,function(v) Settings.UIInputs=v; Window:Surface(3,v) end)
local function updateGradient() Window:Gradient(Settings.UIGradient,Settings.UIGradientStart,Settings.UIGradientEnd,Settings.UIGradientAngle) end
addToggle(colorTabs.Gradient,"Gradient",function() return Settings.UIGradient end,function(v) Settings.UIGradient=v; updateGradient() end)
addColor(colorTabs.Gradient,"Gradient Start",function() return Settings.UIGradientStart end,function(v) Settings.UIGradientStart=v; updateGradient() end)
addColor(colorTabs.Gradient,"Gradient End",function() return Settings.UIGradientEnd end,function(v) Settings.UIGradientEnd=v; updateGradient() end)
addSlider(colorTabs.Gradient,"Gradient Angle",0,360,5,function() return Settings.UIGradientAngle end,function(v) Settings.UIGradientAngle=v; updateGradient() end)
end
local notificationSec=section(settingsPage,"Notifications")
addDropdown(notificationSec,"Side",{"Right","Left"},function() return Settings.UINotificationSide end,function(v) Settings.UINotificationSide=v; Window:SetNotifications({Side=v}) end)
addDropdown(notificationSec,"Position",{"Bottom","Top"},function() return Settings.UINotificationPosition end,function(v) Settings.UINotificationPosition=v; Window:SetNotifications({Vertical=v}) end)
do
    local limit=notificationSec:Stepper("Limit",1,6,1,Settings.UINotificationLimit,function(v)
        Settings.UINotificationLimit=v; Window:SetNotifications({Limit=v})
    end)
    table.insert(UIRefreshers,function() limit:Set(Settings.UINotificationLimit,true) end)
end
addSlider(notificationSec,"Duration",1,10,1,function() return Settings.UINotificationDuration end,function(v) Settings.UINotificationDuration=v; Window:SetNotifications({Duration=v}) end)
addToggle(notificationSec,"Notification Sound",function() return Settings.UINotificationSound end,function(v) Settings.UINotificationSound=v; Window:SetNotifications({SoundEnabled=v}) end)
local scaleSec=section(settingsPage,"Interface Scale")
addSlider(scaleSec,"Menu Scale",75,150,1,function() return math.floor((Settings.UIScale or 1)*100) end,function(v)
    Settings.UIScale=v/100; Settings.SectionScale=Settings.UIScale
    pcall(function() Window:SetUIScale(Settings.UIScale) end)
end,"%")
addLabel(scaleSec,"Scale adjusts the complete NineUI window and its contents.")
local geometrySec=section(settingsPage,"Window Dimensions")
addSlider(geometrySec,"Window Width",900,1500,10,function() return Settings.MenuWidth end,function(v)
    Settings.MenuWidth=v
    pcall(function() Window:SetSize(Settings.MenuWidth,Settings.MenuHeight) end)
end," px")
addSlider(geometrySec,"Window Height",620,1100,10,function() return Settings.MenuHeight end,function(v)
    Settings.MenuHeight=v
    pcall(function() Window:SetSize(Settings.MenuWidth,Settings.MenuHeight) end)
end," px")
addButton(geometrySec,"Reset Window Layout",function()
    Settings.MenuWidth,Settings.MenuHeight,Settings.SectionScale,Settings.UIScale=1120,760,1,1
    pcall(function() Window:SetSize(1120,760) end)
    pcall(function() Window:SetUIScale(1) end)
    notify("Window layout reset.")
end)
addLabel(geometrySec,"Resize the window with the bottom-right handle. Each page uses one stable column with collapsible sections.")

local function refreshAfterConfigLoad()
    pcall(function() applyTheme(themes[Settings.Theme] and Settings.Theme or "Monochrome") end)
    pcall(function()
        setCameraStabilization(Settings.Camera_ReduceShake==true or Settings.Camera_ExperimentalAnchor==true)
    end)
    pcall(refreshFPSLimitStatus)
    pcall(applySavedPlayerHighlights)
    pcall(updateOverlay)
    
    pcall(function()
        if Settings.Latency_PerformanceGuard then UI:PerformanceGuard({MinFPS=40})
        else UI:PerformanceGuard(false) end
    end)
    pcall(function() Window:SetSize(Settings.MenuWidth or 1120,Settings.MenuHeight or 760) end)
    pcall(function() Window:SetUIScale(Settings.UIScale or 1) end)
    pcall(applyDesignSettings)
    pcall(function() setSidebarCollapsed(Settings.SidebarCollapsed==true) end)
    pcall(applyTabOrder)
    for _,refresh in ipairs(UIRefreshers) do pcall(refresh) end
end

local function copyConfig(from,to,move)
    local a,b=normalizeConfigName(from),normalizeConfigName(to)
    if not a or not b or a==b or not readfile or not writefile then return false,"Invalid config names" end
    local destination=CFG_DIR.."/"..b..".json"
    if isfile and isfile(destination) then return false,"Destination already exists" end
    local ok,raw=pcall(readfile,CFG_DIR.."/"..a..".json")
    if not ok then return false,"Source config not found" end
    local wrote=pcall(writefile,destination,raw)
    if not wrote then return false,"Write failed" end
    if move and not deleteConfig(a) then return false,"Copy saved, original could not be deleted" end
    return true
end
Window:AddStandardButtons({About=false,Settings=false,Configs={
        List=listConfigs,Save=saveConfig,
        Load=function(name)
            local ok,err=loadConfig(name)
            if ok then refreshAfterConfigLoad() end
            return ok,err
        end,
        Delete=deleteConfig,
        Restore=(function(defaults,modules)
            return function()
                local ok,err=loadConfig({settings=defaults,modules=modules})
                if ok then refreshAfterConfigLoad() end
                return ok,err
            end
        end)(table.clone(Settings),{FPS=table.clone(FPS.State),Latency=table.clone(Lat.State)}),
        Rename=function(a,b) return copyConfig(a,b,true) end,
        Duplicate=function(a,b) return copyConfig(a,b,false) end
}})

-- Live Performance supplies the dashboard metrics.
local advStart=os.clock(); local lastCleanup=advStart; local fpsSamples={}; local sampleAccum=0; local sampleFrames=0
track(RunService.RenderStepped:Connect(function(dt)
    if Unloaded then return end
    if os.clock()-lastCleanup>=10 then cleanupConnections(); lastCleanup=os.clock() end
    sampleAccum=sampleAccum+dt; sampleFrames=sampleFrames+1
    if sampleAccum>=0.5 then
        local measured=math.floor(sampleFrames/sampleAccum+0.5); table.insert(fpsSamples,1,measured); while #fpsSamples>60 do table.remove(fpsSamples) end
        if Settings.UIAdaptiveAnimations then
            if measured<35 then adaptiveMotionReduced=true
            elseif measured>50 then adaptiveMotionReduced=false end
        else adaptiveMotionReduced=false end
        pcall(applyMotionPolicy)
        if #fpsSamples>=10 then
            local ranked=table.clone(fpsSamples)
            table.sort(ranked)
            local target=math.clamp(math.floor(ranked[math.max(1,math.ceil(#ranked*.2))]/5)*5,30,360)
            pcall(function() fpsAdvisorLabel:SetText("Suggested cap: "..target.." FPS (recent samples)") end)
        end
        local pingNow=math.floor(getPing())
        local uptime=math.floor(os.clock()-advStart)
        local avg=(function() local n=0 for _,v in ipairs(fpsSamples) do n=n+v end return n/math.max(1,#fpsSamples) end)()
        local bars={}
        for i=math.min(12,#fpsSamples),1,-1 do
            local v=fpsSamples[i]
            bars[#bars+1]=(v>=100 and "▇" or v>=60 and "▆" or v>=45 and "▄" or v>=30 and "▂" or "▁")
        end
        local graph=table.concat(bars)
        if not Settings.UIAdaptiveUpdates or menuVisible then
        pcall(function() mainPerfLabel:SetText("FPS: "..measured.." | Ping: "..pingNow.." ms | Avg FPS: "..math.floor(avg)) end)
        pcall(function() serverPlayers:SetText("Players: "..#Players:GetPlayers()) end)
        pcall(function() mainSessionLabel:SetText("Session: "..uptime.."s | Samples: "..#fpsSamples) end)
        pcall(function() mainGraphLabel:SetText("FPS graph: "..(graph~="" and graph or "collecting...")) end)
        end
        sampleAccum=0; sampleFrames=0
    end
end))
local panicSec=section(advancedPage,"Safety / Modules","Right")
local panicEnabled=false
addToggle(panicSec,"Panic Mode (disable visual modules)",function() return panicEnabled end,function(v)
    panicEnabled=v
    if v then
        Settings.Box_Enabled=false; Settings.Tracer_Enabled=false; Settings.Health_Enabled=false; Settings.Skeleton_Enabled=false
        Settings.Highlight_Enabled=false; Settings.Distance_Enabled=false; Settings.Name_Enabled=false; Settings.Arrow_Enabled=false
        if DC.State.Enabled then DC.Toggle(false) end
    end
    for _,refresh in ipairs(UIRefreshers) do pcall(refresh) end
end,"advanced/panic")
addButton(panicSec,"Disable All FPS Optimizations",function()
    for k,fn in pairs({DistanceLOD=FPS.ToggleDistanceLOD,DistanceEffects=FPS.ToggleDistanceEffects,DistanceAnimations=FPS.ToggleDistanceAnimations,DistanceRocks=FPS.ToggleDistanceRocks,HideSun=FPS.ToggleHideSun,LocalLights=FPS.ToggleLocalLights,SurfaceEffects=FPS.ToggleSurfaceEffects,EnvironmentAnimations=FPS.ToggleEnvironmentAnimations,Particles=FPS.ToggleParticles,Rain=FPS.ToggleRain,Clouds=FPS.ToggleClouds,PostFx=FPS.TogglePostFx,NoShadows=FPS.ToggleShadows,LowRender=FPS.ToggleLowRender,LowMeshes=FPS.ToggleLowMeshes,LowWater=FPS.ToggleWater,Decals=FPS.ToggleDecals,TerrainDetail=FPS.ToggleTerrainDetail,NoFog=FPS.ToggleFog,RemoveSounds=FPS.ToggleSounds,PhysicsThrottle=FPS.TogglePhysicsThrottle,DisableTextLabels=FPS.ToggleTextLabels,UncappedFPS=FPS.ToggleFPSUncap,RemoveClothes=FPS.ToggleClothes,NoMaterialService=FPS.ToggleMaterialService,MeshCache=FPS.ToggleMeshCache}) do pcall(fn,false) end
end)
addButton(panicSec,"Save Module Profile: Current",function() local ok,err=saveConfig("module_current"); notify(ok and "Module profile saved." or err) end)

local menuSec=section(settingsPage,"Menu Settings","Left")

addLabel(menuSec,"Menu toggle key. Click the keybind control and press a new key.")
addLabel(menuSec,"Menu key is K.")
addButton(menuSec,"Restore Default Theme",function() applyTheme("Monochrome") end)
addButton(menuSec,"Center Menu",function()
    Window:Center()
    notify("Menu centered.")
end)
addButton(menuSec,"Reset Interface Scale",function()
    Settings.UIScale=1; Settings.SectionScale=1
    pcall(function() Window:SetUIScale(1) end)
    notify("Interface scale reset.")
end)
local tabDrag=nil
local tabDockConnections={}
local detachedTabs={}
local sidebarToggleButton=nil
local pinnedSettingsHost=nil
local function destroyDragGhost() end
local function closeDetachedTab(_entry,_restore) end
local function unloadScript()
    if Unloaded then return end
    pcall(function()
        StarterGui:SetCore("SendNotification",{
            Title="nine eyes",
            Text="Unloading: restoring settings and removing the interface.",
            Duration=4
        })
    end)
    local uiRootScreen=nil
    local uiNode=Window and Window.Window
    while uiNode and uiNode~=game do
        if uiNode:IsA("ScreenGui") then uiRootScreen=uiNode; break end
        uiNode=uiNode.Parent
    end
    Unloaded=true
    for _,entry in pairs(ESPRegistry) do if entry.CleanupChams then pcall(entry.CleanupChams) end end
    if studio.avatarCleanup then pcall(studio.avatarCleanup) end
    if studio.overlay then pcall(function() studio.overlay:Destroy() end); studio.overlay=nil end
    pcall(function()
        FPS.RestoreDistanceOptimizations()
        FPS.RestoreVisualOptimizations()
        if FPS.State.Particles then FPS.ToggleParticles(false) end
        if FPS.State.Rain then FPS.ToggleRain(false) end
        if FPS.State.Clouds then FPS.ToggleClouds(false) end
        if FPS.State.PostFx then FPS.TogglePostFx(false) end
        if FPS.State.NoShadows then FPS.ToggleShadows(false) end
        if FPS.State.LowRender then FPS.ToggleLowRender(false) end
        if FPS.State.LowMeshes then FPS.ToggleLowMeshes(false) end
        if FPS.State.LowWater then FPS.ToggleWater(false) end
        if FPS.State.RemoveSounds then FPS.ToggleSounds(false) end
        if FPS.State.Decals then FPS.ToggleDecals(false) end
        if FPS.State.TerrainDetail then FPS.ToggleTerrainDetail(false) end
        if FPS.State.NoFog then FPS.ToggleFog(false) end
        if FPS.State.PhysicsThrottle then FPS.TogglePhysicsThrottle(false) end
        if FPS.State.DisableTextLabels then FPS.ToggleTextLabels(false) end
        pcall(function() if type(setfpscap)=="function" then setfpscap(0) end end)
        if FPS.State.RemoveClothes then FPS.ToggleClothes(false) end
        if FPS.State.NoMaterialService then FPS.ToggleMaterialService(false) end
        if FPS.State.MeshCache then FPS.ToggleMeshCache(false) end
        if DC.State.Enabled then DC.Toggle(false) end
        if Lat.State.MinRepLag then Lat.ToggleMinRepLag(false) end
        if Lat.State.LowOutgoingLag then Lat.ToggleLowOutgoingLag(false) end
        if Lat.State.PhysicsUnthrottle then Lat.TogglePhysicsUnthrottle(false) end
        if Lat.State.KBPSLimit then Lat.ToggleKBPSLimit(false) end
    end)
    pcall(function() setCameraStabilization(false) end)
    closePlayerPicker()
    closeSelectedPlayerPanel()
    closeColorPicker()
    closeReleases()
    if tabDrag then destroyDragGhost(); tabDrag=nil end
    local detachedToRestore={}
    for _,entry in pairs(detachedTabs) do detachedToRestore[#detachedToRestore+1]=entry end
    for _,entry in ipairs(detachedToRestore) do pcall(function() closeDetachedTab(entry,true) end) end
    pcall(function() if sidebarToggleButton then sidebarToggleButton:Destroy() end end)
    pcall(function() if pinnedSettingsHost then pinnedSettingsHost:Destroy(); pinnedSettingsHost=nil end end)
    pcall(function() hideSkybox(false); restoreWorld() end)
    clearFriendHighlights()
    for _,c in ipairs(AllConnections) do pcall(function() c:Disconnect() end) end
    for _,c in ipairs(UI_Connections) do pcall(function() c:Disconnect() end) end
    for _,c in ipairs(tabDockConnections) do pcall(function() c:Disconnect() end) end
    for _,d in ipairs(AllDrawings) do pcall(function() d:Remove() end) end
    pcall(function() UI:ReduceMotion(false); UI:PerformanceGuard(false) end)
    pcall(function() UI:Unload() end)
    pcall(function() if uiRootScreen and uiRootScreen.Parent then uiRootScreen:Destroy() end end)
end
-- Route NineUI's title-bar close/unload through the full module cleanup as well.
local nativeUIUnload=UI.Unload
UI.Unload=function(self,...)
    if not Unloaded then
        unloadScript()
        return
    end
    if type(nativeUIUnload)=="function" then
        return nativeUIUnload(self)
    end
end
local unloadButton=Instance.new("TextButton")
unloadButton.Name="UnloadScript"
unloadButton.Size=UDim2.fromOffset(150,30)
unloadButton.AnchorPoint=Vector2.new(1,1)
unloadButton.Position=UDim2.new(1,-38,1,-10)
unloadButton.BackgroundColor3=Color3.fromRGB(22,23,26)
unloadButton.TextColor3=Color3.new(1,1,1)
unloadButton.Text=""
unloadButton.TextSize=12
unloadButton.Font=Enum.Font.GothamMedium
unloadButton.ZIndex=20
unloadButton.Parent=settingsPanel
Instance.new("UICorner",unloadButton).CornerRadius=UDim.new(0,6)
local unloadText=Instance.new("TextLabel")
unloadText.BackgroundTransparency=1; unloadText.Size=UDim2.fromScale(1,1)
unloadText.Text="Unload script"; unloadText.TextSize=14; unloadText.Font=Enum.Font.GothamBold
unloadText.Parent=unloadButton
settingsWindow:StyleNeonText(unloadText)
unloadButton.Activated:Connect(function()
    settingsWindow:Confirm("Unload nine eyes?", "The menu and active modules will be unloaded. Run the script again to reopen it.", unloadScript, "Unload")
end)
Window:OnUnload(function()
    if not settingsWindow:IsDestroyed() then settingsWindow:Destroy() end
    if not Unloaded then unloadScript() end
end)
local settingsStarted,settingsError=settingsWindow:Start()
if not settingsStarted then warn("Settings startup failed: "..tostring(settingsError)) end
hideSettings()
Window:ConfigureHome({
    Title="NineEyes",
    Subtitle="Client menu",
    Description="NineEyes provides a configurable client menu. Select a tab to explore the available sections.",
    Creator="eye.9",
    Version=SCRIPT_VERSION,
    OpenTab="Main",
    ActionText="Open Main",
})
local started,startError=Window:Start()
if not started then
    warn("NineEyes startup failed: "..tostring(startError))
end
-- Wait for injection and scene loading to settle, then measure five seconds.
-- Run once only. Never overwrite a setting explicitly changed or loaded by the user.
task.delay(15,function()
    if Unloaded or not started then return end
    local frames,elapsed=0,0
    local connection
    connection=track(RunService.RenderStepped:Connect(function(dt)
        if Unloaded then untrack(connection); return end
        frames=frames+1; elapsed=elapsed+dt
        if elapsed<5 then return end
        untrack(connection)
        local fps=frames/elapsed
        if fps>=60 then return end
        local changed=false
        for _,key in ipairs(adaptiveKeys) do
            if not adaptiveOverrides[key] and Settings[key]~=true then
                Settings[key]=true
                if adaptiveControls[key] then adaptiveControls[key].Set(true) end
                changed=true
            end
        end
        if changed then
            pcall(applyMotionPolicy)
            pcall(applyAdaptiveCards)
            local message=Settings.UILanguage=="ru"
                and string.format("FPS %.0f. Включён режим низкой задержки без анимаций и адаптивная оптимизация. Настройки можно изменить.",fps)
                or string.format("FPS %.0f. Low latency UI and adaptive optimization enabled. Animations are off. Change in Settings.",fps)
            notify(message,"Info")
        end
    end))
end)
-- Full module cleanup remains available through the explicit Unload Script action.

-- Startup is intentionally conservative: all FPS optimization states are initialized OFF.
-- Do not call the expensive scene-wide restore routines during injection.
FPS.State.Particles=false; FPS.State.PostFx=false; FPS.State.NoShadows=false
FPS.State.LowRender=false; FPS.State.LowMeshes=false; FPS.State.LowWater=false
Settings.FPSLimitEnabled=false
FPS.SetLimit(false,Settings.FPSLimit or 144)
applyTheme(themes[Settings.Theme] and Settings.Theme or "Monochrome")
pcall(applyDesignSettings)
pcall(function()
        setCameraStabilization(Settings.Camera_ReduceShake==true or Settings.Camera_ExperimentalAnchor==true)
    end)
pcall(updateOverlay)

--// ================= OVERLAY / HUD LOOP =================
local function currentPlayerHealth()
    local char=player.Character
    local humanoid=char and char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return 0,0 end
    return math.max(0,humanoid.Health),math.max(0,humanoid.MaxHealth)
end
local function setDrawingPosition(drawing,xKey,yKey,vp)
    local x=math.clamp(tonumber(Settings[xKey]) or 0.02,0,0.98)*vp.X
    local y=math.clamp(tonumber(Settings[yKey]) or 0.02,0,0.98)*vp.Y
    drawing.Position=Vector2.new(x,y)
end
updateOverlay=function()
    if studio.overlay then
        local now=os.clock()
        local interval=Settings.OverlayAdaptiveRate and (currentFPS>0 and currentFPS<40 and .5 or .2) or .15
        if studio.last and now-studio.last<interval then return end
        studio.last=now
        local hp,maxHp=currentPlayerHealth()
        local pct=maxHp>0 and math.clamp(hp/maxHp,0,1) or 0
        local enabled=Settings.Overlay_Enabled==true and not Unloaded
        local color=Settings.Overlay_HPLowColor:Lerp(Settings.Overlay_HPColor,pct)
        local text=Settings.Overlay_HPFormat=="HP: current / max" and string.format("HP: %d / %d",math.floor(hp+.5),math.floor(maxHp+.5))
            or Settings.Overlay_HPFormat=="percent only" and string.format("%d%%",math.floor(pct*100+.5))
            or string.format("HP: %d%%",math.floor(pct*100+.5))
        studio.stats:SetVisible(enabled)
        studio.fps:SetVisible(Settings.Overlay_ShowFPS==true)
        studio.ping:SetVisible(Settings.Overlay_ShowMS==true)
        studio.mark:SetVisible(Settings.Overlay_ShowWatermark==true)
        studio.fps:SetText(string.format("FPS: %d",currentFPS))
        studio.ping:SetText(string.format("PING: %d ms",currentMS))
        studio.mark:SetText("nine eyes  •  "..SCRIPT_VERSION)
        studio.hpGroup:SetVisible(enabled and Settings.Overlay_ShowHPBar==true)
        studio.hpTextGroup:SetVisible(enabled and Settings.Overlay_ShowHPText==true)
        studio.bar:SetProgress(pct); studio.bar:SetColor(color)
        studio.bar.Frame.BackgroundColor3=Settings.Overlay_HPBackground
        if studio.hpBorder then
            studio.hpBorder.Color=Settings.Overlay_HPBorderColor
            studio.hpBorder.Thickness=Settings.Overlay_HPBorderWidth
            studio.hpBorder.Enabled=Settings.Overlay_HPBorderWidth>0
        end
        studio.hpText:SetText(text); studio.hpText:SetColor(color)
        local warnColor,critical=Settings.Studio_WarningColor,Settings.Studio_CriticalColor
        if Settings.Studio_Dynamic then
            local low=math.min(Settings.Studio_FPSCritical,Settings.Studio_FPSWarning)
            local high=math.max(Settings.Studio_FPSCritical,Settings.Studio_FPSWarning)
            studio.fps:SetValueColor(currentFPS,{{Below=low,Color=critical},{Below=high,Color=warnColor}},Settings.Overlay_FPSColor)
            low=math.min(Settings.Studio_PingWarning,Settings.Studio_PingCritical)
            high=math.max(Settings.Studio_PingWarning,Settings.Studio_PingCritical)
            studio.ping:SetValueColor(currentMS,{{Above=high,Color=critical},{Above=low,Color=warnColor}},Settings.Overlay_MSColor)
        else
            studio.fps:SetColor(Settings.Overlay_FPSColor); studio.ping:SetColor(Settings.Overlay_MSColor)
        end
        if studio.responsive~=Settings.Studio_Responsive then
            studio.responsive=Settings.Studio_Responsive
            studio.overlay:SetResponsive(studio.responsive,Settings.Studio_RefWidth,Settings.Studio_RefHeight)
        end
        if studio.safeZones~=Settings.Studio_SafeZones then
            studio.safeZones=Settings.Studio_SafeZones
            studio.overlay:SetSafeZones(studio.zones,studio.safeZones)
        end
        studio.mark:SetColor(Settings.Overlay_WatermarkColor)
        local style=Settings.Studio_Style
        local layout=style=="Compact" and "Horizontal" or "Vertical"
        if studio.stats.Layout~=layout then studio.stats:SetLayout(layout) end
        local opacity=style=="Minimal" and 0 or Settings.Studio_Opacity
        if studio.stats.Opacity~=opacity then studio.stats:SetOpacity(opacity) end
        if not studio.editing then
            if studio.stats.X~=Settings.Studio_X or studio.stats.Y~=Settings.Studio_Y then studio.stats:SetPosition(Settings.Studio_X,Settings.Studio_Y) end
            if studio.stats.Scale~=Settings.Studio_Scale then studio.stats:SetScale(Settings.Studio_Scale) end
            if studio.hpGroup.X~=Settings.Overlay_HP_X or studio.hpGroup.Y~=Settings.Overlay_HP_Y then studio.hpGroup:SetPosition(Settings.Overlay_HP_X,Settings.Overlay_HP_Y) end
            if studio.hpTextGroup.X~=Settings.Studio_HPText_X or studio.hpTextGroup.Y~=Settings.Studio_HPText_Y then studio.hpTextGroup:SetPosition(Settings.Studio_HPText_X,Settings.Studio_HPText_Y) end
            if studio.bar.Width~=Settings.Overlay_HPBarWidth or studio.bar.Height~=Settings.Overlay_HPBarHeight then studio.bar:SetSize(Settings.Overlay_HPBarWidth,Settings.Overlay_HPBarHeight) end
            if studio.hpText.Size~=Settings.Overlay_HPSize then studio.hpText:SetSize(Settings.Overlay_HPSize) end
            for i,key in ipairs({"FPS","Ping","Mark"}) do
                local it=studio.stats.Items[i]
                local base=key=="FPS" and Settings.Overlay_FPSSize or key=="Ping" and Settings.Overlay_PingSize or Settings.Overlay_WatermarkSize
                local size=math.clamp(base*Settings["Studio_"..key.."_Scale"],8,64)
                if it.Size~=size then it:SetSize(size) end
            end
            for i,key in ipairs({"FPS","Ping","Mark"}) do
                local it=studio.stats.Items[i]
                local x,y=Settings["Studio_"..key.."_X"],Settings["Studio_"..key.."_Y"]
                local size=13*Settings["Studio_"..key.."_Scale"]
                if it.X~=x or it.Y~=y then it:SetOffset(x,y) end
                if it.Size~=size then it:SetSize(size) end
            end
        end
        return
    end
    local cam=workspace.CurrentCamera
    local vp=cam and cam.ViewportSize or Vector2.new(1920,1080)
    local enabled=Settings.Overlay_Enabled==true and not Unloaded
    local hp,maxHp=currentPlayerHealth()
    local hpPercent=maxHp>0 and math.clamp(hp/maxHp,0,1) or 0
    local hpColor=Settings.Overlay_HPLowColor:Lerp(Settings.Overlay_HPColor,hpPercent)
    local hpFormat=Settings.Overlay_HPFormat or "HP: percent"
    local hpText
    if hpFormat=="HP: current / max" then
        hpText=string.format("HP: %d / %d",math.floor(hp+0.5),math.floor(maxHp+0.5))
    elseif hpFormat=="percent only" then
        hpText=string.format("%d%%",math.floor(hpPercent*100+0.5))
    else
        hpText=string.format("HP: %d%%",math.floor(hpPercent*100+0.5))
    end
    local entries={
        {obj=Counter.fpsText,show=Settings.Overlay_ShowFPS,text=string.format("FPS: %d",currentFPS),color=Settings.Overlay_FPSColor,size=Settings.Overlay_FPSSize,x="Overlay_FPS_X",y="Overlay_FPS_Y"},
        {obj=Counter.msText,show=Settings.Overlay_ShowMS,text=string.format("PING: %d ms",currentMS),color=Settings.Overlay_MSColor,size=Settings.Overlay_PingSize,x="Overlay_Ping_X",y="Overlay_Ping_Y"},
        {obj=Counter.watermarkText,show=Settings.Overlay_ShowWatermark,text="nine eyes  •  "..SCRIPT_VERSION,color=Settings.Overlay_WatermarkColor,size=Settings.Overlay_WatermarkSize,x="Overlay_Watermark_X",y="Overlay_Watermark_Y"},
    }
    for _,entry in ipairs(entries) do
        if entry.obj then
            entry.obj.Visible=enabled and entry.show==true
            entry.obj.Text=entry.text
            entry.obj.Color=entry.color or Color3.new(1,1,1)
            entry.obj.Size=math.clamp(tonumber(entry.size) or 13,8,28)
            entry.obj.Outline=true
            setDrawingPosition(entry.obj,entry.x,entry.y,vp)
        end
    end
    local hpX=math.clamp(tonumber(Settings.Overlay_HP_X) or 0.453,0,0.98)*vp.X
    local hpY=math.clamp(tonumber(Settings.Overlay_HP_Y) or 0.875,0,0.98)*vp.Y
    local barWidth=math.clamp(tonumber(Settings.Overlay_HPBarWidth) or 180,80,320)
    local barHeight=math.clamp(tonumber(Settings.Overlay_HPBarHeight) or 8,4,18)
    local back,fill=Counter.hpBack,Counter.hpFill
    if back and fill then
        back.Position=Vector2.new(hpX,hpY)
        back.Size=Vector2.new(barWidth,barHeight)
        back.Color=Settings.Overlay_HPBackground
        if Counter.hpBorder then
            local bw=Settings.Overlay_HPBorderWidth
            Counter.hpBorder.Position=Vector2.new(hpX-bw,hpY-bw)
            Counter.hpBorder.Size=Vector2.new(barWidth+2*bw,barHeight+2*bw)
            Counter.hpBorder.Color=Settings.Overlay_HPBorderColor
            Counter.hpBorder.Visible=enabled and Settings.Overlay_ShowHPBar==true and bw>0
        end
        back.Visible=enabled and Settings.Overlay_ShowHPBar==true
        fill.Position=Vector2.new(hpX,hpY)
        fill.Size=Vector2.new(math.max(0,barWidth*hpPercent),barHeight)
        fill.Color=hpColor
        fill.Visible=back.Visible and hpPercent>0
    end
    if Counter.hpText then
        Counter.hpText.Text=hpText
        Counter.hpText.Size=math.clamp(tonumber(Settings.Overlay_HPSize) or 13,8,28)
        Counter.hpText.Color=hpColor
        Counter.hpText.Outline=true
        Counter.hpText.Position=Vector2.new(hpX,hpY-barHeight-20)
        Counter.hpText.Visible=enabled and Settings.Overlay_ShowHPText==true
    end
end

-- Initialize after the window starts. Failure leaves the previous HUD renderer available.
task.defer(function()
    if Unloaded or type(NineUI.CreateOverlay)~="function" then return end
    local ok,err=pcall(function()
        studio.zones={
            {Name="Roblox top bar",X=0,Y=0,Width=1,Height=.075},
            {Name="Player list",X=.82,Y=.08,Width=.18,Height=.32},
            {Name="Game controls",X=.36,Y=.86,Width=.28,Height=.14},
        }
        studio.responsive=Settings.Studio_Responsive; studio.safeZones=Settings.Studio_SafeZones
        studio.options={Name="NineEyesOverlay",Parent=Window.Gui.Parent,DisplayOrder=19,Snap=Settings.Studio_Snap,
            SnapDistance=Settings.Studio_SnapDistance,MoveItems=false,Responsive=studio.responsive,
            ReferenceWidth=Settings.Studio_RefWidth,ReferenceHeight=Settings.Studio_RefHeight,
            SafeZones=studio.zones,ShowSafeZones=studio.safeZones,ToggleKey=function() return Window:GetHotkey() end,
            EditorStyles={"Minimal","Compact","Stacked"},GetStyle=function() return Settings.Studio_Style end,
            OnStyleChanged=function(style) Settings.Studio_Style=style; studio.last=nil; updateOverlay() end}
        studio.options.OnEditFinished=function(commit,layout)
            studio.editing=false
            if not commit and studio.previousStyle then Settings.Studio_Style=studio.previousStyle end
            if commit then
                local g,h,t=layout[1],layout[2],layout[3]
                Settings.Studio_X,Settings.Studio_Y,Settings.Studio_Scale=g.X,g.Y,g.Scale
                Settings.Overlay_HP_X,Settings.Overlay_HP_Y=h.X,h.Y
                Settings.Overlay_HPBarWidth,Settings.Overlay_HPBarHeight=h.Items[1].Width*h.Scale,h.Items[1].Height*h.Scale
                Settings.Studio_HPText_X,Settings.Studio_HPText_Y=t.X,t.Y
                Settings.Overlay_HPSize=math.clamp(t.Items[1].Size*t.Scale,8,64)
                studio.hpGroup:SetScale(1); studio.hpTextGroup:SetScale(1)
                studio.bar:SetSize(Settings.Overlay_HPBarWidth,Settings.Overlay_HPBarHeight)
                studio.hpText:SetSize(Settings.Overlay_HPSize)
                for i,key in ipairs({"FPS","Ping","Mark"}) do
                    local it=g.Items[i]
                    Settings["Studio_"..key.."_X"]=0; Settings["Studio_"..key.."_Y"]=0
                    local base=key=="FPS" and Settings.Overlay_FPSSize or key=="Ping" and Settings.Overlay_PingSize or Settings.Overlay_WatermarkSize
                    Settings["Studio_"..key.."_Scale"]=it.Size/math.max(1,base)
                end
            end
            Window:SetVisible(true)
            studio.last=nil
            updateOverlay()
        end
        local o=NineUI.CreateOverlay(studio.options)
        studio.pending=o
        studio.stats=o:AddGroup({X=Settings.Studio_X,Y=Settings.Studio_Y,Scale=Settings.Studio_Scale,Opacity=Settings.Studio_Opacity})
        local function addStat(key)
            local base=key=="FPS" and Settings.Overlay_FPSSize or key=="Ping" and Settings.Overlay_PingSize or Settings.Overlay_WatermarkSize
            return studio.stats:AddText(key,Color3.new(1,1,1),{Size=base*Settings["Studio_"..key.."_Scale"]})
        end
        studio.fps=addStat("FPS"); studio.ping=addStat("Ping"); studio.mark=addStat("Mark")
        studio.hpGroup=o:AddGroup({X=Settings.Overlay_HP_X,Y=Settings.Overlay_HP_Y,EditWhenHidden=true})
        studio.bar=studio.hpGroup:AddBar(Settings.Overlay_HPColor,{Width=Settings.Overlay_HPBarWidth,Height=Settings.Overlay_HPBarHeight})
        studio.hpBorder=Instance.new("UIStroke")
        studio.hpBorder.Name="HealthBorder"; studio.hpBorder.Parent=studio.bar.Frame
        studio.hpTextGroup=o:AddGroup({X=Settings.Studio_HPText_X,Y=Settings.Studio_HPText_Y,EditWhenHidden=true})
        studio.hpText=studio.hpTextGroup:AddText("HP",Settings.Overlay_HPColor,{Size=Settings.Overlay_HPSize})
        studio.overlay=o; studio.pending=nil
        for _,d in ipairs({Counter.fpsText,Counter.msText,Counter.watermarkText,Counter.hpText,Counter.hpBorder,Counter.hpBack,Counter.hpFill}) do if d then d.Visible=false end end
        updateOverlay()
    end)
    if not ok then
        if studio.pending then pcall(function() studio.pending:Destroy() end) end
        studio.overlay=nil; studio.pending=nil
        warn("NineEyes overlay initialization failed: "..tostring(err))
    end
end)
-- Keep HUD elements outside visible menu rectangles, including the fallback drawings.
studio.makeOcclusion=function()
    local guiService=game:GetService("GuiService")
    local function overlaps(a,as,b,bs)
        return a.X<b.X+bs.X and a.X+as.X>b.X and a.Y<b.Y+bs.Y and a.Y+as.Y>b.Y
    end
    local function menuRects()
        local result={}
        local inset=guiService:GetGuiInset()
        local function add(frame,gui)
            if frame and frame.Parent and frame.Visible and gui and gui.Enabled then
                local pos=frame.AbsolutePosition
                if not gui.IgnoreGuiInset then pos=pos+inset end
                table.insert(result,{pos,frame.AbsoluteSize})
            end
        end
        add(Window.Window,Window.Gui)
        add(settingsPanel,settingsWindow.Gui)
        local aw=studio.animWindow
        if aw and not aw:IsDestroyed() then
            local root=aw.Gui:FindFirstChildOfClass("Frame")
            add(root and root:FindFirstChildOfClass("Frame"),aw.Gui)
        end
        return result
    end
    local function covered(pos,size,rects)
        for _,r in ipairs(rects) do if overlaps(pos,size,r[1],r[2]) then return true end end
        return false
    end
    return function()
        local rects=menuRects()
        if studio.overlay then
            if studio.editing then return end
            for _,group in ipairs({studio.stats,studio.hpGroup,studio.hpTextGroup}) do
                local frame=group.Frame
                frame.BackgroundTransparency=covered(frame.AbsolutePosition,frame.AbsoluteSize,rects) and 1 or 1-group.Opacity
                for _,item in ipairs(group.Items) do
                    local f=item.Frame
                    f.Visible=item.Visible and not covered(f.AbsolutePosition,f.AbsoluteSize,rects)
                end
            end
        else
            local enabled=Settings.Overlay_Enabled and not Unloaded
            local function drawing(obj,visible,isText)
                if not obj then return end
                local size=isText and obj.TextBounds or obj.Size
                if typeof(size)~="Vector2" then size=Vector2.zero end
                obj.Visible=enabled and visible and not covered(obj.Position,size,rects)
            end
            drawing(Counter.fpsText,Settings.Overlay_ShowFPS,true)
            drawing(Counter.msText,Settings.Overlay_ShowMS,true)
            drawing(Counter.watermarkText,Settings.Overlay_ShowWatermark,true)
            drawing(Counter.hpBack,Settings.Overlay_ShowHPBar,false)
            drawing(Counter.hpBorder,Settings.Overlay_ShowHPBar and Settings.Overlay_HPBorderWidth>0,false)
            local hp,maxHp=currentPlayerHealth()
            drawing(Counter.hpFill,Settings.Overlay_ShowHPBar and hp>0 and maxHp>0,false)
            drawing(Counter.hpText,Settings.Overlay_ShowHPText,true)
        end
    end
end
track(RunService.RenderStepped:Connect(function()
    if Unloaded then return end
    fpsCount=fpsCount+1
    updateOverlay()
    if not studio.updateOcclusion and studio.makeOcclusion then
        studio.updateOcclusion=studio.makeOcclusion(); studio.makeOcclusion=nil
    end
    if studio.updateOcclusion then studio.updateOcclusion() end
end))

--// v2.221: Luau type and deprecated API fixes on the v2.220 recovery base.
--// fixed Strong Skills filter, per-player colors, network diagnostics and detached-tab overlay.
--// The integrated DC module above is the single source of truth.

-- Optional settings are installed after the primary window has started.
task.defer(function()
    if Unloaded or Window:IsDestroyed() then return end
    local ok,reason=pcall(function()
        Window:EnableNotificationCards(true)
        Window:SetAnimatedBorders(Settings.UIAnimatedBorders)
        settingsWindow:SetAnimatedBorders(Settings.UIAnimatedBorders)
        addToggle(designSec,"Animated borders",function() return Settings.UIAnimatedBorders end,function(v)
            Settings.UIAnimatedBorders=v
            Window:SetAnimatedBorders(v); settingsWindow:SetAnimatedBorders(v)
        end)
        table.insert(UIRefreshers,function()
            Window:SetAnimatedBorders(Settings.UIAnimatedBorders==true)
            settingsWindow:SetAnimatedBorders(Settings.UIAnimatedBorders==true)
        end)
        Window:SetNotifications({
            ColorInfo=Settings.UINotificationInfoColor~="" and Settings.UINotificationInfoColor or nil,
            ColorSuccess=Settings.UINotificationSuccessColor~="" and Settings.UINotificationSuccessColor or nil,
            ColorWarning=Settings.UINotificationWarningColor~="" and Settings.UINotificationWarningColor or nil,
            ColorError=Settings.UINotificationErrorColor~="" and Settings.UINotificationErrorColor or nil})
        table.insert(UIRefreshers,function()
            Window:ResetNotificationColors()
            Window:SetNotifications({
                ColorInfo=Settings.UINotificationInfoColor~="" and Settings.UINotificationInfoColor or nil,
                ColorSuccess=Settings.UINotificationSuccessColor~="" and Settings.UINotificationSuccessColor or nil,
                ColorWarning=Settings.UINotificationWarningColor~="" and Settings.UINotificationWarningColor or nil,
                ColorError=Settings.UINotificationErrorColor~="" and Settings.UINotificationErrorColor or nil})
            if settingsWindow.RefreshNoticePreview then settingsWindow.RefreshNoticePreview(Settings.UINotificationPreviewKind or "Info") end
        end)
        if Settings.UINotificationVolume==nil then Settings.UINotificationVolume=18 end
        if Settings.UIThemeTransitions==nil then Settings.UIThemeTransitions=true end
        Window:SetThemeTransitions(Settings.UIThemeTransitions)
        Settings.UIDensity=Settings.UIDensity or "Custom"
        addToggle(designSec,"Theme transitions",function() return Settings.UIThemeTransitions end,function(v)
            Settings.UIThemeTransitions=v; Window:SetThemeTransitions(v)
        end)
        addDropdown(designSec,"Density",{"Compact","Normal","Relaxed","Custom"},function() return Settings.UIDensity end,function(v)
            Settings.UIDensity=v
            if v~="Custom" then
                Window:SetDensity(v)
                Settings.UISpacing=({Compact=3,Normal=9,Relaxed=15})[v]
            end
        end)
        local volume=notificationSec:Dial("Volume",0,100,1,Settings.UINotificationVolume,function(v)
            Settings.UINotificationVolume=v; Window:SetNotifications({SoundVolume=v/100})
        end)
        table.insert(UIRefreshers,function() volume:Set(Settings.UINotificationVolume,true) end)
        local noticeColors=notificationSec:Subsection("Notification colors")
        addDropdown(notificationSec,"Preview type",{"Info","Success","Warning","Error"},function()
            return Settings.UINotificationPreviewKind or "Info"
        end,function(v)
            Settings.UINotificationPreviewKind=v
            if settingsWindow.RefreshNoticePreview then settingsWindow.RefreshNoticePreview(v) end
        end)
        addButton(notificationSec,"Preview notification",function() Window:PreviewNotification(Settings.UINotificationPreviewKind) end)
        for _,kind in ipairs({"Info","Success","Warning","Error"}) do
            local key="UINotification"..kind.."Color"
            local fallback=({Info="6EAEFF",Success="5CD29D",Warning="FFBF55",Error="E95C66"})[kind]
            addColor(noticeColors,kind.." color",function() return Color3.fromHex(Settings[key]~="" and Settings[key] or fallback) end,function(v)
                Settings[key]=v:ToHex()
                Window:SetNotifications({["Color"..kind]=Settings[key]})
            end)
        end
        addButton(noticeColors,"Use theme notification colors",function()
            for _,kind in ipairs({"Info","Success","Warning","Error"}) do Settings["UINotification"..kind.."Color"]="" end
            Window:ResetNotificationColors()
        end)
    end)
    if not ok then warn("Optional UI settings: "..tostring(reason)) end
end)

end,function(err)
    return debug and debug.traceback and debug.traceback(tostring(err),2) or tostring(err)
end)
if not startupOk then
    if settingsStartupWindow then pcall(function() settingsStartupWindow:Destroy() end) end
    if startupWindow then pcall(function() startupWindow:Destroy() end) end
    warn("NineEyes startup failed: "..tostring(startupError))
end
