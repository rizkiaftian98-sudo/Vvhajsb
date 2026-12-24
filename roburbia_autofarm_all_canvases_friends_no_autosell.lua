-- roburbia_autofarm_all_canvases_friends_no_autosell.lua
-- Lengkap & siap pakai (Auto Paint: Rumah Sendiri + Teman, Fallback ProximityPrompt, Auto Sell OFF)
-- Lua 5.3+ / Luau compatibility polyfills
if not math.ldexp then math.ldexp = function(x, n) return x * 2 ^ n end end
if not math.frexp then math.frexp = function(x)
    if x == 0 then return 0, 0 end
    local exp = math.floor(math.log(math.abs(x)) / math.log(2)) + 1
    local mantissa = x / 2 ^ exp
    return mantissa, exp
end end
if not loadstring and load then loadstring = load end
if not loadstring then loadstring = function(s) return load(s) end end

local daKiEExnhoLc,QkcQKGwQhF,QScOfScOW,RDBQdBkPgm,bSdnLUikFA,uULqyizn,HrWkMCDZTWwH,thgGreOTc,ndaLploiVE,WDLMYzYwHfgm,DnTMcWQJY,IVDofGsQGzAE,YxNkMiqFRo,YHlpYzTgFod,FaGMwuEUDkLs,InYyYhNSbQy
daKiEExnhoLc=error;QkcQKGwQhF=ipairs;QScOfScOW=next;RDBQdBkPgm=pairs;bSdnLUikFA=pcall;uULqyizn=rawget;HrWkMCDZTWwH=select;thgGreOTc=tonumber;ndaLploiVE=tostring;WDLMYzYwHfgm=xpcall;DnTMcWQJY=string.find;IVDofGsQGzAE=string.format;YxNkMiqFRo=string.lower;YHlpYzTgFod=string.sub;FaGMwuEUDkLs=table.insert;InYyYhNSbQy=os.clock

local cWSEJdhvXJAr=(type(getgenv)=="function" and getgenv()) or _G
local yHzgMGmg=cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_SPLIT_TOKEN
local OSTZKwLhIgaP=(type(yHzgMGmg)=="number" and yHzgMGmg or 0)+1
cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_SPLIT_TOKEN=OSTZKwLhIgaP

local bwfeswzoQVxj="justiplay_dev/roburbia"
local FFAzkZMPI="https://gitlab.com/hoh0hub/hohohub/-/raw/main/script/december/"
local bOCxosPuRrTE={"core","delivery","fishing","diner","florist","toymaker","market","paint","recover","skills","esp"}
local EAywEqHHWQBx=false
local oyAPCwIAg={}
local fcommLBmUd=nil

if EAywEqHHWQBx then
    for DNdxkEFDZmrS,WlljySvt in QkcQKGwQhF(bOCxosPuRrTE) do
        local DwrasJByY=bwfeswzoQVxj.."/"..WlljySvt..".luau"
        if type(isfile)=="function" and isfile(DwrasJByY) then
            oyAPCwIAg[DNdxkEFDZmrS]=readfile(DwrasJByY)
        else
            EAywEqHHWQBx=false
            break
        end
    end
end

local function xgRuajlO(body)
    if type(body)~="string" or #body<=32 then return true end
    local MDHfdFDw=string.lower(string.sub(body,1,512))
    if string.find(MDHfdFDw,"<!doctype html",1,true) or string.find(MDHfdFDw,"<html",1,true) or string.find(MDHfdFDw,"<head",1,true) then return true end
    if string.find(MDHfdFDw,"404 not found",1,true) or string.find(MDHfdFDw,"page not found",1,true) then return true end
    return false
end

local function xWqtHuPR(yxTneXldnD,maxTries)
    local tFmhjwSTukBV,pMfMJQMjhKEU=maxTries or 3,"empty"
    local OgaNmGTVDVtA=(type(request)=="function" and request) or (type(http_request)=="function" and http_request) or (type(syn)=="table" and type(syn.request)=="function" and syn.request) or (type(http)=="table" and type(http.request)=="function" and http.request) or nil
    for attempt=1,tFmhjwSTukBV do
        local WhKGqpTHOeMD,MXbZcJzM=bSdnLUikFA(function() return game:HttpGet(yxTneXldnD) end)
        if WhKGqpTHOeMD and type(MXbZcJzM)=="string" and not xgRuajlO(MXbZcJzM) then return true,MXbZcJzM end
        pMfMJQMjhKEU=(WhKGqpTHOeMD and type(MXbZcJzM)=="string") and "invalid HTTP body" or ndaLploiVE(MXbZcJzM)
        if OgaNmGTVDVtA then
            local fITWlqzJCJJ,LCDoMLLFGtLo=bSdnLUikFA(OgaNmGTVDVtA,{Url=yxTneXldnD,Method="GET"})
            if fITWlqzJCJJ and type(LCDoMLLFGtLo)=="table" and type(LCDoMLLFGtLo.Body)=="string" and not xgRuajlO(LCDoMLLFGtLo.Body) and (LCDoMLLFGtLo.StatusCode==nil or LCDoMLLFGtLo.StatusCode==200) then
                return true,LCDoMLLFGtLo.Body
            end
            if fITWlqzJCJJ and type(LCDoMLLFGtLo)=="table" then
                pMfMJQMjhKEU="HTTP "..ndaLploiVE(LCDoMLLFGtLo.StatusCode)
            end
        end
        if attempt<tFmhjwSTukBV then task.wait(0.5*attempt) end
    end
    return false,pMfMJQMjhKEU
end

local function KptlozVReW(msg)
    if msg and type(uULqyizn(cWSEJdhvXJAr,"__JUSTIPLAY_SET_LOADING_STATUS"))=="function" then
        bSdnLUikFA(cWSEJdhvXJAr.__JUSTIPLAY_SET_LOADING_STATUS,msg)
    end
    if type(uULqyizn(cWSEJdhvXJAr,"__JUSTIPLAY_DISMISS_LOADING"))=="function" then
        if msg then
            task.delay(2,function() bSdnLUikFA(cWSEJdhvXJAr.__JUSTIPLAY_DISMISS_LOADING) end)
        else
            bSdnLUikFA(cWSEJdhvXJAr.__JUSTIPLAY_DISMISS_LOADING)
        end
    end
end

if not EAywEqHHWQBx then
    local LPkrcvBMzXdj=uULqyizn(cWSEJdhvXJAr,"__JUSTIPLAY_ROBURBIA_MOD_CACHE")
    if type(LPkrcvBMzXdj)~="table" then
        LPkrcvBMzXdj={}
        cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_MOD_CACHE=LPkrcvBMzXdj
    end

    LPkrcvBMzXdj[FFAzkZMPI.."roburbia_mod_paint.obf.luau"]=[====[return function(R)
    local CqSuNCzMfTVV = R.player
    local nQKmntwY = R.session
    local IBMHgvnA = R.safeNum
    local eDJXApZIknGy = R.disable
    local IDyfiqhkP = R.stopFishing
    local zgJTQzEex = R.stopDiner
    local cReIPsGqvcxa = R.stopFlorist
    local aNNcTeSG = R.stopToymaker
    local aYAMefJYC = R.stopMarket
    local oMLfcGBvgho = R.stopPaint
    local nofXAecPhb = R.paintActive
    local ZbvbFNkRU = R.characterParts
    local GMYQcgkEX = R.invokeJobRequest

    local PaCfUFnlAczk = {}
    local blockedUntil = setmetatable({}, { __mode = "k" })
    local promptLastFired = setmetatable({}, { __mode = "k" })

    local FRIEND_INCLUDE_ENABLED = true
    local BLOCK_SECONDS_ON_REJECT = 12
    local PROMPT_BUFFER = 2.5
    local PROMPT_COOLDOWN = 1.5

    function PaCfUFnlAczk.log(action, message) end

    function PaCfUFnlAczk.setEnabled(value)
        value = value == true
        nQKmntwY.paintAutoSell = false
        if not nQKmntwY.alive then return end
        if value then
            if nQKmntwY.enabled then eDJXApZIknGy(nil, true) end
            if nQKmntwY.fishingEnabled then IDyfiqhkP(nil, true) end
            if nQKmntwY.dinerEnabled then zgJTQzEex(nil, true) end
            if nQKmntwY.floristEnabled then cReIPsGqvcxa(nil, true) end
            if nQKmntwY.toymakerEnabled then aNNcTeSG(nil, true) end
            if nQKmntwY.marketEnabled then aYAMefJYC(nil, true) end
            nQKmntwY.lastError = nil
            _G.__roburbiaDeliveryLastError = nil
            nQKmntwY.paintState = { lastProg = nil, lastProgAt = os.clock(), unstuckCount = 0 }
            nQKmntwY.paintEnabled = true
        else
            oMLfcGBvgho(nil, true)
        end
    end
    nQKmntwY.setPaintEnabled = PaCfUFnlAczk.setEnabled

    function PaCfUFnlAczk.wait(seconds)
        local deadline = os.clock() + seconds
        while nofXAecPhb() and os.clock() < deadline do
            task.wait(math.min(0.08, math.max(0.02, deadline - os.clock())))
        end
        return nofXAecPhb()
    end

    local function isBlocked(model)
        local t = blockedUntil[model]
        return t ~= nil and os.clock() < t
    end

    local function blockModel(model, sec)
        if model then
            blockedUntil[model] = os.clock() + (sec or BLOCK_SECONDS_ON_REJECT)
        end
    end

    local function isOwnLotModel(model, ownLot)
        return ownLot ~= nil and model:IsDescendantOf(ownLot)
    end

    function PaCfUFnlAczk.findEasels()
        local paintMenu = nQKmntwY.paintMenu
        local playerBuilds = workspace:FindFirstChild("PlayerBuilds")
        local ownLot = playerBuilds and playerBuilds:FindFirstChild("Player_" .. tostring(CqSuNCzMfTVV.UserId))
        local results = {}
        if not playerBuilds then return results end

        local _, root = ZbvbFNkRU()
        local rootPos = root and root.Position or Vector3.zero

        for _, m in ipairs(playerBuilds:GetDescendants()) do
            if m:IsA("Model") then
                local isOwn = isOwnLotModel(m, ownLot)
                if isOwn or FRIEND_INCLUDE_ENABLED then
                    local isEasel = string.find(string.lower(m.Name), "easel", 1, true) ~= nil
                    if not isEasel and paintMenu and type(paintMenu.Is) == "function" then
                        local ok, res = pcall(paintMenu.Is, m)
                        isEasel = ok and res == true
                    end
                    if isEasel and not isBlocked(m) then
                        local pivot = m:GetPivot()
                        table.insert(results, {
                            model = m,
                            isOwn = isOwn,
                            dist = (pivot.Position - rootPos).Magnitude,
                        })
                    end
                end
            end
        end

        table.sort(results, function(a, b)
            if a.isOwn ~= b.isOwn then
                return a.isOwn
            end
            return a.dist < b.dist
        end)

        local ordered = {}
        for _, entry in ipairs(results) do
            table.insert(ordered, entry.model)
        end
        return ordered
    end

    function PaCfUFnlAczk.findEasel()
        local easels = PaCfUFnlAczk.findEasels()
        if #easels == 0 then return nil end
        local index = math.floor(IBMHgvnA(nQKmntwY.paintEaselIndex, 1))
        if index < 1 or index > #easels then index = 1 end
        nQKmntwY.paintEaselIndex = index
        return easels[index]
    end

    function PaCfUFnlAczk.advanceEasel()
        local easels = PaCfUFnlAczk.findEasels()
        if #easels <= 1 then nQKmntwY.paintEaselIndex = 1 return end
        local index = math.floor(IBMHgvnA(nQKmntwY.paintEaselIndex, 1))
        nQKmntwY.paintEaselIndex = (index % #easels) + 1
        nQKmntwY.stage = "Switching easel (" .. nQKmntwY.paintEaselIndex .. "/" .. #easels .. ")"
    end

    function PaCfUFnlAczk.standCFrame(easel)
        local cfg = nQKmntwY.paintConfig or {}
        local pivot = easel:GetPivot()
        local look = Vector3.new(pivot.LookVector.X, 0, pivot.LookVector.Z)
        look = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
        local right = Vector3.new(pivot.RightVector.X, 0, pivot.RightVector.Z)
        right = right.Magnitude > 0.01 and right.Unit or Vector3.new(1, 0, 0)
        local dist = cfg.StandDistance or 1.85
        local aside = cfg.StandAside or 0.45
        local pos = Vector3.new(
            pivot.Position.X + look.X * dist + right.X * aside,
            pivot.Position.Y + 2.5,
            pivot.Position.Z + look.Z * dist + right.Z * aside
        )
        return CFrame.lookAt(pos, Vector3.new(pivot.Position.X, pos.Y, pivot.Position.Z)), pos, look
    end

    function PaCfUFnlAczk.returnHome()
        local rem = nQKmntwY.paintReturnHome
        if not rem then return false end
        nQKmntwY.stage = "Returning to home lot"
        local done, ok = false, false
        task.spawn(function()
            ok = pcall(function() rem:InvokeServer() end)
            done = true
        end)
        local deadline = os.clock() + 8
        while nofXAecPhb() and not done and os.clock() < deadline do task.wait(0.1) end
        if not nofXAecPhb() then return false end
        PaCfUFnlAczk.wait(1.0)
        return PaCfUFnlAczk.findEasel() ~= nil
    end

    function PaCfUFnlAczk.clearAction()
        local lifeRem = nQKmntwY.paintLifeRemotes
        if not lifeRem then return end
        local clearQ = lifeRem:FindFirstChild("ClearQueue")
        local cancelA = lifeRem:FindFirstChild("CancelAction")
        if clearQ then pcall(function() clearQ:FireServer() end) end
        if cancelA then pcall(function() cancelA:FireServer() end) end
    end

    local function findPrompt(model)
        if not model then return nil end
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
                return d
            end
        end
        return nil
    end

    local function trySafeProximityPromptFallback(model, root)
        local prompt = findPrompt(model)
        if not prompt or not root then return false end
        local last = promptLastFired[prompt]
        if last and (os.clock() - last) < PROMPT_COOLDOWN then return false end

        local parent = prompt.Parent
        local targetPos
        if parent and parent:IsA("BasePart") then
            targetPos = parent.Position
        elseif parent and parent:IsA("Attachment") then
            targetPos = parent.WorldPosition
        else
            targetPos = model:GetPivot().Position
        end

        local maxDist = (prompt.MaxActivationDistance or 10) + PROMPT_BUFFER
        if (root.Position - targetPos).Magnitude > maxDist then return false end
        if type(fireproximityprompt) ~= "function" then return false end

        promptLastFired[prompt] = os.clock()
        local ok = pcall(function() fireproximityprompt(prompt) end)
        return ok
    end

    function PaCfUFnlAczk.unstuck(easel, standCF, look, reason)
        local st = nQKmntwY.paintState or { lastProg = nil, lastProgAt = os.clock(), unstuckCount = 0 }
        nQKmntwY.paintState = st
        st.unstuckCount += 1
        PaCfUFnlAczk.clearAction()

        local _, root, hum = ZbvbFNkRU()
        if root and hum then
            pcall(function()
                root.Anchored = false
                hum.Sit = false
                hum.PlatformStand = false
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = standCF
            end)
        end

        if reason == "start-stalled" and st.unstuckCount >= 2 then
            blockModel(easel, BLOCK_SECONDS_ON_REJECT)
            st.unstuckCount = 0
            PaCfUFnlAczk.advanceEasel()
            return nofXAecPhb()
        end

        if st.unstuckCount >= 4 and nQKmntwY.paintReturnHome then
            st.unstuckCount = 0
            PaCfUFnlAczk.returnHome()
        end
        return nofXAecPhb()
    end

    function PaCfUFnlAczk.sellIfDone(easel)
        local prog = easel:GetAttribute("EaselProgress")
        if type(prog) ~= "number" or prog < 1 then return false end
        nQKmntwY.stage = "Painting done (Auto Sell OFF)"
        PaCfUFnlAczk.wait(0.8)
        PaCfUFnlAczk.advanceEasel()
        return true
    end

    function PaCfUFnlAczk.runCycle()
        nQKmntwY.paintAutoSell = false
        if not nQKmntwY.paintRequest then return false, "Painting system is unavailable." end
        if not nofXAecPhb() then return false, "cancelled" end

        local st = nQKmntwY.paintState or { lastProg = nil, lastProgAt = os.clock(), unstuckCount = 0 }
        nQKmntwY.paintState = st

        local shift = CqSuNCzMfTVV:GetAttribute("JobShift")
        if shift ~= nil and shift ~= "" then
            GMYQcgkEX("ClockOut")
            task.wait(0.5)
        end

        local easel = PaCfUFnlAczk.findEasel()
        if not easel then
            table.clear(blockedUntil)
            easel = PaCfUFnlAczk.findEasel()
            if not easel then return false, "No easel found in PlayerBuilds." end
        end

        local _, root, hum = ZbvbFNkRU()
        if not root or not hum or hum.Health <= 0 then PaCfUFnlAczk.wait(0.5) return true end

        local standCF, _, look = PaCfUFnlAczk.standCFrame(easel)
        if PaCfUFnlAczk.sellIfDone(easel) then return true end

        local phase = tostring(CqSuNCzMfTVV:GetAttribute("SimActionPhase") or "")
        local painter = easel:GetAttribute("EaselPainter")
        if phase == "Painting" or painter == CqSuNCzMfTVV.UserId then
            local deadline = os.clock() + 10
            while nofXAecPhb() and os.clock() < deadline do
                local prog = easel:GetAttribute("EaselProgress")
                if type(prog) == "number" and prog >= 1 then
                    PaCfUFnlAczk.sellIfDone(easel)
                    return true
                end
                task.wait(0.1)
            end
            return true
        end

        pcall(function()
            root.Anchored = false
            hum.Sit = false
            hum.PlatformStand = false
            root.AssemblyLinearVelocity = Vector3.zero
            root.CFrame = standCF
        end)

        pcall(function() nQKmntwY.paintRequest:FireServer(easel, "Paint") end)

        local started = false
        local deadline = os.clock() + 3.5
        while nofXAecPhb() and os.clock() < deadline do
            task.wait(0.1)
            local curPhase = tostring(CqSuNCzMfTVV:GetAttribute("SimActionPhase") or "")
            if curPhase == "Painting" or easel:GetAttribute("EaselPainter") == CqSuNCzMfTVV.UserId then
                started = true
                st.unstuckCount = 0
                break
            end
        end

        if not started then
            trySafeProximityPromptFallback(easel, root)
            task.wait(0.8)
            local curPhase = tostring(CqSuNCzMfTVV:GetAttribute("SimActionPhase") or "")
            if curPhase ~= "Painting" and easel:GetAttribute("EaselPainter") ~= CqSuNCzMfTVV.UserId then
                PaCfUFnlAczk.unstuck(easel, standCF, look, "start-stalled")
            end
        end

        return true
    end

    R.Paint = PaCfUFnlAczk
end]====]

    local OgkZlsBOa,PGimwdVFlOs,aaoCKuWJFnG=1,0,os.clock()+22
    local function WsoISUNRDA()
        while cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_SPLIT_TOKEN==OSTZKwLhIgaP and not fcommLBmUd and os.clock()<aaoCKuWJFnG do
            local DNdxkEFDZmrS=OgkZlsBOa
            if DNdxkEFDZmrS>#bOCxosPuRrTE then break end
            OgkZlsBOa=DNdxkEFDZmrS+1
            local WlljySvt=bOCxosPuRrTE[DNdxkEFDZmrS]
            local yxTneXldnD=FFAzkZMPI.."roburbia_mod_"..WlljySvt..".obf.luau"
            local LuQUIwItgnJx=LPkrcvBMzXdj[yxTneXldnD]
            if type(LuQUIwItgnJx)=="string" and #LuQUIwItgnJx>32 then
                oyAPCwIAg[DNdxkEFDZmrS]=LuQUIwItgnJx
            else
                local WhKGqpTHOeMD,MXbZcJzM=xWqtHuPR(yxTneXldnD,3)
                if not WhKGqpTHOeMD then
                    fcommLBmUd=WlljySvt..": "..ndaLploiVE(MXbZcJzM)
                else
                    LPkrcvBMzXdj[yxTneXldnD]=MXbZcJzM
                    oyAPCwIAg[DNdxkEFDZmrS]=MXbZcJzM
                end
            end
            PGimwdVFlOs=PGimwdVFlOs+1
        end
    end

    for _=1,3 do task.spawn(WsoISUNRDA) end
    while PGimwdVFlOs<#bOCxosPuRrTE and not fcommLBmUd and os.clock()<aaoCKuWJFnG and cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_SPLIT_TOKEN==OSTZKwLhIgaP do
        task.wait(0.05)
    end
    if not fcommLBmUd and PGimwdVFlOs<#bOCxosPuRrTE then
        fcommLBmUd="timeout fetching modules ("..ndaLploiVE(PGimwdVFlOs).."/"..ndaLploiVE(#bOCxosPuRrTE)..")"
    end
end

if cWSEJdhvXJAr.__JUSTIPLAY_ROBURBIA_SPLIT_TOKEN~=OSTZKwLhIgaP then return end
if fcommLBmUd then
    KptlozVReW("Roburbia fetch failed")
    daKiEExnhoLc("Roburbia module fetch failed: "..ndaLploiVE(fcommLBmUd))
end

local zJHAuPaSiXI={}
for DNdxkEFDZmrS,WlljySvt in QkcQKGwQhF(bOCxosPuRrTE) do
    local YFHDKjAnbp,bnDtWkfzbZU=loadstring(oyAPCwIAg[DNdxkEFDZmrS])
    if type(YFHDKjAnbp)~="function" then
        KptlozVReW("Module compile failed")
        daKiEExnhoLc("Roburbia module compile failed ("..WlljySvt.."): "..ndaLploiVE(bnDtWkfzbZU))
    end
    local rFswrpsnWv=YFHDKjAnbp()
    if type(rFswrpsnWv)~="function" then
        KptlozVReW("Module init failed")
        daKiEExnhoLc("Roburbia module init missing ("..WlljySvt..")")
    end
    rFswrpsnWv(zJHAuPaSiXI)
end

local OsRKgQcH=zJHAuPaSiXI.ReplicatedStorage
local PcxwbuiPAawL=zJHAuPaSiXI.player
local OWWpIjeOvy=zJHAuPaSiXI.session
OWWpIjeOvy.paintAutoSell=false

local function jkYKzAcUY()
    local LuQUIwItgnJx=uULqyizn(cWSEJdhvXJAr,"__JUSTIPLAY_UI_ROUTER_MOD")
    if type(LuQUIwItgnJx)=="table" and type(LuQUIwItgnJx.CreateWindow)=="function" then return LuQUIwItgnJx end
    local KOYpbwVnuGc=uULqyizn(cWSEJdhvXJAr,"__JUSTIPLAY_UI_CONFIG")
    local yxTneXldnD=(type(KOYpbwVnuGc)=="table" and type(KOYpbwVnuGc.routerUrl)=="string" and KOYpbwVnuGc.routerUrl) or "https://gitlab.com/hoh0hub/hohohub/-/raw/main/script/justiplay_ui_router.obf.luau"
    local ok,body=xWqtHuPR(yxTneXldnD,3)
    if not ok or type(body)~="string" then daKiEExnhoLc("HttpGet UI Router failed: "..ndaLploiVE(body)) end
    local fn,err=loadstring(body)
    if type(fn)~="function" then daKiEExnhoLc("Compile UI Router failed: "..ndaLploiVE(err)) end
    local mod=fn()
    if type(mod)~="table" or type(mod.CreateWindow)~="function" then daKiEExnhoLc("Invalid UI Router module") end
    cWSEJdhvXJAr.__JUSTIPLAY_UI_ROUTER_MOD=mod
    return mod
end

local okUI, uiErr = pcall(function()
    local router = jkYKzAcUY()
    local win, winErr = router.CreateWindow({
        title = "JUSTIPLAY",
        subtitle = "all canvases + friends (no auto sell)",
        folder = "JUSTIPLAY/Roburbia",
    })
    if not win then daKiEExnhoLc("UI window failed: " .. ndaLploiVE(winErr)) end
    OWWpIjeOvy.window = win
    local paintTab = win:AddTab({ name = "Painting", icon = "palette" })
    paintTab:AddToggle({
        name = "Auto Paint (Own + Friends)",
        description = "Cycle easels across PlayerBuilds; fallback ProximityPrompt; Auto Sell OFF.",
        value = false,
        forgetState = true,
        callback = function(v)
            OWWpIjeOvy.paintAutoSell = false
            zJHAuPaSiXI.Paint.setEnabled(v == true)
        end,
    })
end)

-- GUI Fallback Mandiri: selalu tampil sebagai cadangan tombol Start/Stop jika UI Router gagal
if not okUI then
    warn("[Roburbia AutoPaint] UI Router gagal, menampilkan GUI fallback:", uiErr)
    task.spawn(function()
        local Players = game:GetService("Players")
        local lp = Players.LocalPlayer
        local pg = lp and lp:WaitForChild("PlayerGui", 10)
        if not pg then return end

        local old = pg:FindFirstChild("RoburbiaFallbackGui")
        if old then old:Destroy() end

        local gui = Instance.new("ScreenGui")
        gui.Name = "RoburbiaFallbackGui"
        gui.ResetOnSpawn = false
        gui.Parent = pg

        local frame = Instance.new("Frame")
        frame.Size = UDim2.fromOffset(220, 88)
        frame.Position = UDim2.fromScale(0.02, 0.45)
        frame.BackgroundColor3 = Color3.fromRGB(25, 28, 34)
        frame.BorderSizePixel = 0
        frame.Parent = gui

        local title = Instance.new("TextLabel")
        title.Size = UDim2.fromOffset(204, 22)
        title.Position = UDim2.fromOffset(8, 6)
        title.BackgroundTransparency = 1
        title.TextColor3 = Color3.fromRGB(240, 244, 248)
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Font = Enum.Font.GothamBold
        title.TextSize = 13
        title.Text = "Auto Paint (Own + Friend)"
        title.Parent = frame

        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.fromOffset(204, 30)
        toggleBtn.Position = UDim2.fromOffset(8, 32)
        toggleBtn.BackgroundColor3 = Color3.fromRGB(45, 110, 210)
        toggleBtn.TextColor3 = Color3.new(1, 1, 1)
        toggleBtn.Font = Enum.Font.GothamBold
        toggleBtn.TextSize = 13
        toggleBtn.Text = "START (AutoSell OFF)"
        toggleBtn.Parent = frame

        local statusLbl = Instance.new("TextLabel")
        statusLbl.Size = UDim2.fromOffset(204, 16)
        statusLbl.Position = UDim2.fromOffset(8, 66)
        statusLbl.BackgroundTransparency = 1
        statusLbl.TextColor3 = Color3.fromRGB(180, 190, 200)
        statusLbl.TextXAlignment = Enum.TextXAlignment.Left
        statusLbl.Font = Enum.Font.Gotham
        statusLbl.TextSize = 11
        statusLbl.Text = "Status: Idle"
        statusLbl.Parent = frame

        local running = false
        toggleBtn.MouseButton1Click:Connect(function()
            running = not running
            OWWpIjeOvy.paintAutoSell = false
            pcall(function() zJHAuPaSiXI.Paint.setEnabled(running) end)
            toggleBtn.Text = running and "STOP (AutoSell OFF)" or "START (AutoSell OFF)"
            statusLbl.Text = running and "Status: Running" or "Status: Stopped"
        end)
    end)
end
