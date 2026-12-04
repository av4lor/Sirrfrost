local FHK = {}
FHK.SCRIPT_URL = "https://raw.githubusercontent.com/av4lor/FrostHopv2/refs/heads/main/Sirrfrost"
FHK.UI_NAME = "FrostHop"
FHK.VERSION = "v2.0"
local genv = (getgenv and getgenv()) or _G
if genv.__FROSTHOP and genv.__FROSTHOP.shutdown then
pcall(genv.__FROSTHOP.shutdown)
end
if genv.__BSSHOPPER then
warn("[FrostHop] the old BSS Hopper build is still running; it is NOT shut down by FrostHop. Two hoppers will fight over teleports.")
end
if game.PlaceId ~= 0 and game.PlaceId ~= 1537690962 then return end
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer
while not lp do task.wait() lp = Players.LocalPlayer end
FHK.httpRequest = request or http_request or (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request)
FHK.queueTp = queue_on_teleport or (syn and syn.queue_on_teleport) or queueonteleport
FHK.canFile = (writefile and readfile and isfile and isfolder and makefolder) and true or false
FHK.FOLDER = "FrostHop"
FHK.OLD_FOLDER = "BSSHopper"
if FHK.canFile and not isfolder(FHK.FOLDER) then pcall(makefolder, FHK.FOLDER) end
FHK.CFG_FILE = FHK.FOLDER .. "/config_" .. lp.UserId .. ".json"
FHK.SEEN_FILE = FHK.FOLDER .. "/seen_" .. lp.UserId .. ".json"
FHK.REW_FILE = FHK.FOLDER .. "/rewards_" .. lp.UserId .. ".json"
FHK.AUTOLOAD_OFF = FHK.FOLDER .. "/autoload_off.txt"
FHK.autoQueued = false

FHK.queueAuto = function()
if FHK.autoQueued or FHK.SCRIPT_URL == "" or not FHK.queueTp then return end
FHK.autoQueued = true
local waitLoad = (FHK.cfgRef and not FHK.cfgRef.roleMain) and "if not game:IsLoaded() then game.Loaded:Wait() end " or ""
pcall(FHK.queueTp, "if isfile and isfile(\"" .. FHK.AUTOLOAD_OFF .. "\") then return end " .. waitLoad .. "loadstring(game:HttpGet(\"" .. FHK.SCRIPT_URL .. "\"))()")
end
FHK.setAutoLoadFlag = function(on)
if not FHK.canFile then return end
if on then
pcall(function() if isfile(FHK.AUTOLOAD_OFF) then delfile(FHK.AUTOLOAD_OFF) end end)
else
pcall(writefile, FHK.AUTOLOAD_OFF, "off")
end
end
FHK.OLD_CFG_FILE = FHK.OLD_FOLDER .. "/config_" .. lp.UserId .. ".json"
FHK.OLD_SEEN_FILE = FHK.OLD_FOLDER .. "/seen_" .. lp.UserId .. ".json"
FHK.OLD_REW_FILE = FHK.OLD_FOLDER .. "/rewards_" .. lp.UserId .. ".json"
FHK.readPath = function(new, old)
if not FHK.canFile then return nil end
if isfile(new) then return new end
if isfile(old) then return old end
return nil
end
local cfg = {
enabled = false,
tab = "Main",
collapsed = false,
win = { x = -1, y = -1 },
sq = { x = -1, y = -1 },
hopVic = true,
onlyGifted = false,
minLvl = 1,
maxLvl = 12,
skipOldVic = true,
hopSprouts = true,
lootWait = 20,
sproutPattern = "sprout",
skipSticker = true,
skipBasicSprouts = false,
spBasic = true,
spRare = true,
spEpic = true,
spLegendary = true,
spGummy = true,
spMoon = true,
spSupreme = true,
hopBosses = false,
hopTunnel = true,
hopKing = true,
bossWait = 15,
hopMondo = false,
mondoWait = 20,
roleMain = false,
roleAlt = false,
autoLoad = true,
altKeepHopping = true,
roomKey = "",
myKey = "",
relayUrl = "",
mainName = "",
altNames = { "" },
hopWindy = false,
windyMin = 1,
windyMax = 25,
windyWait = 20,
tokenGap = 0.022,
windyRespawn = 120,
followJob = "",
followAt = 0,
loadStuck = 20,
forceHop = 2,
dontHop = false,
checkTime = 5,
seenMins = 5,
maxPlayers = 6,
maxPing = 0,
maxStay = 900,
hideKey = "RightShift",
bgSnow = true,
fpsHideBees = false,
fpsDestroyTextures = false,
fpsDestroyDecor = false,
fpsBoost = false,
fpsHidePlayers = false,
fpsHideTokens = false,
fpsHideMarks = true,
fpsHideEffects = true,
farmOn = true,
autoClaimHive = true,
walkSpeed = 50,
walkSpeedOn = true,
farmTokens = true,
walkRadius = 35,
tokenWalkSpeed = 75,
mobDodge = true,
mobDodgeRange = 15,
tweenSpeed = 40,
lootTweenSpeed = 200,
rareTweenSpeed = 400,
allOnV1 = false,
speedV2 = false,
bannedTex = "",
customRareTex = "",
popups = true,
rareOn = true,
rareOpen = false,
damageTokens = true,
rareRedExtract = true, rareBlueExtract = true, rareOil = true, rareEnzymes = true, rareGlue = true, rareGlitter = true,
rareStarJelly = true, rareMagicBean = true, rarePurplePotion = true, rareSuperSmoothie = true, rareAtomicTreat = true,
rareSilverEgg = true, rareGoldEgg = true, rareDiamondEgg = true, rareGiftedSilverEgg = true, rareGiftedGoldEgg = true,
rareGiftedDiamondEgg = true, rareStarEgg = true, rareMythicEgg = true, rareGiftedMythicEgg = true, rareChooseAMythicEgg = true,
rareTicket = true, rareTropicalDrink = true, rareSmoothDice = true, rareLoadedDice = true,
rareMoonCharm = true, rareBlueberry = true, rareStrawberry = true, rarePineapple = true, rareSunflowerSeed = true,
rareRoboPass = true, rareVoucher = true, rareSoftWax = true, rareHardWax = true, rareCausticWax = true, rareSwirledWax = true,
sproutSprinklers = true,
sproutSwing = true,
sprinklerCount = 1,
sprinklerTier = 0,
sprinklerName = "Sprinkler Builder",
gatherWait = 8,
killKing = false,
killTunnel = false,
babyLove = true,
babyLoveId = "1472256444",
autoPlanters = false,
planterMethod = "Nectar",
planterPreset = "Custom",
harvestAtPct = true,
harvestAt = 100,
harvestAfterTime = false,
harvestHours = 1,
nectarComforting = true, nectarComfortingPri = 1, nectarComfortingMin = 18, nectarHrsComforting = 0, nectarAtComforting = 0,
nectarMotivating = true, nectarMotivatingPri = 2, nectarMotivatingMin = 18, nectarHrsMotivating = 0, nectarAtMotivating = 0,
nectarSatisfying = true, nectarSatisfyingPri = 3, nectarSatisfyingMin = 12, nectarHrsSatisfying = 0, nectarAtSatisfying = 0,
nectarRefreshing = true, nectarRefreshingPri = 2, nectarRefreshingMin = 12, nectarHrsRefreshing = 0, nectarAtRefreshing = 0,
nectarInvigorating = false, nectarInvigoratingPri = 5, nectarInvigoratingMin = 16, nectarHrsInvigorating = 0, nectarAtInvigorating = 0,
planterCycle = 1,
fieldCycle = 1,
planterTimes = {},
planterNA = {},
skipDeterior = true,
deterRecoverH = 24,
fieldPlanted = {},
plantV3 = false,
session = { secs = 0, alive = 0, vics = 0, gifted = 0, sprouts = 0, windy = 0, mondo = 0, bosses = 0, hops = 0, windyKills = 0, kills = 0, tokens = 0, planters = 0 },
stats = { vics = 0, sprouts = 0, windy = 0, mondo = 0, bosses = 0, hops = 0, windyKills = 0, kills = 0, altJoins = 0 },
}

do
local PLANTER_DATA = {
{ name = "Paper", hours = 1, once = true, all = 0.75 },
{ name = "Ticket", hours = 2, once = true, all = 2 },
{ name = "Sticker", hours = 3, once = true, all = 2 },
{ name = "Festive", hours = 4, once = true, all = 3 },
{ name = "Plastic", hours = 2 },
{ name = "Candy", hours = 4, nectar = { Motivating = 1.2 } },
{ name = "Red Clay", hours = 6, fav = "Red", nectar = { Satisfying = 1.2, Invigorating = 1.2 } },
{ name = "Blue Clay", hours = 6, fav = "Blue", nectar = { Refreshing = 1.2, Comforting = 1.2 } },
{ name = "Tacky", hours = 8, fav = "Start", nectar = { Satisfying = 1.25, Comforting = 1.25 } },
{ name = "Pesticide", hours = 10, fav = "Start", nectar = { Satisfying = 1.3, Motivating = 1.3 } },
{ name = "Heat-Treated", hours = 12, fav = "Red", nectar = { Invigorating = 1.4, Motivating = 1.4 } },
{ name = "Hydroponic", hours = 12, fav = "Blue", nectar = { Refreshing = 1.4, Comforting = 1.4 } },
{ name = "Petal", hours = 14, fav = "White", nectar = { Satisfying = 1.5, Comforting = 1.5 } },
{ name = "Planter of Plenty", hours = 16, all = 1.5 },
}
local FIELD_DATA = {
{ name = "Sunflower Field", color = "White", nectar = "Satisfying", start = true },
{ name = "Dandelion Field", color = "White", nectar = "Comforting", start = true },
{ name = "Mushroom Field", color = "Red", nectar = "Motivating", start = true },
{ name = "Blue Flower Field", color = "Blue", nectar = "Refreshing", start = true },
{ name = "Clover Field", color = "White", nectar = "Invigorating", start = true },
{ name = "Spider Field", color = "White", nectar = "Motivating" },
{ name = "Bamboo Field", color = "Blue", nectar = "Comforting" },
{ name = "Strawberry Field", color = "Red", nectar = "Refreshing" },
{ name = "Pumpkin Patch", color = "White", nectar = "Satisfying" },
{ name = "Cactus Field", color = "White", nectar = "Invigorating" },
{ name = "Pine Tree Forest", color = "Blue", nectar = "Comforting" },
{ name = "Rose Field", color = "Red", nectar = "Motivating" },
{ name = "Mountain Top Field", color = "Red", color2 = "Blue", nectar = "Invigorating" },
{ name = "Pepper Patch", color = "Red", nectar = "Invigorating" },
{ name = "Coconut Field", color = "White", nectar = "Refreshing" },
{ name = "Pineapple Patch", color = "White", nectar = "Satisfying" },
{ name = "Stump Field", color = "Blue", nectar = "Motivating" },
}
genv.__FH_PD = { planters = PLANTER_DATA, fields = FIELD_DATA }
for _, P in ipairs(PLANTER_DATA) do cfg["plAllow" .. (string.gsub(P.name, "[^%w]", ""))] = not P.once end
for _, f in ipairs(FIELD_DATA) do cfg["fldAllow" .. (string.gsub(f.name, "[^%w]", ""))] = true end
end
FHK.loadCfg = function()
local path = FHK.readPath(FHK.CFG_FILE, FHK.OLD_CFG_FILE)
if not path then return end
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
if not (ok and type(data) == "table") then return end
for k, v in pairs(data) do
if cfg[k] ~= nil and type(cfg[k]) == type(v) then
if k == "altNames" then
local list = {}
for i = 1, 6 do
if type(v[i]) ~= "string" then break end
list[#list + 1] = string.sub(v[i], 1, 24)
end
if #list > 0 then cfg.altNames = list end
elseif k == "planterTimes" or k == "planterNA" then
local t = {}
for sk, sv in pairs(v) do
if type(sk) == "string" and type(sv) == "number" then t[sk] = sv end
end
cfg[k] = t
elseif type(v) == "table" then
for sk, sv in pairs(v) do
if type(cfg[k][sk]) == type(sv) then cfg[k][sk] = sv end
end
else
cfg[k] = v
end
end
end
end
FHK.loadCfg()

if not cfg.plantV3 then
cfg.harvestAfterTime = false
cfg.harvestAtPct = true
cfg.planterPreset = "Custom"
cfg.plantV3 = true
end
if cfg.planterMethod ~= "Manual" and cfg.planterMethod ~= "Nectar" and cfg.planterMethod ~= "Cycles" then cfg.planterMethod = "Nectar" end
cfg.checkTime = math.clamp(math.floor(tonumber(cfg.checkTime) or 5), 1, 60)

if not cfg.speedV2 then cfg.rareTweenSpeed = 400 cfg.speedV2 = true end
cfg.rareTweenSpeed = math.clamp(tonumber(cfg.rareTweenSpeed) or 400, 30, 400)

cfg.mobDodgeRange, cfg.tweenSpeed, cfg.lootTweenSpeed, cfg.rareTweenSpeed, cfg.walkRadius = 15, 40, 200, 400, 35
cfg.walkSpeed = math.clamp(tonumber(cfg.walkSpeed) or 50, 16, 90)
cfg.tokenGap = 0.022
if not cfg.allOnV1 then
for k in pairs(cfg) do
if string.find(k, "^rare%u") then cfg[k] = true end
end
cfg.rareOn, cfg.damageTokens, cfg.farmTokens, cfg.babyLove = true, true, true, true
cfg.allOnV1 = true
end
if tostring(cfg.babyLoveId or "") == "" then cfg.babyLoveId = "1472256444" end
if not cfg.loadStuckV2 then cfg.loadStuck = 40 cfg.loadStuckV2 = true end



local LEAN = cfg.roleAlt == true
FHK.LEAN = LEAN
FHK.SESSION_GRACE = 240
local shuttingDown = false
FHK.sessionTick = function()
cfg.session.alive = os.time()
end


task.spawn(function()
while not shuttingDown do
task.wait(1)
if cfg.enabled and game.JobId ~= "" then
cfg.session.secs = (tonumber(cfg.session.secs) or 0) + 1
end
end
end)
local function saveCfg()
if not FHK.canFile then return end
FHK.sessionTick()
pcall(writefile, FHK.CFG_FILE, HttpService:JSONEncode(cfg))
end
FHK.sessionTick()
saveCfg()
task.spawn(function()
local n = 0
while not shuttingDown do
task.wait(1)
if shuttingDown then break end
n = n + 1
if n % 5 == 0 then saveCfg() else FHK.sessionTick() end
end
end)
task.spawn(function()
local GS = game:GetService("GuiService")
local BSS_PLACE = 1537690962
local t0, errSince = os.clock(), nil
local earlyTried = {}
local function earlyFollow()
if not (cfg.roleMain and FHK.canFile and listfiles) then return end
local okL, files = pcall(listfiles, FHK.FOLDER)
if not okL or type(files) ~= "table" then return end
local joined = {}
local jp = FHK.FOLDER .. "/joined_" .. lp.UserId .. ".json"
if isfile(jp) then
local okJ, jd = pcall(function() return HttpService:JSONDecode(readfile(jp)) end)
if okJ and type(jd) == "table" then joined = jd end
end
local roomKey = string.lower((string.gsub(tostring(cfg.roomKey or ""), "[^%w]", "")))
local seenNow = {}
do local okS, sd = pcall(function() local sp = FHK.readPath(FHK.SEEN_FILE, FHK.OLD_SEEN_FILE) return sp and HttpService:JSONDecode(readfile(sp)) end)
if okS and type(sd) == "table" then seenNow = sd end end
local noRejoinSec = math.max(tonumber(cfg.seenMins) or 5, 5) * 60
local now, best = os.time(), nil
for _, fp in ipairs(files) do
local p = string.gsub(tostring(fp), "\\", "/")
local nm = string.match(p, "(lf_[%w_]+)%.json$")
if nm and (#roomKey < 6 or string.find(nm, "lf_" .. roomKey .. "_", 1, true)) then
local okR, d = pcall(function() return HttpService:JSONDecode(readfile(fp)) end)
if okR and type(d) == "table" then
for _, f in pairs(d) do
if type(f) == "table" and type(f.job) == "string" and type(f.ts) == "number" and tonumber(f.place) == BSS_PLACE
and now - f.ts <= 90 and f.job ~= game.JobId and not (type(joined[f.job]) == "number" and now - joined[f.job] < noRejoinSec)
and not (type(seenNow[f.job]) == "number" and now - seenNow[f.job] < noRejoinSec and seenNow[f.job] >= f.ts)
and (not earlyTried[f.job] or os.clock() - earlyTried[f.job] >= 6) then
if not best or f.ts > best.ts then best = f end
end
end
end
end
end
if best and not (cfg.followJob == best.job and os.time() - (tonumber(cfg.followAt) or 0) < 8) then
earlyTried[best.job] = os.clock()
cfg.followJob, cfg.followAt = best.job, os.time()
pcall(TeleportService.TeleportCancel, TeleportService)
task.wait(0.15)
pcall(TeleportService.TeleportToPlaceInstance, TeleportService, BSS_PLACE, best.job, lp)
end
end
local function loadingError()
local ok, m = pcall(function() return GS:GetErrorMessage() end)
if ok and type(m) == "string" and m ~= "" then return m end
local ok2, up = pcall(function()
local ov = game:GetService("CoreGui").RobloxPromptGui.promptOverlay
for _, c in ipairs(ov:GetChildren()) do
if c.Name == "ErrorPrompt" and c:IsA("GuiObject") and c.Visible then
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible and d.Name ~= "ErrorTitle" and #string.gsub(tostring(d.Text), "%s", "") > 3 then
return d.Text
end
end
end
end
end)
if ok2 and up then return up end
local ok3, b = pcall(function()
local pg = lp:FindFirstChildOfClass("PlayerGui")
if not pg then return nil end
for _, g in ipairs(pg:GetChildren()) do
if g:IsA("ScreenGui") and g.Enabled and string.find(string.lower(g.Name), "load") then
for _, d in ipairs(g:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible then
local tx = string.lower(d.Text)
if string.find(tx, "error") or string.find(tx, "failed") or string.find(tx, "disconnect") or string.find(tx, "could not") then
return d.Text
end
end
end
end
end
end)
if ok3 and b then return b end
return nil
end
while not shuttingDown do
task.wait(1)
local ready = game:IsLoaded() and workspace:FindFirstChild("Monsters") and workspace:FindFirstChild("FlowerZones")
and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
if ready then return end
if not cfg.enabled then
t0, errSince = os.clock(), nil
else
if os.clock() - t0 >= 1.5 then pcall(earlyFollow) end
if loadingError() then errSince = errSince or os.clock() else errSince = nil end
local stuckFor = tonumber(cfg.loadStuck) or 20
local isStuck = stuckFor > 0 and os.clock() - t0 > stuckFor
if (errSince and os.clock() - errSince >= 2) or isStuck then
errSince, t0 = nil, os.clock()
pcall(TeleportService.TeleportCancel, TeleportService)
task.wait(0.2)
if cfg.followJob ~= "" and os.time() - (tonumber(cfg.followAt) or 0) < 180 then
pcall(TeleportService.TeleportToPlaceInstance, TeleportService, BSS_PLACE, cfg.followJob, lp)
else
pcall(TeleportService.Teleport, TeleportService, BSS_PLACE, lp)
end
end
end
end
end)
if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId ~= 1537690962 then
shuttingDown = true
return
end
local seen = {}
FHK.saveSeen = function()
if not FHK.canFile then return end
local now = os.time()
for id, t in pairs(seen) do
if now - t > 7200 then seen[id] = nil end
end
pcall(writefile, FHK.SEEN_FILE, HttpService:JSONEncode(seen))
end
FHK.seenPath = FHK.readPath(FHK.SEEN_FILE, FHK.OLD_SEEN_FILE)
if FHK.seenPath then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(FHK.seenPath)) end)
if ok and type(data) == "table" then seen = data end
end
FHK.markSeen = function(id) seen[id] = os.time() FHK.saveSeen() end
FHK.isSeen = function(id)
local t = seen[id]
return t ~= nil and (os.time() - t) < (math.max(tonumber(cfg.seenMins) or 5, 5) * 60)
end
FHK.seenAt = function(id) return seen[id] end
FHK.markSeen(game.JobId)
local statusText = "Stopped"
FHK.statusLabels = {}
FHK.hopWords = { "Hopping", "Hop took", "Finding a server", "Server hopping", "Rate limited", "Teleport failed", "No server", "Data still saving", "Rejoining", "Connection problem", "Joining", "Alt find" }
local function setStatus(t)
if FHK.hopShow then t = "Hopping server"
else
for _, w in ipairs(FHK.hopWords) do
if string.sub(tostring(t), 1, #w) == w then t = "Hopping server" break end
end
end
statusText = t
for _, l in ipairs(FHK.statusLabels) do l.Text = t end
end
FHK.sendHook = function() end
FHK.nearestField = function(pos)
local fz = workspace:FindFirstChild("FlowerZones")
if not fz then return "?" end
local best, bestDist
for _, p in ipairs(fz:GetChildren()) do
if p:IsA("BasePart") then
local rel = p.CFrame:PointToObjectSpace(pos)
local dx = math.max(math.abs(rel.X) - p.Size.X / 2, 0)
local dz = math.max(math.abs(rel.Z) - p.Size.Z / 2, 0)
local d = math.sqrt(dx * dx + dz * dz)
if not bestDist or d < bestDist then
bestDist = d
best = p
end
end
end
return best and best.Name or "?"
end
genv.__FH_dead = function(m)
if not m or not m.Parent then return true end
local h = m:FindFirstChildOfClass("Humanoid")
if h and h.Health <= 0 then return true end
return false
end
FHK.monsterField = function(m)
local hrp = m:FindFirstChild("HumanoidRootPart")
if hrp then
local ok, name = pcall(FHK.nearestField, hrp.Position)
if ok then return name end
end
return "?"
end
FHK.levelInfo = function(m)
local lv = m:FindFirstChild("Level")
if lv and tonumber(lv.Value) then return tonumber(lv.Value), "Level value" end
local d = tonumber(string.match(m.Name, "%d+"))
if d then return d, "from name" end
return 0, "NO LEVEL FOUND"
end
FHK.monsterAge = function(m)
local age = m:GetAttribute("Age")
if type(age) == "number" and age > 0 then return os.time() - age end
return nil
end
FHK.vicCheck = function(m)
local gifted = string.find(m.Name, "Gifted") ~= nil
local lvl, src = FHK.levelInfo(m)
local age = FHK.monsterAge(m)
local info = { lvl = lvl, src = src, gifted = gifted, field = FHK.monsterField(m), age = age,
certain = (src ~= "NO LEVEL FOUND") or gifted or cfg.onlyGifted }
if cfg.onlyGifted then
if not gifted then return false, "only-gifted is on", info end
elseif not gifted then
if lvl < cfg.minLvl or lvl > cfg.maxLvl then
return false, "level " .. lvl .. " is outside " .. cfg.minLvl .. "-" .. cfg.maxLvl, info
end
end
if cfg.skipOldVic and age and age >= 270 then
return false, "too old (" .. age .. "s)", info
end
return true, "ok", info
end
FHK.findVic = function()
local monsters = workspace:FindFirstChild("Monsters")
if not monsters then return nil end
local bad
for _, m in ipairs(monsters:GetChildren()) do
if string.find(m.Name, "Vicious Bee") and not genv.__FH_dead(m) then
local ok, why, info = FHK.vicCheck(m)
info.ok, info.why = ok, why
if ok then return info end
bad = bad or info
end
end
return bad
end
FHK.windyCheck = function(m)
local lvl, src = FHK.levelInfo(m)
local info = { lvl = lvl, src = src, gifted = false, field = FHK.monsterField(m), age = FHK.monsterAge(m),
certain = (src ~= "NO LEVEL FOUND") }
if lvl < cfg.windyMin or lvl > cfg.windyMax then
return false, "level " .. lvl .. " is outside " .. cfg.windyMin .. "-" .. cfg.windyMax, info
end
return true, "ok", info
end
FHK.findWindy = function()
local monsters = workspace:FindFirstChild("Monsters")
if not monsters then return nil end
local bad
for _, m in ipairs(monsters:GetChildren()) do
if string.find(string.lower(m.Name), "windy", 1, true) and not genv.__FH_dead(m) then
local ok, why, info = FHK.windyCheck(m)
info.ok, info.why = ok, why
if ok then return info end
bad = bad or info
end
end
return bad
end
local BOSS, PLT = {}, {}
if not LEAN then 
function BOSS.minute() return os.date("!*t", os.time()).min end
function BOSS.window() return BOSS.minute() < 15 end
function BOSS.onlyMondo() return cfg.hopMondo and not (cfg.hopVic or cfg.hopWindy or cfg.hopSprouts or cfg.hopBosses) end
function BOSS.untilText()
local t = os.date("!*t", os.time())
if t.min < 15 then return "open, " .. (14 - t.min) .. "m " .. (60 - t.sec) .. "s left" end
return "opens in " .. (59 - t.min) .. "m " .. (60 - t.sec) .. "s"
end
function BOSS.check(m)
local lvl, src = FHK.levelInfo(m)
return true, "ok", { lvl = lvl, src = src, gifted = false, field = FHK.monsterField(m), age = FHK.monsterAge(m), certain = true }
end
function BOSS.find()
local monsters = workspace:FindFirstChild("Monsters")
if not monsters then return nil end
for _, m in ipairs(monsters:GetChildren()) do
if string.find(string.lower(m.Name), "mondo", 1, true) and not genv.__FH_dead(m) then
local _, _, info = BOSS.check(m)
info.ok = true
return info
end
end
return nil
end
BOSS.LIST = {
{ key = "tunnel", cfgKey = "hopTunnel", label = "Tunnel Bear", words = { "tunnel bear" }, spawnWords = { "tunnel bear" }, looseWords = { "tunnel" } },
{ key = "king", cfgKey = "hopKing", label = "King Beetle", words = { "king beetle" }, spawnWords = { "king beetle" } },
}
local spCache, spAt, spFallbackAt = {}, {}, {}
local function squash(s) return (string.gsub(string.lower(tostring(s)), "[%s_%-]", "")) end
local function hasWord(name, words)
local n = squash(name)
for _, w in ipairs(words) do if string.find(n, squash(w), 1, true) then return true end end
return false
end
function BOSS.spawner(b)
local c = spCache[b.key]
if c and c.Parent then return c end
local now = os.clock()
if spAt[b.key] and now - spAt[b.key] < 10 then return nil end
spAt[b.key] = now
local root = workspace:FindFirstChild("MonsterSpawners")
if root then
for _, ch in ipairs(root:GetChildren()) do
if hasWord(ch.Name, b.spawnWords) then spCache[b.key] = ch return ch end
end
if b.looseWords then
for _, ch in ipairs(root:GetChildren()) do
if hasWord(ch.Name, b.looseWords) then spCache[b.key] = ch return ch end
end
end
end
if not spFallbackAt[b.key] or now - spFallbackAt[b.key] > 180 then
spFallbackAt[b.key] = now
for _, d in ipairs(workspace:GetDescendants()) do
if (d:IsA("Model") or d:IsA("BasePart")) and hasWord(d.Name, b.spawnWords) and d:FindFirstChildWhichIsA("TextLabel", true) then
spCache[b.key] = d
return d
end
end
end
return nil
end
local altCache, altAt = {}, {}
function BOSS.altLabels(b)
local now = os.clock()
if altAt[b.key] and now - altAt[b.key] < 120 then
local out = {}
for _, l in ipairs(altCache[b.key] or {}) do if l.Parent then out[#out + 1] = l end end
altCache[b.key] = out
return out
end
altAt[b.key] = now
local out = {}
local monsters = workspace:FindFirstChild("Monsters")
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("TextLabel") and not (monsters and d:IsDescendantOf(monsters)) then
local p = d.Parent
while p and p ~= workspace do
if hasWord(p.Name, b.spawnWords) then out[#out + 1] = d break end
p = p.Parent
end
end
end
altCache[b.key] = out
return out
end
local function parseTime(s)
local h, m, sec = string.match(s, "(%d+):(%d+):(%d+)")
if h then return tonumber(h) * 3600 + tonumber(m) * 60 + tonumber(sec) end
m, sec = string.match(s, "(%d+):(%d+)")
if m then return tonumber(m) * 60 + tonumber(sec) end
local total, found = 0, false
local mult = { d = 86400, h = 3600, m = 60, s = 1 }
for n, u in string.gmatch(string.lower(s), "(%d+)%s*([dhms])") do
found = true
total = total + tonumber(n) * mult[u]
end
if found then return total end
return nil
end
function BOSS.timerRaw(b)
local inst = BOSS.spawner(b)
local pool = {}
if inst then
for _, d in ipairs(inst:GetDescendants()) do
if d:IsA("TextLabel") then pool[#pool + 1] = d end
end
end
if #pool == 0 then pool = BOSS.altLabels(b) end
if #pool == 0 then return nil, "unknown", nil end
local anyLabel = false
local seenText
for _, d in ipairs(pool) do
do
anyLabel = true
local vis = d.Visible
local g = d:FindFirstAncestorWhichIsA("LayerCollector")
if g and g.Enabled == false then vis = false end
local txt = tostring(d.Text)
if vis and string.gsub(txt, "%s", "") ~= "" then
local secs = parseTime(txt)
if secs then return secs, "cooldown", txt end
seenText = seenText or txt
end
end
end
if not anyLabel then return nil, "unknown", nil end
return nil, "ready", seenText
end
local tmCache = {}
function BOSS.timer(b)
local c = tmCache[b.key]
local now = os.clock()
if c and now - c.at < 1 then return c[1], c[2], c[3] end
local a, st, tx = BOSS.timerRaw(b)
tmCache[b.key] = { a, st, tx, at = now }
return a, st, tx
end
function BOSS.alive(b)
local monsters = workspace:FindFirstChild("Monsters")
if not monsters then return nil end
for _, m in ipairs(monsters:GetChildren()) do
if hasWord(m.Name, b.words) and not genv.__FH_dead(m) then return m end
end
return nil
end



BOSS.armed = {}
BOSS.owner = setmetatable({}, { __mode = "k" })
BOSS.OWNER_KEYS = { "Owner", "OwnerName", "OwnerId", "OwnerUserId", "SpawnedBy", "Summoner", "PlayerName", "Player", "UserId" }
function BOSS.arm(b) BOSS.armed[b.key] = os.clock() end
function BOSS.ownerSays(m)
local mine = { string.lower(lp.Name), string.lower(lp.DisplayName), tostring(lp.UserId) }
local function check(v)
if v == nil or type(v) == "boolean" then return nil end
if typeof(v) == "Instance" then v = v.Name end
local x = string.lower(tostring(v))
if x == "" or x == "nil" or x == "0" then return nil end
for _, n in ipairs(mine) do if x == n then return true end end
return false
end
for _, k in ipairs(BOSS.OWNER_KEYS) do
local r = check(m:GetAttribute(k))
if r ~= nil then return r end
local ch = m:FindFirstChild(k)
if ch and (ch:IsA("StringValue") or ch:IsA("IntValue") or ch:IsA("NumberValue") or ch:IsA("ObjectValue")) then
r = check(ch.Value)
if r ~= nil then return r end
end
end
return nil
end
function BOSS.mine(b, m)
local c = BOSS.owner[m]
if c ~= nil then return c end
local says = BOSS.ownerSays(m)
local res = says
if res == nil then
local t = BOSS.armed[b.key]
res = t ~= nil and os.clock() - t < 12
if res then
local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
local c2 = lp.Character
local h = c2 and c2:FindFirstChild("HumanoidRootPart")
if r and h and (r.Position - h.Position).Magnitude > 250 then res = false end
end
end

if says ~= nil or res then BOSS.owner[m] = res end
return res
end

function BOSS.aliveMine(b)
local m = BOSS.alive(b)
if m and BOSS.mine(b, m) then return m end
return nil
end
local function fmtLeft(s)
s = math.max(0, math.floor(s))
local h, m, sec = math.floor(s / 3600), math.floor(s % 3600 / 60), s % 60
if h > 0 then return h .. "h " .. m .. "m " .. sec .. "s" end
if m > 0 then return m .. "m " .. sec .. "s" end
return sec .. "s"
end
function BOSS.statusText(b)
if not cfg[b.cfgKey] then return "Off" end
local am = BOSS.alive(b)
if am then return BOSS.mine(b, am) and "Alive" or "Alive (not yours)" end
local secs, state = BOSS.timer(b)
if state == "ready" then return "Can spawn now" end
if state == "cooldown" then return "Can spawn in " .. fmtLeft(secs) end
return "Timer not found"
end
function BOSS.findBoss()
if not cfg.hopBosses then return nil end
for _, b in ipairs(BOSS.LIST) do
if cfg[b.cfgKey] then
if BOSS.aliveMine(b) then return { name = b.label, alive = true } end
if not BOSS.alive(b) then
local _, state = BOSS.timer(b)
if state == "ready" then return { name = b.label, alive = false } end
end
end
end
return nil
end
function BOSS.report()
local lines = {}
for _, b in ipairs(BOSS.LIST) do
local inst = BOSS.spawner(b)
local secs, state, txt = BOSS.timer(b)
lines[#lines + 1] = b.label .. ": " .. (inst and inst.Name or "spawner not found") .. " | " .. state
.. ((state == "unknown" and inst) and " (no text label found)" or "")
.. (txt and (" '" .. string.sub(txt, 1, 24) .. "'") or "") .. (BOSS.alive(b) and " | ALIVE" or "")
end
return table.concat(lines, "\n")
end
end
if LEAN then 
BOSS.window = function() return false end
BOSS.onlyMondo = function() return false end
BOSS.untilText = function() return "-" end
BOSS.find = function() return nil end
BOSS.findBoss = function() return nil end
end
if not LEAN then 
local GROW_WORDS = { "growth", "percent", "progress", "grown" }
local function hasWord(name)
local n = string.lower(name)
for _, w in ipairs(GROW_WORDS) do if string.find(n, w, 1, true) then return true end end
return false
end
local function isMine(v)
if typeof(v) == "Instance" then return v == lp end
if type(v) == "number" then return v == lp.UserId end
if type(v) == "string" then
local x = string.lower(v)
return x == string.lower(lp.Name) or x == string.lower(lp.DisplayName) or x == tostring(lp.UserId)
end
return false
end
local OWNER_KEYS = { "Owner", "OwnerId", "OwnerUserId", "OwnerName", "Player", "Placer", "UserId", "PlayerName" }
local function ownerOf(m, root)
local sawOwner = false
local node = m
while node and node ~= root do
for _, key in ipairs(OWNER_KEYS) do
local a = node:GetAttribute(key)
if a ~= nil then sawOwner = true; if isMine(a) then return true end end
local c = node:FindFirstChild(key)
if c and c:IsA("ValueBase") then sawOwner = true; if isMine(c.Value) then return true end end
end
if node.Name == lp.Name or node.Name == tostring(lp.UserId) then return true end
node = node.Parent
end
for _, d in ipairs(m:GetDescendants()) do
if table.find(OWNER_KEYS, d.Name) and d:IsA("ValueBase") then
sawOwner = true
if isMine(d.Value) then return true end
end
end
return sawOwner and false or nil
end
local function growthOf(m)
local best
local function take(v, percentName)
if type(v) ~= "number" then return end
if not percentName and v >= 0 and v <= 1 then v = v * 100 end
if v >= 0 and v <= 100 and (not best or v > best) then best = v end
end
for k, v in pairs(m:GetAttributes()) do
if hasWord(k) then take(v, string.find(string.lower(k), "percent", 1, true) ~= nil) end
if type(v) == "boolean" and v and (k == "Ready" or k == "Harvestable" or k == "FullyGrown") then take(100, true) end
end
for _, d in ipairs(m:GetDescendants()) do
if d:IsA("NumberValue") or d:IsA("IntValue") then
if hasWord(d.Name) then take(d.Value, string.find(string.lower(d.Name), "percent", 1, true) ~= nil) end
elseif d:IsA("BoolValue") and d.Value and (d.Name == "Ready" or d.Name == "Harvestable" or d.Name == "FullyGrown") then take(100, true)
elseif d:IsA("TextLabel") then
local n = string.match(d.Text, "(%d+%.?%d*)%s*%%")
if n then take(tonumber(n), true) end
end
end
return best
end
PLT.ownerOf, PLT.growthOf = ownerOf, growthOf
local function plField(x)
local ok, pos = pcall(function() return x:IsA("Model") and x:GetPivot().Position or x.Position end)
if not ok then return "?" end
local ok2, f = pcall(FHK.nearestField, pos)
return ok2 and f or "?"
end
function PLT.read()
local out = { placed = 0, ready = 0, other = 0, unknown = 0, list = {}, root = false }
local root = workspace:FindFirstChild("Planters")
if not root then return out end
out.root = true
local seen = {}
local function visit(node)
for _, child in ipairs(node:GetChildren()) do
if child:IsA("Model") then
if not seen[child] then
seen[child] = true
local mine = ownerOf(child, root)
if mine == true or mine == nil then
out.placed = out.placed + 1
local g = growthOf(child)
out.list[#out.list + 1] = { child.Name, g, mine == nil, plField(child) }
if g and g >= 99.99 then out.ready = out.ready + 1 end
elseif mine == false then out.other = out.other + 1 end
end
elseif child:IsA("Folder") then
visit(child)
elseif child:IsA("BasePart") and not child:FindFirstAncestorWhichIsA("Model") then
if not seen[child] then
seen[child] = true
local mine = ownerOf(child, root)
if mine == true or mine == nil then
out.placed = out.placed + 1
local g = growthOf(child)
out.list[#out.list + 1] = { child.Name, g, mine == nil, plField(child) }
if g and g >= 99.99 then out.ready = out.ready + 1 end
elseif mine == false then out.other = out.other + 1 end
end
end
end
end
visit(root)
return out
end
function PLT.summary()
local r = PLT.read()
if not r.root then return "no planter folder" end
return r.placed .. " yours placed, " .. r.ready .. " ready"
end
function PLT.report()
local r = PLT.read()
local lines = { r.root and string.format("yours/assumed yours: %d | ready (100%%): %d | others: %d", r.placed, r.ready, r.other) or "workspace.Planters NOT FOUND" }
for _, e in ipairs(r.list) do lines[#lines + 1] = e[1] .. (e[3] and " [owner unknown; treated as yours]" or "") .. " | " .. tostring(e[4] or "?") .. " | growth " .. (e[2] and (string.format("%.1f", e[2]) .. "%") or "NOT FOUND") end
local report = table.concat(lines, "\n")
print("[FrostHop] planter check:\n" .. report)
return report
end
end

if not LEAN then 
local RS = game:GetService("ReplicatedStorage")
local function sq(x) return (string.gsub(string.lower(tostring(x)), "[^%w]", "")) end
PLT.sq = sq
local joinClock = os.clock()
PLT.PLANTERS = genv.__FH_PD.planters
PLT.FIELDS = genv.__FH_PD.fields
PLT.NECTARS = { "Comforting", "Motivating", "Satisfying", "Refreshing", "Invigorating" }
PLT.METHODS = { "Manual", "Nectar", "Cycles" }
PLT.PRESETS = { "Custom", "Best Nectar", "Blue", "Red", "White", "All" }
function PLT.plKey(name) return "plAllow" .. (string.gsub(name, "[^%w]", "")) end
function PLT.fldKey(name) return "fldAllow" .. (string.gsub(name, "[^%w]", "")) end
function PLT.fieldInfo(name)
local s2 = sq(name)
for _, f in ipairs(PLT.FIELDS) do if sq(f.name) == s2 then return f end end
return nil
end
function PLT.nectarOfField(name)
local f = name and PLT.fieldInfo(name)
return f and f.nectar or nil
end

function PLT.byType(t)
local s2 = sq(t)
if s2 == "" then return nil end
local best, bl
for _, P in ipairs(PLT.PLANTERS) do
local n = sq(P.name)
if s2 == n or s2 == n .. "planter" or s2 == "the" .. n or s2 == "the" .. n .. "planter" or string.find(s2, n, 1, true) then
if not best or #n > bl then best, bl = P, #n end
end
end
return best
end
function PLT.mult(P, nectar)
if not P then return 1 end
return P.all or (P.nectar and P.nectar[nectar]) or 1
end

function PLT.favours(P, f)
if not (P and P.fav and f) then return false end
if P.fav == "Start" then return f.start == true end
return f.color == P.fav or f.color2 == P.fav
end
function PLT.setAllowed(planterFn, fieldFn)
for _, P in ipairs(PLT.PLANTERS) do cfg[PLT.plKey(P.name)] = planterFn(P) and true or false end
for _, f in ipairs(PLT.FIELDS) do cfg[PLT.fldKey(f.name)] = fieldFn(f) and true or false end
saveCfg()
end
function PLT.applyPreset(name)
cfg.planterPreset = name
if name == "All" then
PLT.setAllowed(function(P) return not P.once end, function() return true end)
elseif name == "Best Nectar" then
PLT.setAllowed(function(P) return not P.once and (P.all ~= nil or P.nectar ~= nil) end, function() return true end)
elseif name == "Blue" or name == "Red" or name == "White" then
PLT.setAllowed(function(P) return not P.once end, function(f) return f.color == name or f.color2 == name end)
else
saveCfg()
end
end


function PLT.nectarHours(N)
local hrs = tonumber(cfg["nectarHrs" .. N]) or 0
local at = tonumber(cfg["nectarAt" .. N]) or 0
if at <= 0 then return 0 end
return math.max(0, hrs - (os.time() - at) / 3600)
end
function PLT.addNectar(N, h)
local cur = PLT.nectarHours(N)
cfg["nectarHrs" .. N] = math.min(24, cur + h)
cfg["nectarAt" .. N] = os.time()
saveCfg()
end
function PLT.onHarvest(e)
local N = e.nectar
if N and e.P then PLT.addNectar(N, 0.4 * e.P.hours * PLT.mult(e.P, N) * math.clamp((e.pct or 100) / 100, 0.1, 1)) end
cfg.planterTimes[tostring(e.id)] = nil
end


local function ups(f)
local g = (debug and debug.getupvalues) or getupvalues
if type(g) ~= "function" or type(f) ~= "function" then return nil end
local ok, r = pcall(g, f)
return (ok and type(r) == "table") and r or nil
end
local function isPlMap(t)
if type(t) ~= "table" then return false end
local n = 0
for _, v in pairs(t) do
if type(v) == "table" and v.GrowthPercent ~= nil then return true end
n = n + 1
if n > 40 then break end
end
return false
end
function PLT.module()
if PLT._mod ~= nil then return PLT._mod or nil end
local m = RS:FindFirstChild("LocalPlanters")
local ok, r = pcall(function() return m and require(m) end)
PLT._mod = (ok and type(r) == "table") and r or false
return PLT._mod or nil
end

function PLT.table()
if PLT._tbl and PLT._tblAt and os.clock() - PLT._tblAt < 60 then return PLT._tbl end
local mod = PLT.module()
if not mod then return nil end
local found
for _, v in pairs(mod) do if isPlMap(v) then found = v break end end
if not found then
local fns = {}
if type(mod.LoadPlanter) == "function" then fns[1] = mod.LoadPlanter end
for _, v in pairs(mod) do if type(v) == "function" and v ~= mod.LoadPlanter then fns[#fns + 1] = v end end
local first = fns[1] and ups(fns[1])
if first and type(first[4]) == "table" and (isPlMap(first[4]) or next(first[4]) == nil) then found = first[4] end
if not found then
for _, f in ipairs(fns) do
local u = ups(f)
if u then for _, v in pairs(u) do if isPlMap(v) then found = v break end end end
if found then break end
end
end
end
PLT._tbl, PLT._tblAt = found, found and os.clock() or nil
return found
end
local function ownerGuess(e)
for _, k in ipairs({ "Owner", "OwnerId", "OwnerUserId", "OwnerName", "UserId", "PlayerName", "Player" }) do
local v = e[k]
if v ~= nil then
if typeof(v) == "Instance" then return v == lp end
if type(v) == "number" then return v == lp.UserId end
if type(v) == "string" then
local x = string.lower(v)
return x == string.lower(lp.Name) or x == string.lower(lp.DisplayName) or x == tostring(lp.UserId)
end
end
end
return nil
end
function PLT.modelFor(e)
if e._m and e._m.Parent then return e._m end
local raw = e.raw
if raw then
for _, k in ipairs({ "Model", "PlanterModel", "Planter", "Pot", "Instance", "Object" }) do
local v = raw[k]
if typeof(v) == "Instance" then e._m = v return v end
end
end
local root = workspace:FindFirstChild("Planters")
if not root then return nil end
local tsq = sq(e.type)
local byName
for _, m in ipairs(root:GetChildren()) do
if m:IsA("Model") or m:IsA("BasePart") then
for _, key in ipairs({ "ActorID", "PlanterID", "ID", "Id" }) do
local a = m:GetAttribute(key)
if a == nil then
local c = m:FindFirstChild(key)
if c and c:IsA("ValueBase") then a = c.Value end
end
if a ~= nil and tostring(a) == tostring(e.id) then e._m = m return m end
end
if not byName and tsq ~= "" and string.find(sq(m.Name), tsq, 1, true) and PLT.ownerOf and PLT.ownerOf(m, root) == true then byName = m end
end
end
e._m = byName
return byName
end
PLT.posCache = {}

function PLT.sane(p)
if typeof(p) ~= "Vector3" or p.X ~= p.X or p.Y ~= p.Y or p.Z ~= p.Z then return false end
if math.abs(p.Y) > 1500 then return false end
local fz = workspace:FindFirstChild("FlowerZones")
if not fz then return true end
local any = false
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") then
any = true
local rel = z.CFrame:PointToObjectSpace(p)
local dx = math.max(math.abs(rel.X) - z.Size.X / 2, 0)
local dz = math.max(math.abs(rel.Z) - z.Size.Z / 2, 0)
if math.sqrt(dx * dx + dz * dz) <= 100 and math.abs(p.Y - z.Position.Y) <= 120 then return true end
end
end
return not any
end
function PLT.posOf(e)
local c = PLT.posCache[e.key]
if c then return c end
local cands = {}
local raw = e.raw
if raw then
for _, k in ipairs({ "Pos", "Position", "Origin", "Location", "CFrame", "SoilPosition" }) do
local v = raw[k]
if typeof(v) == "Vector3" then cands[#cands + 1] = v elseif typeof(v) == "CFrame" then cands[#cands + 1] = v.Position end
end
end
local m = PLT.modelFor(e)
if m then
local ok, p = pcall(function()
local soil = m:FindFirstChild("Soil", true)
if soil and soil:IsA("BasePart") then return soil.Position end
if m:IsA("Model") then return m:GetPivot().Position end
return m.Position
end)
if ok and typeof(p) == "Vector3" then cands[#cands + 1] = p end
end
local pos
for _, p in ipairs(cands) do
if PLT.sane(p) then pos = p break end
end
if pos then PLT.posCache[e.key] = pos end
return pos
end
function PLT.fieldAt(pos)
local fz = workspace:FindFirstChild("FlowerZones")
if fz then
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") then
local rel = z.CFrame:PointToObjectSpace(pos)
if math.abs(rel.X) <= z.Size.X / 2 and math.abs(rel.Z) <= z.Size.Z / 2 then return z.Name end
end
end
end
local ok, f = pcall(FHK.nearestField, pos)
if ok and f and f ~= "?" then return f end
return nil
end
function PLT.ready()
local t = PLT.table()
if t then
if next(t) ~= nil then return true end
return os.clock() - joinClock >= 12
end
return workspace:FindFirstChild("Planters") ~= nil and os.clock() - joinClock >= 8
end

function PLT.loading()
local t = PLT.table()
return t ~= nil and next(t) == nil and os.clock() - joinClock < 12
end
local function finish(ent)
ent.P = PLT.byType(ent.type)
ent.name = ent.P and ent.P.name or ent.type
ent.pos = PLT.posOf(ent)
ent.field = ent.pos and PLT.fieldAt(ent.pos) or nil
ent.nectar = ent.field and PLT.nectarOfField(ent.field) or nil
return ent
end

function PLT.entries(force)
local now = os.clock()
if not force and PLT._ec and now - (PLT._ecAt or 0) < 0.5 then return PLT._ec end
local list = {}
local t = PLT.table()
if t then
PLT.mode = "game"
for key, e in pairs(t) do
if type(e) == "table" and e.GrowthPercent ~= nil then
local mine = e.IsMine
if mine == nil then mine = ownerGuess(e) end
if mine == true then
local g = tonumber(e.GrowthPercent) or 0
local id = e.ActorID or key
list[#list + 1] = finish({ key = "pl:" .. tostring(id), id = id, type = tostring(e.Type or e.PlanterType or "?"), pct = math.clamp(g <= 1.0001 and g * 100 or g, 0, 100), raw = e })
end
end
end
else

PLT.mode = "models"
local root = workspace:FindFirstChild("Planters")
if root and PLT.ownerOf and PLT.growthOf then
for _, m in ipairs(root:GetChildren()) do
if (m:IsA("Model") or m:IsA("BasePart")) and PLT.ownerOf(m, root) == true then
local g = PLT.growthOf(m)
list[#list + 1] = finish({ key = "pl:" .. m:GetFullName(), id = m, type = m.Name, pct = g or 0, unknownPct = g == nil, _m = m })
end
end
end
end
table.sort(list, function(a, b) return tostring(a.key) < tostring(b.key) end)
PLT._ec, PLT._ecAt = list, now
return list
end
function PLT.has(id)
for _, e in ipairs(PLT.entries(true)) do if e.id == id then return true end end
return false
end

function PLT.noteSeen(entries)
local changed, present = false, {}
for _, e in ipairs(entries) do
local k = tostring(e.id)
present[k] = true
if cfg.planterTimes[k] == nil then cfg.planterTimes[k] = os.time() changed = true end
end
if PLT.ready() then
for k in pairs(cfg.planterTimes) do
if not present[k] then cfg.planterTimes[k] = nil changed = true end
end
end
if changed then saveCfg() end
end
function PLT.ageOf(e)
local t = tonumber(cfg.planterTimes[tostring(e.id)])
if t then return math.max(0, os.time() - t) end
return e.P and (e.pct / 100) * e.P.hours * 3600 or 0
end


function PLT.nectarAfterCycle(N, entries)
local lvl = PLT.nectarHours(N)
local grow = {}
local target = math.clamp((tonumber(cfg.harvestAt) or 100) / 100, 0.01, 1)
for _, e in ipairs(entries) do
if e.nectar == N and e.P then
local hours = math.max(e.P.hours, 0.1)
local frac = math.clamp((e.pct or 0) / 100, 0, 1)
local tPct = cfg.harvestAtPct and math.max(0, target - frac) * hours or math.huge
local tTime = cfg.harvestAfterTime and math.max(0, (tonumber(cfg.harvestHours) or 1) - PLT.ageOf(e) / 3600) or math.huge
local t = math.min(tPct, tTime)
if t == math.huge then t = (1 - frac) * hours end
local gfrac = math.clamp(frac + t / hours, 0.1, 1)
grow[#grow + 1] = { t = t, gain = 0.4 * hours * PLT.mult(e.P, N) * gfrac }
end
end
table.sort(grow, function(a, b) return a.t < b.t end)
local at = 0
for _, g in ipairs(grow) do
lvl = math.min(24, math.max(0, lvl - (g.t - at)) + g.gain)
at = g.t
end
return lvl
end


function PLT.gameKeys()
if PLT._gk then return PLT._gk end
local gk = {}
local m = RS:FindFirstChild("PlanterTypes")
local ok, mod = pcall(function() return m and require(m) end)
if ok and type(mod) == "table" then
local function take(t)
if type(t) == "table" then for k in pairs(t) do if type(k) == "string" then gk[sq(k)] = k end end end
end
local okT, types = pcall(function() return mod.GetTypes and mod.GetTypes() end)
if okT then take(types) end

if type(mod.GetTypes) == "function" then
local u = ups(mod.GetTypes)
if u then for _, v in pairs(u) do take(v) end end
end
end
PLT._gk = gk
return gk
end

function PLT.placeNames(P)
local gk = PLT.gameKeys()
local s2 = sq(P.name)
local key = gk[s2] or gk["the" .. s2]
if not key then
for k, v in pairs(gk) do if string.find(k, s2, 1, true) or string.find(s2, k, 1, true) then key = v break end end
end
local names, seen = {}, {}
local function add(n) if n and not seen[n] then seen[n] = true names[#names + 1] = n end end
pcall(function()
for _, e in ipairs(PLT.entries()) do
if e.P == P and e.type and e.type ~= "?" then add(e.type .. " Planter") end
end
end)
if key then
if string.find(string.lower(key), "planter$") then add(key) else add(key .. " Planter") end
add(key)
end
add(P.name .. " Planter")
add(P.name)
add("The " .. P.name .. " Planter")
add("The " .. P.name)
add((string.gsub(P.name, " of ", " Of ")) .. " Planter")
return names
end


function PLT.debugReport()
local lines = {}
local hasUp = (debug and type(debug.getupvalues) == "function") or type(getupvalues) == "function"
lines[#lines + 1] = "LocalPlanters: " .. tostring(PLT.module() ~= nil) .. " | getupvalues: " .. tostring(hasUp) .. " | source: " .. tostring(PLT.mode or "?")
local t = PLT.table()
if t then
local n = 0
for k, e in pairs(t) do
n = n + 1
if type(e) == "table" and n <= 6 then
local bits = {}
for kk, vv in pairs(e) do
local tv = type(vv)
if tv == "string" or tv == "number" or tv == "boolean" then bits[#bits + 1] = tostring(kk) .. "=" .. tostring(vv)
else bits[#bits + 1] = tostring(kk) .. ":" .. (typeof(vv) or tv) end
if #bits >= 12 then break end
end
lines[#lines + 1] = "entry " .. tostring(k) .. " { " .. table.concat(bits, ", ") .. " }"
end
end
lines[#lines + 1] = "planters in game table: " .. n
else
lines[#lines + 1] = "planter table not found"
end
local mineList = PLT.entries(true)
for _, e in ipairs(mineList) do
lines[#lines + 1] = string.format("MINE %s | %s%% | field %s | nectar %s | pos %s | model %s", e.name, e.unknownPct and "?" or string.format("%.1f", e.pct), tostring(e.field), tostring(e.nectar), e.pos and "yes" or "no", PLT.modelFor(e) and "yes" or "no")
end
for _, N in ipairs(PLT.NECTARS) do
local lvl = PLT.nectarHours(N)
local after = PLT.nectarAfterCycle(N, mineList)
local min = math.min(24, tonumber(cfg["nectar" .. N .. "Min"]) or 12)
local covered = false
for _, e in ipairs(mineList) do if e.nectar == N then covered = true end end
local state = not cfg["nectar" .. N] and "off" or (covered and "planter growing" or (after >= min and "ok, no planter needed" or "NEEDS a planter"))
lines[#lines + 1] = string.format("%s nectar: %.1fh now, %.1fh after growing planters (estimate) | min %dh | priority %s | %s", N, lvl, after, min, tostring(cfg["nectar" .. N .. "Pri"] or "?"), state)
end
local report = table.concat(lines, "\n")
print("[FrostHop] planter debug:\n" .. report)
return report
end
end
FHK.monsterReport = function(word, checkFn)
local lines, counted = {}, 0
local monsters = workspace:FindFirstChild("Monsters")
if not monsters then
lines[1] = "workspace.Monsters NOT FOUND"
else
local kids = monsters:GetChildren()
local hit = 0
for _, m in ipairs(kids) do
if string.find(string.lower(m.Name), word, 1, true) then
hit = hit + 1
local ok, why, info = checkFn(m)
if ok then counted = counted + 1 end
lines[#lines + 1] = string.format("%s | Lvl %s (%s)%s | field %s%s | %s",
m.Name, info.lvl, info.src, info.gifted and " | Gifted" or "", info.field,
info.age and (" | age " .. info.age .. "s") or "",
ok and "COUNTED" or ("IGNORED: " .. why))
end
end
if hit == 0 then
local names = {}
for i = 1, math.min(#kids, 10) do names[#names + 1] = kids[i].Name end
lines[#lines + 1] = "none in Monsters. Monsters holds " .. #kids .. " things" ..
(#names > 0 and (": " .. table.concat(names, ", ")) or "")
end
end
local extra, n = 0, 0
for _, d in ipairs(workspace:GetDescendants()) do
n = n + 1
if n % 4000 == 0 then task.wait() end
if d:IsA("Model") and string.find(string.lower(d.Name), word, 1, true)
and not (monsters and d:IsDescendantOf(monsters)) then
extra = extra + 1
if extra <= 4 then lines[#lines + 1] = "outside Monsters: " .. d:GetFullName() end
end
end
local text = table.concat(lines, "\n")
print("[FrostHop] " .. word .. " check:\n" .. text)
return counted, text
end
local sproutSet = {}
local patLower = string.lower(cfg.sproutPattern)
FHK.BLOCK = { "spawn", "summon", "debug", "generator", "dispenser", "machine", "template", "emitter", "statue" }
FHK.KINDS = {
[""] = { "Basic", "spBasic" },
rare = { "Rare", "spRare" },
epic = { "Epic", "spEpic" },
legendary = { "Legendary", "spLegendary" },
gummy = { "Gummy", "spGummy" },
moon = { "Moon", "spMoon" },
supreme = { "Supreme", "spSupreme" },
}
FHK.RLY_SPROUT_POS = nil
local function sproutKind(name)
local n = string.lower(name)
for _, w in ipairs(FHK.BLOCK) do
if string.find(n, w, 1, true) then return nil end
end
if cfg.skipSticker and string.find(n, "sticker", 1, true) then return nil end
n = string.gsub(n, "[%s%d_%-%(%)]+$", "")
if patLower == "" or string.sub(n, -#patLower) ~= patLower then return nil end
local prefix = string.gsub(string.sub(n, 1, #n - #patLower), "[^%a]", "")
local k = FHK.KINDS[prefix]
if k then return k[1], k[2] end
return nil
end
local function sproutNameOk(name)
local kind, key = sproutKind(name)
return kind ~= nil and cfg[key] == true
end
local function nameEndsWithPattern(name)
if patLower == "" then return false end
local n = string.lower(name)
n = string.gsub(n, "[%s%d_%-%(%)]+$", "")
return #n >= #patLower and string.sub(n, -#patLower) == patLower
end
local function insideBlocked(d)
local cur = d.Parent
while cur and cur ~= workspace do
local n = string.lower(cur.Name)
for _, w in ipairs(FHK.BLOCK) do
if string.find(n, w, 1, true) then return true end
end
cur = cur.Parent
end
return false
end
local function sproutValid(d)
return nameEndsWithPattern(d.Name) and sproutNameOk(d.Name) and not insideBlocked(d)
end
local function isSproutClass(d)
return d:IsA("Model") or d:IsA("BasePart")
end
local function considerSprout(d)
if patLower ~= "" and isSproutClass(d) then
if nameEndsWithPattern(d.Name) then
sproutSet[d] = true
end
end
end
local function rescanSprouts()
patLower = string.lower(cfg.sproutPattern)
sproutSet = {}
local n = 0
for _, d in ipairs(workspace:GetDescendants()) do
considerSprout(d)
n = n + 1
if n % 4000 == 0 then task.wait() end
end
end
local function sproutFolderChildren()
local f = workspace:FindFirstChild("Sprouts")
return f and f:GetChildren() or {}
end
local function sproutActive()
for d in pairs(sproutSet) do
if d:IsDescendantOf(workspace) then
if sproutValid(d) then return d.Name end
else
sproutSet[d] = nil
end
end
for _, c in ipairs(sproutFolderChildren()) do
if isSproutClass(c) and sproutValid(c) then return c.Name end
end
return nil
end

FHK.sproutColorSeen = setmetatable({}, { __mode = "k" })
FHK.SPR_WORDS = { "supreme", "legendary", "epic", "rare", "gummy", "moon", "festive", "sticker", "basic" }
FHK.sprTypeCache = setmetatable({}, { __mode = "k" })
FHK.sprDumped = setmetatable({}, { __mode = "k" })
FHK.sprDumpLines = {}
FHK.sprWordIn = function(str)
local l = string.lower(tostring(str or ""))
for _, w in ipairs(FHK.SPR_WORDS) do
if string.find(l, "%f[%a]" .. w .. "%f[%A]") then return w end
end
return nil
end
FHK.sprDump = function(d, found)
if FHK.sprDumped[d] or not FHK.canFile then return end
FHK.sprDumped[d] = true
local L = FHK.sprDumpLines
L[#L + 1] = "== " .. d:GetFullName() .. " | found=" .. tostring(found)
for k, v in pairs(d:GetAttributes()) do L[#L + 1] = "  attr " .. tostring(k) .. " = " .. tostring(v) end
local n = 0
for _, x in ipairs(d:GetDescendants()) do
n = n + 1
if n > 40 then break end
local extra = ""
if x:IsA("TextLabel") or x:IsA("TextButton") then extra = " text=" .. x.Text
elseif x:IsA("StringValue") then extra = " value=" .. x.Value
elseif x:IsA("BasePart") then extra = " color=" .. tostring(x.Color) end
L[#L + 1] = "  " .. x.ClassName .. " " .. x.Name .. extra
for k, v in pairs(x:GetAttributes()) do L[#L + 1] = "    attr " .. tostring(k) .. " = " .. tostring(v) end
end
if #L > 400 then for _ = 1, 100 do table.remove(L, 1) end end
pcall(writefile, FHK.FOLDER .. "/sprout_info.txt", table.concat(L, "\n"))
end
FHK.sproutType = function(d)
local c = FHK.sprTypeCache[d]
if c then return c end
local found
local nm = string.lower(d.Name)
nm = string.gsub(nm, "[%s%d_%-%(%)]+$", "")
if #nm > #patLower and string.sub(nm, -#patLower) == patLower then
local pre = string.gsub(string.sub(nm, 1, #nm - #patLower), "[^%a]", "")
if pre ~= "" then found = FHK.sprWordIn(pre) end
end
if not found then
for _, v in pairs(d:GetAttributes()) do
if type(v) == "string" then found = FHK.sprWordIn(v) if found then break end end
end
end
if not found then
local n = 0
for _, x in ipairs(d:GetDescendants()) do
n = n + 1
if n > 60 then break end
if x:IsA("TextLabel") or x:IsA("TextButton") then found = FHK.sprWordIn(x.Text)
elseif x:IsA("StringValue") then found = FHK.sprWordIn(x.Value)
else
found = FHK.sprWordIn(x.Name)
if not found then
for _, v in pairs(x:GetAttributes()) do
if type(v) == "string" then found = FHK.sprWordIn(v) if found then break end end
end
end
end
if found then break end
end
end
pcall(FHK.sprDump, d, found)
if found then FHK.sprTypeCache[d] = found end
return found
end
FHK.sproutLabel = function(d)
local st = FHK.sproutType(d)
if st then return st .. " sprout" end
local ps = {}
if d:IsA("BasePart") then ps[1] = d end
for _, x in ipairs(d:GetDescendants()) do if x:IsA("BasePart") then ps[#ps + 1] = x end end
if #ps == 0 then return "sprout" end
local h, s, v = ps[1].Color:ToHSV()

local now = os.clock()
local rec = FHK.sproutColorSeen[d]
if not rec then rec = { h = h, t = now, moved = false } FHK.sproutColorSeen[d] = rec end
if not rec.moved and now - rec.t <= 3 then
local dh = math.abs(h - rec.h)
dh = math.min(dh, 1 - dh)
if dh > 0.08 then rec.moved = true end
end
if rec.moved then return "sticker sprout" end

local red, white = false, false
for _, x in ipairs(ps) do
local hx, sx, vx = x.Color:ToHSV()
if (hx < 0.05 or hx > 0.95) and sx > 0.4 and vx > 0.4 then red = true end
if sx < 0.15 and vx > 0.85 then white = true end
end
if red and white then return "festive sprout" end
if v < 0.2 then return "debug sprout" end
if ps[1].Transparency > 0.2 and (h > 0.8 or h < 0.02) and s > 0.2 then return "gummy sprout" end
if s < 0.15 and v > 0.45 then return "rare sprout" end
if h >= 0.08 and h < 0.17 and s > 0.4 and v > 0.5 then return "epic sprout" end
if h >= 0.22 and h < 0.45 and s > 0.35 then
if v > 0.85 and s > 0.5 then return "supreme sprout" end
if v >= 0.35 then return "basic sprout" end
end
if h >= 0.45 and h < 0.52 and s > 0.35 then return "legendary sprout" end
if h >= 0.52 and h < 0.72 and s > 0.35 and v > 0.7 then return "moon sprout" end
return "sprout"
end
FHK.RLY_SPROUT_POS = function(prefer, only)
if prefer then
if prefer:IsDescendantOf(workspace) and sproutValid(prefer) then
local ok, cf = pcall(function() return prefer:GetPivot() end)
if ok and cf then return cf.Position, prefer.Name, prefer end
end
if only then return nil end
end
for d in pairs(sproutSet) do
if d:IsDescendantOf(workspace) and sproutValid(d) then
local ok, cf = pcall(function() return d:GetPivot() end)
if ok and cf then return cf.Position, d.Name, d end
end
end
for _, c in ipairs(sproutFolderChildren()) do
if isSproutClass(c) and sproutValid(c) then
local ok, cf = pcall(function() return c:GetPivot() end)
if ok and cf then return cf.Position, c.Name, c end
end
end
return nil
end
genv.__FH_sproutPos = FHK.RLY_SPROUT_POS
local function sproutReport()
local counted, ignored = {}, {}
local function add(d)
if d:IsDescendantOf(workspace) then
if sproutValid(d) then
counted[#counted + 1] = d:GetFullName()
else
ignored[#ignored + 1] = d:GetFullName()
end
end
end
for d in pairs(sproutSet) do add(d) end
for _, c in ipairs(sproutFolderChildren()) do
if isSproutClass(c) and not sproutSet[c] then add(c) end
end
return counted, ignored
end
local conns = {}
conns[#conns + 1] = workspace.DescendantAdded:Connect(considerSprout)
local rewards = { init = false, last = {}, earned = {} }
-- planters are placed/collected items, not rewards: never count them
local function isPlanterKey(k) return string.find(string.lower(tostring(k)), "planter", 1, true) ~= nil end
local function saveRewards(force)
if not FHK.canFile or (LEAN and not force) then return end
pcall(writefile, FHK.REW_FILE, HttpService:JSONEncode({ init = rewards.init, last = rewards.last, earned = rewards.earned }))
end
local rewPath = FHK.readPath(FHK.REW_FILE, FHK.OLD_REW_FILE)
rewards.srv = {}
if rewPath then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(rewPath)) end)
if ok and type(data) == "table" then
rewards.init = data.init == true
if type(data.last) == "table" then rewards.last = data.last end
if type(data.earned) == "table" then
rewards.earned = data.earned
for k, v in pairs(data.earned) do if isPlanterKey(k) then data.earned[k] = nil else rewards.srv[k] = v end end
end
end
end
local statMod
local function readInventory()
local ok, eggs = pcall(function()
if not statMod then
statMod = require(ReplicatedStorage:WaitForChild("ClientStatCache", 2))
end
return statMod:Get().Eggs
end)
if ok and type(eggs) == "table" then return eggs end
return nil
end
local lastRewSave = 0
local function pollRewards()
local eggs = readInventory()
if not eggs then return end
local changed = false
for k, v in pairs(eggs) do
if type(k) == "string" and type(v) == "number" and not isPlanterKey(k) then
local before = rewards.last[k]
if before == nil and rewards.init then before = 0 end
if before ~= nil and v > before and cfg.enabled then
rewards.earned[k] = (rewards.earned[k] or 0) + (v - before)
changed = true
end
if rewards.last[k] ~= v then
rewards.last[k] = v
changed = true
end
end
end
for k in pairs(rewards.last) do
if eggs[k] == nil and rewards.last[k] ~= 0 then
rewards.last[k] = 0
changed = true
end
end
if not rewards.init then
rewards.init = true
changed = true
end
if changed and os.clock() - lastRewSave > 4 then
lastRewSave = os.clock()
saveRewards()
end
end
local function norm(k) return string.lower((string.gsub(k, "[^%w]", ""))) end
FHK.REWARD_ROWS = {
{ "Tickets", { "ticket", "tickets" } },
{ "Blue extracts", { "blueextract", "blueextracts" } },
{ "Red extracts", { "redextract", "redextracts" } },
{ "Blueberries", { "blueberry", "blueberries" } },
{ "Pineapple", { "pineapple", "pineapples" } },
{ "Strawberries", { "strawberry", "strawberries" } },
{ "Sunflowers", { "sunflower", "sunflowers", "sunflowerseed", "sunflowerseeds" } },
{ "Magic beans", { "magicbean", "magicbeans" } },
{ "Glitter", { "glitter" } },
{ "Glue", { "glue" } },
{ "Stingers", { "stinger", "stingers" } },
}
local fixedSets, fixedAll = {}, {}
for i, r in ipairs(FHK.REWARD_ROWS) do
fixedSets[i] = {}
for _, n in ipairs(r[2]) do
fixedSets[i][n] = true
fixedAll[n] = true
end
end
local function earnedFor(i)
local sum = 0
for k, v in pairs(rewards.earned) do
if fixedSets[i][norm(k)] then sum = sum + v end
end
return sum
end
function FHK.stingerCount()
pollRewards()
local sum = 0
for k, v in pairs(rewards.last) do
if type(v) == "number" and (norm(k) == "stinger" or norm(k) == "stingers") then sum = sum + v end
end
return sum
end
local hopping = false
local tpFailed = false
local tpBusy = false
FHK.saveBlockUntil = 0
FHK.saveStreak = 0

FHK.isSaveErr = function(m)
local t = string.lower(tostring(m or ""))
return string.find(t, "still saving", 1, true) ~= nil or (string.find(t, "previous server", 1, true) ~= nil and string.find(t, "saving", 1, true) ~= nil)
end

FHK.noteSaveErr = function(m, fromTeleport)
if not FHK.isSaveErr(m) then return false end
if os.clock() < FHK.saveBlockUntil then return true end
if fromTeleport or FHK.saveStreak == 0 then
FHK.saveStreak = FHK.saveStreak + 1
FHK.saveBlockUntil = os.clock() + 120 * FHK.saveStreak
end
return true
end
conns[#conns + 1] = TeleportService.TeleportInitFailed:Connect(function(_, _, msg)
FHK.noteSaveErr(msg, true)
tpFailed = true
tpBusy = false
end)
conns[#conns + 1] = lp.OnTeleport:Connect(function(state)
if state == Enum.TeleportState.Failed then
tpFailed = true
tpBusy = false
elseif state == Enum.TeleportState.Started or state == Enum.TeleportState.WaitingForServer
or state == Enum.TeleportState.InProgress then
tpBusy = true
end
end)
local function httpGet(url)
if FHK.httpRequest then
local ok, res = pcall(FHK.httpRequest, { Url = url, Method = "GET" })
if ok and type(res) == "table" then return res.Body, res.StatusCode end
return nil, nil
end
local ok, res = pcall(function() return game:HttpGet(url) end)
if ok then return res, 200 end
return nil, nil
end
local SH_SERVERS = FHK.FOLDER .. "/shared_servers.json"
local SH_LOCK = FHK.FOLDER .. "/shared_lock.txt"
FHK.SH_BACK = FHK.FOLDER .. "/shared_backoff.json"
FHK.SH_CLAIM = FHK.FOLDER .. "/c_"
FHK.CACHE_TTL = 90
FHK.MAX_PAGES = 3
local MY_ID = tostring(lp.UserId)
local memCache
local function shRead(path)
if not FHK.canFile then return nil end
local ok, r = pcall(readfile, path)
if ok and type(r) == "string" and r ~= "" then return r end
end
local function shWrite(path, v)
if not FHK.canFile then return end
pcall(writefile, path, type(v) == "string" and v or HttpService:JSONEncode(v))
end
local function shJson(path)
local raw = shRead(path)
if not raw then return nil end
local ok, d = pcall(function() return HttpService:JSONDecode(raw) end)
if ok and type(d) == "table" then return d end
end
local function claimTTL() return math.max((tonumber(cfg.seenMins) or 5) * 60, 300) end
local function claimPath(id) return FHK.SH_CLAIM .. id .. ".txt" end
local function isClaimedByOther(id)
local raw = shRead(claimPath(id))
if not raw then return false end
local uid, ts = string.match(raw, "^(%d+):(%d+)$")
if not ts then return false end
if os.time() - tonumber(ts) > claimTTL() then return false end
return uid ~= MY_ID
end
local function tryClaim(id)
if not FHK.canFile then return true end
if isClaimedByOther(id) then return false end
shWrite(claimPath(id), MY_ID .. ":" .. os.time())
task.wait(0.3 + math.random() * 0.4)
local uid = string.match(shRead(claimPath(id)) or "", "^(%d+):")
return uid == MY_ID
end
if game.JobId ~= "" then shWrite(claimPath(game.JobId), MY_ID .. ":" .. os.time()) end
local function pruneClaims()
if not (FHK.canFile and listfiles) then return end
pcall(function()
for _, f in ipairs(listfiles(FHK.FOLDER)) do
if string.find(f, "/c_", 1, true) or string.find(f, "\\c_", 1, true) then
local ts = string.match(readfile(f) or "", ":(%d+)$")
if not ts or os.time() - tonumber(ts) > claimTTL() + 60 then pcall(delfile, f) end
end
end
end)
end
local proxyUntil, firstFetchDone = 0, false
local function getPage(path)
local hosts = { "games.roblox.com", "games.roproxy.com" }
if os.time() < proxyUntil then hosts = { hosts[2], hosts[1] } end
local limited = false
for _, host in ipairs(hosts) do
local body, code = httpGet("https://" .. host .. path)
if code == 429 then
limited = true
if host == "games.roblox.com" then proxyUntil = os.time() + 180 end
elseif body and code == 200 then
return body, 200
end
end
return nil, limited and 429 or nil
end
FHK.SLOT = {}
local function fetchShared()
local nowt = os.time()
local cached = shJson(SH_SERVERS) or memCache
if not FHK.forceFetch and cached and cached.t and cached.s and #cached.s > 0 and nowt - cached.t < FHK.CACHE_TTL then return cached.s end
local haveAny = (cached and cached.s and #cached.s > 0) and true or false
if not firstFetchDone then
firstFetchDone = true
if not haveAny then task.wait(math.random() * 4) end
end
local stale = haveAny and cached.s or (memCache and memCache.s) or nil
local bo = shJson(FHK.SH_BACK) or { u = 0, l = 0 }
if (bo.u or 0) > nowt then
setStatus("Rate limited, using cached servers")
return stale
end
local lk = shRead(SH_LOCK) or ""
local lu, lt = string.match(lk, "^(%d+):(%d+)$")
if lt and nowt - tonumber(lt) < 25 and lu ~= MY_ID then
task.wait(1.5 + math.random() * 2.5)
local c2 = shJson(SH_SERVERS)
return (c2 and c2.s and #c2.s > 0 and c2.s) or stale
end
task.wait(math.random() * 0.6)
shWrite(SH_LOCK, MY_ID .. ":" .. os.time())
task.wait(0.4)
if string.match(shRead(SH_LOCK) or "", "^(%d+):") ~= MY_ID then
task.wait(1.5 + math.random() * 2.5)
local c3 = shJson(SH_SERVERS)
return (c3 and c3.s and #c3.s > 0 and c3.s) or stale
end
setStatus("Server hopping")
local list, have = {}, {}
local good = 0
local limited = false
local function crawl(order, maxPages, want)
local cursor
for _ = 1, maxPages do
local path = "/v1/games/" .. game.PlaceId
.. "/servers/Public?sortOrder=" .. order .. "&limit=100&excludeFullGames=true"
if cursor then path = path .. "&cursor=" .. cursor end
local body, code = getPage(path)
if code == 429 then limited = true return end
if not body then return end
local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
if not (ok and type(data) == "table" and type(data.data) == "table") then return end
for _, s in ipairs(data.data) do
if s.id and not have[s.id] then
have[s.id] = true
local p, m = s.playing or 0, s.maxPlayers or 6
list[#list + 1] = { id = s.id, p = p, m = m, g = s.ping }
local mp = tonumber(cfg.maxPing) or 0
if p < m and p <= cfg.maxPlayers and (mp <= 0 or s.ping == nil or s.ping <= mp) then good = good + 1 end
end
end
cursor = data.nextPageCursor
if not cursor or good >= want then return end
task.wait(1 + math.random())
end
end
crawl("Asc", FHK.MAX_PAGES, 80)
if not limited then crawl("Desc", 1, 80) end
shWrite(SH_LOCK, "0:0")
if limited then
local lvl = math.min((bo.l or 0) + 1, 4)
local wait = math.min(45, 10 * 2 ^ (lvl - 1)) + math.random(0, 5)
shWrite(FHK.SH_BACK, { u = os.time() + wait, l = lvl })
setStatus("Rate limited, using cached servers for " .. math.floor(wait) .. "s")
elseif (bo.l or 0) > 0 then
shWrite(FHK.SH_BACK, { u = 0, l = math.max(0, bo.l - 1) })
end
if #list > 0 then
local c = { t = os.time(), s = list }
memCache = c
shWrite(SH_SERVERS, c)
task.spawn(pruneClaims)
return list
end
return stale
end
local function pickServer()
local list = fetchShared()
if not list or #list == 0 then return nil end
local function anyFresh(l)
local n = 0
for _, s in ipairs(l) do
if s.id ~= game.JobId and s.p < s.m and not FHK.isSeen(s.id) then n = n + 1 end
end
return n >= 3
end
if not anyFresh(list) and os.time() - (FHK.lastForce or 0) >= 20 then
FHK.lastForce = os.time()
FHK.forceFetch = true
local okF, l2 = pcall(fetchShared)
FHK.forceFetch = false
if okF and type(l2) == "table" and #l2 > 0 then list = l2 end
end
local hard = tonumber(cfg.maxPing) or 0
local lim = cfg.maxPlayers
local function collect(maxP, relaxSeen)
local out = {}
for _, s in ipairs(list) do
if s.id ~= game.JobId and s.p < s.m and s.p <= maxP
and (hard <= 0 or s.g == nil or s.g <= hard)
and (relaxSeen or not FHK.isSeen(s.id)) then
out[#out + 1] = { s = s, r = math.random() }
end
end
return out
end
local pool = collect(lim, false)
if #pool == 0 then pool = collect(99, false) end
if #pool == 0 then return nil end

-- ordering: max players 3 or less -> fewest players first (never full);
-- max ping under 70 -> lowest ping first (never full); otherwise random among eligible servers
local order
if lim <= 3 then
order = "players"
elseif hard > 0 and hard < 70 then
order = "ping"
else
order = "random"
end
for _, e in ipairs(pool) do
if order == "players" then e.k = e.s.p + e.r * 0.5
elseif order == "ping" then e.k = (e.s.g or 99999) + e.r * 0.5
else e.k = e.r end
end
table.sort(pool, function(a, b) return a.k < b.k end)
local N, rank = 1, 0
if FHK.SLOT.info then N, rank = FHK.SLOT.info() end
if N > 1 then
local mine = {}
for _, e in ipairs(pool) do
local h = tonumber(string.sub((string.gsub(e.s.id, "%-", "")), -7), 16) or 0
if h % N == rank then mine[#mine + 1] = e end
end
if #mine > 0 then pool = mine end
end
for i = 1, math.min(#pool, 12) do
local s = pool[i].s
if tryClaim(s.id) then
return { id = s.id, playing = s.p, ping = s.g }
end
end
local s = pool[1].s
return { id = s.id, playing = s.p, ping = s.g }
end
local nextServer, nextServerAt
local function prefetch()
task.spawn(function()
local s = pickServer()
if s then nextServer, nextServerAt = s, os.clock() end
end)
end
local RLY = {
states = {}, pending = {}, handled = {}, mainJob = nil, mainTs = 0, myFind = nil, ALT_MAX = 6, WAIT_MAIN = 150,
KIND = { sprout = "sprout", vic = "Vicious Bee", windy = "Windy Bee", boss = "Boss" },
net = { ok = false, text = "Idle", lastOk = 0, via = "" }, kick = false,
DEFAULT_URL = "https://ntfy.sh",
dbg = { pub = "-", poll = "-", got = 0 },
}
do
local ONLINE_FOR, FIND_TTL = 300, 90
RLY.FIND_TTL = FIND_TTL
local KEY_ALPHA = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
local function trim(s) return (string.gsub(tostring(s or ""), "^%s*(.-)%s*$", "%1")) end
RLY.trim = trim
function RLY.nameOk(n)
if #n < 3 or #n > 20 then return false end
if string.find(n, "[^%w_]") then return false end
if string.sub(n, 1, 1) == "_" or string.sub(n, -1) == "_" then return false end
local _, us = string.gsub(n, "_", "")
return us <= 1
end
function RLY.checkOne(t, others)
t = trim(t)
if t == "" then return "empty" end
if not RLY.nameOk(t) then return "invalid" end
local low = string.lower(t)
if low == string.lower(lp.Name) then return "self" end
for _, o in ipairs(others) do
if string.lower(trim(o)) == low then return "dup" end
end
return "ok"
end
function RLY.validate(list)
local out, seenN = {}, {}
for i, n in ipairs(list) do
local t = trim(n)
local low = string.lower(t)
local r
if t == "" then r = "empty"
elseif not RLY.nameOk(t) then r = "invalid"
elseif low == string.lower(lp.Name) then r = "self"
elseif seenN[low] then r = "dup"
else r = "ok"; seenN[low] = true end
out[i] = r
end
return out
end
function RLY.alts()
local list = {}
for low, m in pairs(RLY.members or {}) do
if m.role == "alt" then list[#list + 1] = { name = m.name, key = low } end
end
table.sort(list, function(x, y) return x.key < y.key end)
return list
end
RLY.rng = Random.new()
function RLY.keyOk(k)
return type(k) == "string" and #k >= 6 and #k <= 32 and not string.find(k, "[^A-Z0-9]")
end
function RLY.cleanKey(t)
return string.upper((string.gsub(tostring(t or ""), "[^%w]", "")))
end
function RLY.randomKey()
local t = {}
for i = 1, 12 do
local n = RLY.rng:NextInteger(1, #KEY_ALPHA)
t[i] = string.sub(KEY_ALPHA, n, n)
end
return table.concat(t)
end
function RLY.myKey(forceNew)
if RLY.keyOk(cfg.myKey) and not forceNew then return cfg.myKey end
return RLY.randomKey()
end
local function hashKey(str)
local h1, h2 = 5381, 52711
for i = 1, #str do
local b = string.byte(str, i)
h1 = (h1 * 33 + b) % 4294967296
h2 = (h2 * 31 + b + i) % 4294967296
end
local out = {}
for i = 1, 6 do
local n = h1 % 32 + 1
h1 = math.floor(h1 / 32)
out[#out + 1] = string.sub(KEY_ALPHA, n, n)
end
for i = 1, 6 do
local n = h2 % 32 + 1
h2 = math.floor(h2 / 32)
out[#out + 1] = string.sub(KEY_ALPHA, n, n)
end
return table.concat(out)
end
RLY.hashKey = hashKey
do

local id
if gethwid then local okH, v = pcall(gethwid) if okH and v then id = tostring(v) end end
if not id then
pcall(function() id = game:GetService("RbxAnalyticsService"):GetClientId() end)
end
if id and id ~= "" then RLY.autoRoom = string.lower(hashKey("frosthop|" .. id)) end
end
function RLY.room()
local k = string.lower(RLY.cleanKey(cfg.roomKey))
if #k >= 6 then return k end
return RLY.autoRoom
end
-- first run on this account: make a random key once; later runs keep the saved one
if not RLY.keyOk(cfg.myKey) then
cfg.myKey = RLY.randomKey()
cfg.roomKey = cfg.myKey
saveCfg()
end
function RLY.base()
local u = trim(cfg.relayUrl)
if u == "" then u = trim(RLY.DEFAULT_URL) end
if u == "" then return nil end
if not string.find(u, "^%a[%w+.-]*://") then u = "https://" .. u end
u = string.gsub(u, "^[Hh][Tt][Tt][Pp]://", "https://")
u = string.gsub(u, "[/%s]+$", "")
u = string.gsub(u, "/v1/sync$", "")
if #u < 12 then return nil end
return u
end
function RLY.mainOk() return true end
function RLY.ready()
if RLY.room() == nil or RLY.base() == nil then return false end
if cfg.roleAlt then return RLY.mainOk() end
return true
end
function RLY.mainSeen() return os.time() - RLY.mainTs <= ONLINE_FOR end

function RLY.linkedLive()
local sn = RLY.srvNow and RLY.srvNow()
if not sn then return false end
for _, m in pairs(RLY.members or {}) do
if ((cfg.roleAlt and m.role == "main") or (cfg.roleMain and m.role == "alt")) and sn - m.t <= ONLINE_FOR then return true end
end
return false
end

function RLY.netText()
if not (cfg.roleMain or cfg.roleAlt) then return "Disconnected" end
if RLY.linkedLive() then return "Connected (live)" end
if RLY.net.ok then return "Connected" end

if (RLY.dbg.lc or 0) > 0 then return "Connected" end
if cfg.roleAlt and RLY.mainSeen() then return "Connected" end
local last = math.max(RLY.net.lastOk or 0, RLY.net.reach or 0)
if last > 0 and os.time() - last <= 180 then return "Connected" end

if last > 0 and (RLY.net.fails or 0) < 3 then return "Connected" end
return "Disconnected"
end
function RLY.report(kind, detail)
RLY.myFind = {
id = tostring(lp.UserId) .. "-" .. tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999)),
kind = kind, job = game.JobId, place = game.PlaceId, ts = os.time(), detail = string.sub(tostring(detail or ""), 1, 60),
}
RLY.urgent = true
RLY.kick = true
pcall(RLY.lcWrite)
pcall(function() if RLY.lcMainFresh() and RLY.myFind then RLY.sentFind = RLY.myFind.id end end)
end
function RLY.clearFind()
if RLY.myFind and RLY.myFind.job == game.JobId then
RLY.myFind = nil
RLY.kick = true
end
end
function RLY.mainHere()
return RLY.mainJob == game.JobId and os.time() - RLY.mainTs <= ONLINE_FOR
end
RLY.JOINED_FILE = FHK.FOLDER .. "/joined_" .. lp.UserId .. ".json"
RLY.joined = {}
do
local d = FHK.canFile and shJson(RLY.JOINED_FILE) or nil
if type(d) == "table" then
for k, v in pairs(d) do if type(v) == "number" and os.time() - v < 600 then RLY.joined[k] = v end end
end
end
function RLY.joinedHas(job)
local t = RLY.joined[job]
return t ~= nil and os.time() - t < 600
end
function RLY.markJoined(job)
if not job or job == "" then return end
local now = os.time()
RLY.joined[job] = now
for k, v in pairs(RLY.joined) do if now - v >= 600 then RLY.joined[k] = nil end end
if FHK.canFile then pcall(writefile, RLY.JOINED_FILE, HttpService:JSONEncode(RLY.joined)) end
end

RLY.KIND_RANK = { sprout = 4, vic = 3, windy = 2, boss = 1 }
-- true while the main is fighting a boss in this server: only alt sprout finds may pull it away
function RLY.bossHere()
return RLY.F ~= nil and RLY.F.lock ~= nil and RLY.F.lock.kind == "boss"
end
local function rankOf(f) return RLY.KIND_RANK[f and f.kind] or 0 end
function RLY.takeJob()
local now, best = os.time(), nil
for id, f in pairs(RLY.pending) do
if now - f.ts > FIND_TTL then
RLY.pending[id] = nil
elseif f.job == game.JobId then
RLY.markJoined(f.job); RLY.pending[id] = nil
elseif RLY.joinedHas(f.job) then
RLY.pending[id] = nil
elseif FHK.isSeen(f.job) and (FHK.seenAt(f.job) or 0) >= (f.ts or 0) then
-- no-rejoin window: only rejoin if an alt found something there after we last left it
elseif RLY.bossHere() and f.kind ~= "sprout" then
-- boss server: ignore this find
elseif not best or rankOf(f) > rankOf(best) or (rankOf(f) == rankOf(best) and f.ts > best.ts) then
best = f
end
end
if not best then return nil end
return { id = best.job, playing = "?", fromAlt = best.from, kind = best.kind, ts = best.ts }
end


function RLY.better(f, s)
if not f then return false end
if RLY.bossHere() and f.kind ~= "sprout" then return false end
if not s or not s.fromAlt then return true end
if f.id == s.id then return false end
if rankOf(f) ~= rankOf(s) then return rankOf(f) > rankOf(s) end
return (f.ts or 0) > (s.ts or 0)
end
function RLY.hasFind()
local now = os.time()
for id, f in pairs(RLY.pending) do
if now - f.ts <= FIND_TTL and f.job ~= game.JobId and not RLY.joinedHas(f.job) then return true end
end
return false
end
function RLY.onlineCount()
local n = 0
for _, st in pairs(RLY.states) do if st.online then n = n + 1 end end
return n
end
local function urlEncode(s)
return (string.gsub(s, "[^%w%-_%.~]", function(c) return string.format("%%%02X", string.byte(c)) end))
end
local function findRequest()
local f = request or http_request
if not f and syn and syn.request then f = syn.request end
if not f and fluxus and fluxus.request then f = fluxus.request end
if not f and http and http.request then f = http.request end
if type(f) ~= "function" then return nil end
return f
end
local function viaRequest(fn, method, url, body)
local opts = { Url = url, Method = method }
if body then
opts.Body = body
opts.Headers = { ["Content-Type"] = "text/plain" }
end
local ok, res = pcall(fn, opts)
if not ok or type(res) ~= "table" then return 0, nil end
local code = tonumber(res.StatusCode) or tonumber(res.Status) or tonumber(res.status_code) or (res.Success and 200) or 0
return code, res.Body or res.body
end
local function httpGet(url)
local fn = findRequest()
if fn then
local code, body = viaRequest(fn, "GET", url)
if code ~= 0 then return code, body end
end
local ok, res = pcall(function() return game:HttpGet(url) end)
if not ok then ok, res = pcall(function() return game:HttpGetAsync(url) end) end
if ok and type(res) == "string" then return 200, res end
local ok2, r2 = pcall(function() return HttpService:RequestAsync({ Url = url, Method = "GET" }) end)
if ok2 and type(r2) == "table" then return tonumber(r2.StatusCode) or 0, r2.Body end
return 0, nil
end
local function httpPublish(base, topic, text)
local fn = findRequest()
if fn then
local code, body = viaRequest(fn, "POST", base .. "/" .. topic, text)
if code ~= 0 and code ~= 405 then return code, body end
end
return httpGet(base .. "/" .. topic .. "/publish?message=" .. urlEncode(text))
end

if not RLY.autoRoom then
task.spawn(function()
for _ = 1, 10 do
if RLY.autoRoom or shuttingDown then return end
for _, u in ipairs({ "https://api.ipify.org", "https://ifconfig.me/ip", "https://icanhazip.com" }) do
local code, body = httpGet(u)
local ip = type(body) == "string" and string.match(body, "(%d+%.%d+%.%d+%.%d+)") or nil
if code == 200 and ip then RLY.autoRoom = string.lower(RLY.hashKey("frosthop-ip|" .. ip)) return end
end
task.wait(5)
end
end)
end
local POLL_MAIN, POLL_ALT = 1, 90
local S = { last = nil, members = {}, finds = {}, srvRef = 0, srvAt = 0, lastHb = -1e9, lastPoll = -1e9, pace = 1, okRuns = 0 }
RLY.members = S.members
local RFILE = FHK.FOLDER .. "/relay_" .. lp.UserId .. ".json"
local RST = { hb = 0, poll = 0, day = 0, n = 0, sig = "", mainTs = 0, job = "", mem = {} }
do
if FHK.canFile and isfile(RFILE) then
local okR, d = pcall(function() return HttpService:JSONDecode(readfile(RFILE)) end)
if okR and type(d) == "table" then
for k in pairs(RST) do if type(d[k]) == type(RST[k]) then RST[k] = d[k] end end
end
end
local ago = os.time() - RST.hb
if ago >= 0 and ago < 86400 then S.lastHb = os.clock() - ago end
local pago = os.time() - RST.poll
if pago >= 0 and pago < 3600 and not cfg.roleMain then S.lastPoll = os.clock() - pago end

RLY.net.lastOk = math.max(RST.hb or 0, RST.poll or 0)
if cfg.roleAlt and RST.mainTs > 0 then RLY.mainTs, RLY.mainJob = RST.mainTs, RST.job ~= "" and RST.job or nil end
end
do
local nowT = os.time()
for low, m in pairs(RST.mem) do
if type(low) == "string" and type(m) == "table" and type(m.t) == "number" and nowT - m.t < 7200
and (m.role == "main" or m.role == "alt") and type(m.name) == "string" then
S.members[low] = { name = m.name, role = m.role, to = "", job = tostring(m.job or ""), state = tostring(m.state or ""),
t = m.t, act = tostring(m.act or ""), hops = 0 }
end
end
if next(S.members) then S.srvRef, S.srvAt = nowT, nowT end
end
local function saveR()
if not FHK.canFile then return end
local mem, n = {}, 0
for low, m in pairs(S.members) do
n = n + 1
if n > 12 then break end
mem[low] = { name = m.name, role = m.role, job = m.job, state = m.state, t = m.t, act = string.sub(m.act or "", 1, 40) }
end
RST.mem = mem
pcall(writefile, RFILE, HttpService:JSONEncode(RST))
end
local function isNtfy()
local b = RLY.base()
return b ~= nil and string.find(string.lower(b), "ntfy.sh", 1, true) ~= nil
end
function RLY.tune()
local n = 2
if isNtfy() then
local online = 0
for _ in pairs(S.members) do online = online + 1 end
n = math.max(2, #RLY.alts() + 1, online + 1)
local cap = math.max(8, math.floor(200 / n))
local every = math.clamp(math.floor(86400 / cap), 120, 3600)
ONLINE_FOR = every * 2 + 90
RLY.cap, RLY.every = cap, every
else
ONLINE_FOR = 150
RLY.cap, RLY.every = 1e9, 30
end
return RLY.every, RLY.cap
end
RLY.srvNow = function() if S.srvRef == 0 then return nil end return S.srvRef + (os.time() - S.srvAt) end
RLY.onlineFor = function() return ONLINE_FOR end
local function srvNow()
if S.srvRef == 0 then return nil end
return S.srvRef + (os.time() - S.srvAt)
end
local function seeTime(t)
if t <= 0 then return end
local est = srvNow()
if not est or t > est then S.srvRef, S.srvAt = t, os.time() end
end
FHK.SLOT.info = function()
local sn = srvNow()
local me = string.lower(lp.Name)
local names = { me }
if sn then
for low, m in pairs(S.members) do
if low ~= me and sn - m.t <= ONLINE_FOR then names[#names + 1] = low end
end
end
table.sort(names)
local rank = 0
for i, n in ipairs(names) do if n == me then rank = i - 1 break end end
return #names, rank
end
local function stateName()
if cfg.roleMain then return cfg.enabled and "running" or "idle" end
return cfg.enabled and (RLY.myFind and "found" or "searching") or "idle"
end
local function payload()
local d = { v = 1, n = lp.Name, u = lp.UserId, r = cfg.roleMain and "main" or "alt", j = game.JobId, p = game.PlaceId, s = stateName(),
a = string.sub(tostring(statusText or ""), 1, 60), h = cfg.session.hops or 0 }
if cfg.roleAlt then
local f = RLY.myFind
if f then d.f = { id = f.id, kind = f.kind, job = f.job, place = f.place, detail = f.detail } end
end
return d
end
local function ingest(ev)
if type(ev) ~= "table" or type(ev.id) ~= "string" then return end
S.last = ev.id
if ev.event ~= "message" or type(ev.message) ~= "string" then return end
local t = tonumber(ev.time) or 0
seeTime(t)
local ok, m = pcall(function() return HttpService:JSONDecode(ev.message) end)
if not (ok and type(m) == "table" and m.v == 1 and type(m.n) == "string" and RLY.nameOk(m.n)) then return end
local low = string.lower(m.n)
if low == string.lower(lp.Name) or (m.r ~= "main" and m.r ~= "alt") then return end
local prev = S.members[low]
if not prev or t >= prev.t then
S.members[low] = {
name = m.n, role = m.r, to = type(m.to) == "string" and m.to or "",
job = type(m.j) == "string" and m.j or "", state = tostring(m.s or ""), t = t,
act = type(m.a) == "string" and m.a or "", hops = tonumber(m.h) or 0,
}
end
local f = m.f
if m.r == "alt" and type(f) == "table" and type(f.id) == "string" and #f.id <= 64 and type(f.job) == "string"
and #f.job <= 64 and not S.finds[f.id] then
S.finds[f.id] = { id = f.id, kind = tostring(f.kind or "sprout"), job = f.job, place = tonumber(f.place) or 0,
from = m.n, to = type(m.to) == "string" and m.to or "", t = t }
end
end
local function apply()
local now, sn = os.time(), srvNow()
if not sn then return end
local myLow = string.lower(lp.Name)
for id, f in pairs(S.finds) do
if sn - f.t > FIND_TTL + 60 then S.finds[id] = nil end
end
if cfg.roleAlt then
local best
for _, m in pairs(S.members) do
if m.role == "main" and m.job ~= "" and (not best or m.t > best.t) then best = m end
end
if best then
RLY.mainJob = best.job
RLY.mainTs = now - math.max(0, sn - best.t)
if RLY.mainTs > RST.mainTs + 5 or RST.job ~= best.job then RST.mainTs, RST.job = RLY.mainTs, best.job saveR() end
end
elseif cfg.roleMain then
local states = {}
for _, a in ipairs(RLY.alts()) do
local st = { online = false, text = "Offline" }
local m = S.members[a.key]
if m and m.role == "alt" then
if sn - m.t <= ONLINE_FOR then
st.online = true
st.text = m.state == "idle" and "Online, idle" or "Online"
end
end
states[a.key] = st
end
for id, f in pairs(S.finds) do
local age = sn - f.t
local a = string.lower(f.from)
if RLY.KIND[f.kind] and states[a] and age <= FIND_TTL then
states[a].text = "Found " .. RLY.KIND[f.kind]
if not RLY.pending[id] and f.place == game.PlaceId and f.job ~= game.JobId and not RLY.joinedHas(f.job) then
RLY.pending[id] = { id = id, job = f.job, ts = now - math.max(0, age), from = f.from, kind = f.kind }
end
end
end
RLY.states = states
end
end
local function result(code)
if code == 0 then RLY.net.text = "Relay unreachable" return "fail" end
if code == 429 then RLY.net.reach = os.time() RLY.net.text = "Relay busy" return "limited" end
if code < 200 or code >= 300 then RLY.net.text = "Relay error " .. tostring(code) return "fail" end
return "ok"
end
local wsConn = nil
task.spawn(function()
while not shuttingDown do
if cfg.roleMain and not wsConn and RLY.room() and RLY.base() then
local WS = WebSocket and WebSocket.connect
if WS then
local wsBase = string.gsub(RLY.base(), "^https://", "wss://")
local ok, c = pcall(WS, wsBase .. "/frosthop-" .. RLY.room() .. "/ws?since=" .. tostring(ONLINE_FOR) .. "s")
if ok and c then
wsConn = c
pcall(function()
c.OnMessage:Connect(function(msg)
local okD, ev = pcall(function() return HttpService:JSONDecode(msg) end)
if okD then pcall(ingest, ev) pcall(apply) end
end)
c.OnClose:Connect(function() if wsConn == c then wsConn = nil end end)
end)
end
end
end
task.wait(2)
end
if wsConn then pcall(function() wsConn:Close() end) end
end)
local hbBusy = false
local function readNow(base, topic)
local url = base .. "/" .. topic .. "/json?poll=1&since=" .. (S.last or (tostring(ONLINE_FOR) .. "s"))
local code, body = httpGet(url)
RLY.dbg.poll = tostring(code)
if code >= 400 and code < 500 and code ~= 429 and S.last then S.last = nil end
local r = result(code)
if r ~= "ok" then return r end
local got = 0
if type(body) == "string" then
for line in string.gmatch(body, "[^\r\n]+") do
local okD, ev = pcall(function() return HttpService:JSONDecode(line) end)
if okD then got = got + 1 ingest(ev) end
end
end
RLY.dbg.got = got
apply()
RST.poll = os.time()
saveR()
return "ok"
end
local function publishNow(base, topic)
local f = RLY.myFind
local okJ, json = pcall(function() return HttpService:JSONEncode(payload()) end)
if not okJ then return "fail" end
local day = math.floor(os.time() / 86400)
if RST.day ~= day then RST.day, RST.n = day, 0 end
local _, cap = RLY.tune()
if RST.n >= (f and cap * 1.3 or cap) then
RLY.net.text = "Daily relay budget used"
S.lastHb = os.clock()
if f then RLY.sentFind = nil end
return "ok"
end
local pcode = httpPublish(base, topic, json)
RLY.dbg.pub = tostring(pcode) .. " " .. os.date("%H:%M:%S")
local r = result(pcode)
if r == "ok" then
RST.hb, RST.n = os.time(), RST.n + 1
saveR()
if f then RLY.sentFind = f.id end
end
return r
end
function RLY.sync()
local base, room = RLY.base(), RLY.room()
if not base then RLY.net.ok = false RLY.net.text = "No relay URL" return "idle" end
if not room then RLY.net.ok = false RLY.net.text = "No room key" return "idle" end
if cfg.roleAlt and not RLY.mainOk() then RLY.net.ok = false RLY.net.text = "Set main username" return "idle" end
local topic = "frosthop-" .. room
local clk = os.clock()
local hbEvery, capNow = RLY.tune()


local cfgSig = (cfg.roleMain and "main|" or "alt|") .. topic .. "|" .. base
if RST.sig ~= cfgSig then
if RST.sig ~= "" then RLY.mainJob, RLY.mainTs, RST.mainTs, RST.job = nil, 0, 0, "" end
RST.sig = cfgSig
S.last, S.lastPoll = nil, -1e9
for k in pairs(S.members) do S.members[k] = nil end
RLY.kick = true
S.t0 = clk
saveR()
end
S.t0 = S.t0 or clk

local linked = false
local sn0 = srvNow()
if sn0 then
for _, m in pairs(S.members) do
if ((cfg.roleAlt and m.role == "main") or (cfg.roleMain and m.role == "alt")) and sn0 - m.t <= ONLINE_FOR then linked = true break end
end
end
local connecting = (not linked) and clk - S.t0 < 120
local hbNow = (connecting and RST.n < capNow * 0.6) and math.min(hbEvery, 20) or hbEvery
local pollAlt = connecting and 5 or POLL_ALT
if linked and (RLY.dbg.lc or 0) > 0 then
RLY.net.ok = true
RLY.net.text = "Connected (same PC)"
RLY.net.lastOk = os.time()
apply()
return "ok"
end
if not isNtfy() then
local sig = stateName() .. "|" .. (RLY.myFind and RLY.myFind.id or "")
if sig ~= S.sig and clk - S.lastHb >= 20 then S.sig = sig RLY.kick = true end
end
if cfg.roleMain then
if clk - S.lastPoll >= (wsConn and 10 or POLL_MAIN) * S.pace then
S.lastPoll = clk
local r = readNow(base, topic)
RLY.polled = true
if r ~= "ok" then RLY.net.ok = false return r end
else
apply()
end
if (RLY.kick or clk - S.lastHb >= hbNow * S.pace) and not hbBusy then
RLY.kick = false
S.lastHb = clk
hbBusy = true
task.spawn(function()
pcall(publishNow, base, topic)
hbBusy = false
end)
end
else
if RLY.kick or clk - S.lastHb >= hbNow * S.pace then
RLY.kick = false
local r = publishNow(base, topic)
if r ~= "ok" then
RLY.kick = (RLY.myFind ~= nil)
if clk - S.lastPoll >= pollAlt * S.pace then
S.lastPoll = clk
if readNow(base, topic) == "ok" then RLY.net.lastOk = os.time() end
end
RLY.net.ok = false
return r
end
S.lastHb = clk
end
if clk - S.lastPoll >= pollAlt * S.pace then
S.lastPoll = clk
local r = readNow(base, topic)
if r ~= "ok" then RLY.net.ok = false return r end
else
apply()
end
end
RLY.net.ok = true
local okText = (cfg.roleMain and wsConn) and "Connected (live)" or "Connected"
if linked then RLY.net.text = okText
elseif connecting then RLY.net.text = okText .. ", looking for the other account (" .. math.floor(clk - S.t0) .. "s of 120s)"
else RLY.net.text = okText .. ", no other account seen (check the room key)" end
RLY.net.lastOk = os.time()
return "ok"
end
function RLY.lcPath(low) return FHK.FOLDER .. "/lc_" .. (RLY.room() or "x") .. "_" .. low .. ".json" end
function RLY.findsPath(low) return FHK.FOLDER .. "/lf_" .. (RLY.room() or "x") .. "_" .. low .. ".json" end
function RLY.rosterPath() return FHK.FOLDER .. "/lr_" .. (RLY.room() or "x") .. ".json" end
RLY.dbg.lc = 0
function RLY.lcWrite()
if not FHK.canFile or not RLY.ready() then return end
local me = string.lower(lp.Name)
local now = os.time()
local okJ, json = pcall(function() return HttpService:JSONEncode({ ts = now, d = payload() }) end)
if not okJ then return end
shWrite(RLY.lcPath(me), json)

local r = shJson(RLY.rosterPath())
if type(r) ~= "table" then r = {} end
for k, v in pairs(r) do
if type(v) ~= "table" or type(v.ts) ~= "number" or now - v.ts > 120 then r[k] = nil end
end
r[me] = { ts = now, d = payload() }
shWrite(RLY.rosterPath(), r)

if cfg.roleAlt and RLY.myFind then
local fp = RLY.findsPath(me)
local fl = shJson(fp)
if type(fl) ~= "table" then fl = {} end
for k, v in pairs(fl) do
if type(v) ~= "table" or type(v.ts) ~= "number" or now - v.ts > 120 then fl[k] = nil end
end
local f = RLY.myFind
if not fl[f.id] then
fl[f.id] = { id = f.id, kind = f.kind, job = f.job, place = f.place, ts = now }
shWrite(fp, fl)
end
end
end

function RLY.lcEntries()
local nowc = os.clock()
if RLY.lcCache and nowc - (RLY.lcCacheAt or 0) < 0.6 then return RLY.lcCache end
local res = RLY.lcEntriesRaw()
RLY.lcCache, RLY.lcCacheAt = res, nowc
return res
end
function RLY.lcEntriesRaw()
local out = {}
if not (FHK.canFile and RLY.room()) then return out end
local me = string.lower(lp.Name)
local room = RLY.room()
local function take(low, d)
if low == me or type(d) ~= "table" or type(d.ts) ~= "number" or type(d.d) ~= "table" then return end
if not out[low] or d.ts > out[low].ts then out[low] = d end
end
if listfiles then
local ok, files = pcall(listfiles, FHK.FOLDER)
if ok and type(files) == "table" then
for _, fp in ipairs(files) do
local n = string.match(string.gsub(tostring(fp), "\\", "/"), "lc_" .. room .. "_([%w_]+)%.json$")
if n and n ~= me then take(n, shJson(RLY.lcPath(n))) end
end
end
end
local r = shJson(RLY.rosterPath())
if type(r) == "table" then
for low, d in pairs(r) do take(string.lower(tostring(low)), d) end
end
return out
end
function RLY.lcMainFresh()
if not (FHK.canFile and cfg.roleAlt) then return false end
for _, e in pairs(RLY.lcEntries()) do
if os.time() - e.ts <= 15 and e.d.r == "main" then return true end
end
return false
end
function RLY.lcRead()
if not FHK.canFile or not RLY.ready() then return end
local now = os.time()
local n = 0
for _, e in pairs(RLY.lcEntries()) do
if now - e.ts <= 60 then
n = n + 1
if not srvNow() then S.srvRef, S.srvAt = now, now end
local okM, msg = pcall(function() return HttpService:JSONEncode(e.d) end)
if okM then
local keep = S.last
pcall(ingest, { id = "local", event = "message", message = msg, time = srvNow() - (now - e.ts) })
S.last = keep
end
end
end
RLY.dbg.lc = n
if cfg.roleMain then
for low, e in pairs(RLY.lcEntries()) do
local fl = shJson(RLY.findsPath(low))
if type(fl) == "table" and srvNow() then
for id, f in pairs(fl) do
if type(id) == "string" and type(f) == "table" and type(f.job) == "string" and type(f.ts) == "number"
and now - f.ts <= RLY.FIND_TTL and not S.finds[id] and RLY.KIND[f.kind] then
S.finds[id] = { id = id, kind = f.kind, job = f.job, place = tonumber(f.place) or 0,
from = tostring(e.d.n or low), to = "", t = srvNow() - (now - f.ts) }
end
end
end
end
end
pcall(apply)
end
task.spawn(function()
local lastWrite, lastFind = -1e9, nil
while not shuttingDown do
if cfg.roleMain or cfg.roleAlt then
local f = RLY.myFind
local fid = f and f.id or nil
if fid ~= lastFind or os.clock() - lastWrite >= 4 then
lastFind, lastWrite = fid, os.clock()
pcall(RLY.lcWrite)
if fid and RLY.sentFind ~= fid and pcall(RLY.lcMainFresh) and RLY.lcMainFresh() then
task.delay(0.2, function()
if RLY.myFind and RLY.myFind.id == fid then RLY.sentFind = fid end
end)
end
end
pcall(RLY.lcRead)
end
task.wait(cfg.roleMain and 0.5 or 1)
end
end)
task.spawn(function()
local fails = 0
if not cfg.roleMain then task.wait(RLY.rng:NextNumber() * 1.5) end
while not shuttingDown do
local delay = cfg.roleMain and 0.1 or 1
if cfg.roleMain or cfg.roleAlt then
RLY.urgent = false
local okC, res = pcall(RLY.sync)
if not okC then res = "fail" end
if res == "ok" or res == "idle" then
fails = 0
RLY.net.fails = 0
S.okRuns = S.okRuns + 1
if S.okRuns >= (cfg.roleMain and 150 or 30) and S.pace > 1 then S.pace = math.max(1, S.pace - 0.25) S.okRuns = 0 end
else
fails = fails + 1
RLY.net.fails = fails
S.okRuns = 0
if res == "limited" then S.pace = math.min(4, S.pace + 0.5) end
delay = math.min(cfg.roleMain and 5 or 30, 2 ^ math.min(fails, 5)) + RLY.rng:NextNumber()
RLY.net.text = RLY.net.text .. ", retry in " .. math.floor(delay) .. "s"
if os.time() - RLY.net.lastOk > ONLINE_FOR then RLY.states = {} end
if cfg.roleAlt and res ~= "limited" and RLY.myFind and RLY.sentFind ~= RLY.myFind.id then delay = math.min(delay, 2) end
end
end
task.wait(0.1)
local waited = 0.1
while waited < delay and not shuttingDown and not RLY.urgent and not (RLY.kick and fails == 0) do
task.wait(0.1)
waited = waited + 0.1
end
end
end)
end
local function hop(skipPre)
if hopping then return end
print("[FrostHop] hop called, status: " .. tostring(statusText) .. "\n" .. debug.traceback())
hopping = true
FHK.hopShow = true
local function tpTo(sv)
if sv.random then return pcall(TeleportService.Teleport, TeleportService, game.PlaceId, lp) end
return pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, sv.id, lp)
end
FHK.markSeen(game.JobId)
cfg.session.hops = cfg.session.hops + 1
cfg.stats.hops = cfg.stats.hops + 1
saveCfg()
saveRewards()
task.spawn(function()
while hopping do
if FHK.saveBlockUntil > os.clock() then
pcall(TeleportService.TeleportCancel, TeleportService)
tpBusy = false
while hopping and not shuttingDown and os.clock() < FHK.saveBlockUntil do
setStatus(string.format("Data still saving (error #%d), waiting %ds before the next hop", FHK.saveStreak, math.ceil(FHK.saveBlockUntil - os.clock())))
task.wait(0.5)
end
if not hopping then break end
end
if not skipPre and not (nextServer and nextServer.fromAlt) and not (cfg.roleMain and RLY.hasFind()) and RLY.F and RLY.F.beforeHop then pcall(RLY.F.beforeHop, function() return hopping and not shuttingDown and not (cfg.roleMain and RLY.hasFind()) end) end
local s = cfg.roleMain and RLY.takeJob() or nil
if not s then
s = nextServer
nextServer = nil
if s and (s.fromAlt and s.ts and os.time() - s.ts >= RLY.FIND_TTL or os.clock() - nextServerAt > 90) then s = nil end
if s and not s.fromAlt and s.id and FHK.isSeen(s.id) then s = nil end
end
if not s then
setStatus("Finding a server...")
s = pickServer()
if not s and hopping and not FHK.httpRequest then s = { random = true, playing = "any" } end
end
if cfg.roleMain and hopping then
local f = RLY.takeJob()
if RLY.better(f, s) then s = f end
end
if s and hopping then
if s.id then FHK.markSeen(s.id) end
if s.fromAlt then
setStatus("Joining " .. tostring(s.fromAlt) .. "'s " .. tostring(RLY.KIND[s.kind] or "find"))
cfg.followJob, cfg.followAt = s.id, os.time()
saveCfg()
else
setStatus("Hopping (" .. tostring(s.playing) .. " players" .. (s.ping and (", " .. math.floor(s.ping) .. "ms") or "") .. ")")
end
tpFailed = false
tpBusy = false
local sent = tpTo(s)
if not sent then tpFailed = true end
local t0 = os.clock()
while hopping and not tpFailed do
local e = os.clock() - t0
if cfg.roleMain then
local f = RLY.takeJob()
if RLY.better(f, s) then
pcall(TeleportService.TeleportCancel, TeleportService)
tpBusy = false
task.wait(0.15)
s = f
FHK.markSeen(s.id)
cfg.followJob, cfg.followAt = s.id, os.time()
saveCfg()
setStatus("Joining " .. tostring(s.fromAlt) .. "'s " .. tostring(RLY.KIND[s.kind] or "find"))
tpFailed = false
if not tpTo(s) then tpFailed = true end
t0 = os.clock()
end
end
local force = tonumber(cfg.forceHop) or 2
if s.fromAlt and s.ts and os.time() - s.ts >= RLY.FIND_TTL then
pcall(TeleportService.TeleportCancel, TeleportService)
setStatus("Alt find expired, skipping it")
task.wait(0.1)
break
end
if force > 0 and e >= math.max(force, 10) and not tpBusy and not s.fromAlt then
pcall(TeleportService.TeleportCancel, TeleportService)
if s.fromAlt then nextServer, nextServerAt = s, os.clock() end
setStatus("Hop took over " .. force .. "s, forcing it")
task.wait(0.1)
break
end
if tpBusy then
if e >= 60 then break end
elseif e >= (s.fromAlt and 6 or 15) then
break
end
task.wait(0.25)
end
if hopping and tpFailed and not s.fromAlt and FHK.saveBlockUntil <= os.clock() then
local okL, list = pcall(fetchShared)
local cands = {}
if okL and type(list) == "table" then
for i, sv in ipairs(list) do
if sv.id ~= game.JobId and sv.p < sv.m and not FHK.isSeen(sv.id) then cands[#cands + 1] = { sv = sv, k = sv.p + i * 1e-6 } end
end
end
table.sort(cands, function(a, b) return a.k < b.k end)
for i = 1, math.min(10, #cands) do
if not hopping or tpBusy then break end
local sv = cands[i].sv
FHK.markSeen(sv.id)
setStatus("Teleport failed, trying lowest player server " .. i .. "/10 (" .. tostring(sv.p) .. " players)")
tpFailed = false
pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, sv.id, lp)
local t1 = os.clock()
while hopping and os.clock() - t1 < 1 and not tpBusy do task.wait(0.1) end
if tpBusy and not tpFailed then break end
end
local t2 = os.clock()
while hopping and tpBusy and not tpFailed and os.clock() - t2 < 60 do task.wait(0.25) end
end
if hopping and s.fromAlt and s.ts and os.time() - s.ts < RLY.FIND_TTL then
nextServer, nextServerAt = s, os.clock()
task.wait(2)
end
elseif hopping then
setStatus("No server under " .. tostring(cfg.maxPing) .. "ms yet, refreshing...")
task.wait(4)
end
end
end)
end
local runId = 0
local function stopRun()
runId = runId + 1
hopping = false
FHK.hopShow = false
end
local GuiService = game:GetService("GuiService")
local recovering = false
local function recover(why)
if recovering or shuttingDown or not cfg.enabled then return end
recovering = true
tpBusy = false
hopping = false
FHK.hopShow = false
runId = runId + 1
FHK.noteSaveErr(why)
local msg = string.sub(tostring(why or "error"), 1, 40)
setStatus("Connection problem (" .. msg .. "), rejoining")
saveCfg()
saveRewards()
task.spawn(function()
local n = 0
while recovering and not shuttingDown and cfg.enabled do
if FHK.saveBlockUntil > os.clock() then
while recovering and not shuttingDown and cfg.enabled and os.clock() < FHK.saveBlockUntil do
setStatus(string.format("Data still saving (error #%d), waiting %ds before hopping", FHK.saveStreak, math.ceil(FHK.saveBlockUntil - os.clock())))
task.wait(0.5)
end
end
n = n + 1
pcall(TeleportService.TeleportCancel, TeleportService)
local srv
if cfg.roleMain then
local okF, f = pcall(RLY.takeJob)
if okF and f then srv = f end
end
if not srv and n % 3 ~= 0 then
local ok, res = pcall(pickServer)
if ok then srv = res end
end
if srv then
FHK.markSeen(srv.id)
setStatus("Rejoining (try " .. n .. ")")
pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, srv.id, lp)
else
setStatus("Rejoining any server (try " .. n .. ")")
pcall(TeleportService.Teleport, TeleportService, game.PlaceId, lp)
end
task.wait(n < 4 and 8 or 15)
end
end)
end
local function errorText()
local ok, m = pcall(function() return GuiService:GetErrorMessage() end)
if ok and type(m) == "string" and m ~= "" then return m end
local ok2, up = pcall(function()
local ov = game:GetService("CoreGui").RobloxPromptGui.promptOverlay
for _, c in ipairs(ov:GetChildren()) do
if c.Name == "ErrorPrompt" and c:IsA("GuiObject") and c.Visible and c.AbsoluteSize.X > 0 then
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("TextLabel") and d.Visible and d.Name ~= "ErrorTitle" then
local txt = string.gsub(tostring(d.Text), "%s", "")
if #txt > 3 then return d.Text end
end
end
end
end
end)
if ok2 and up then return up end
return nil
end
conns[#conns + 1] = GuiService.ErrorMessageChanged:Connect(function(m)
if m and m ~= "" and cfg.enabled then
task.delay(1.5, function()
local still = errorText()
if still then recover(still) end
end)
end
end)
task.spawn(function()
local stuck = 0
while not shuttingDown do
task.wait(3)
if cfg.enabled and not recovering then
local m = errorText()
stuck = m and (stuck + 1) or 0
if m and stuck >= 2 then recover(m) end
end
end
end)
local function scan()
local r = {}
if cfg.hopVic then
local v = FHK.findVic()
r.vicAny = v
if v and v.ok then r.vic = v end
end
if cfg.hopWindy then
local w = FHK.findWindy()
r.windyAny = w
if w and w.ok then r.windy = w end
end
if cfg.hopSprouts then r.spr = sproutActive() end
if cfg.hopMondo and BOSS.window() then r.mondo = BOSS.find() end
if cfg.hopBosses then r.boss = BOSS.findBoss() end
return r
end
local function startRun()
runId = runId + 1
local my = runId
local function alive() return my == runId and cfg.enabled end
RLY.F.hiveBusy = (cfg.autoClaimHive and not cfg.roleAlt) and true or false
task.spawn(function()
setStatus("Loading server...")
prefetch()
workspace:WaitForChild("Monsters", 10)
do
local t0 = os.clock()
while alive() and os.clock() - t0 < 8 do
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if workspace:FindFirstChild("Monsters") and workspace:FindFirstChild("FlowerZones") and hrp then break end
task.wait(0.2)
end
end
if not alive() then return end
while alive() and BOSS.onlyMondo() and not BOSS.window() do
setStatus("Waiting for the Mondo window (" .. BOSS.untilText() .. ")")
task.wait(1)
end
if not alive() then return end
task.wait(0.3)
rescanSprouts()
if not alive() then return end
local r = scan()
local followed = cfg.followJob ~= "" and cfg.followJob == game.JobId and os.time() - (tonumber(cfg.followAt) or 0) < 180
if cfg.roleMain then pcall(RLY.markJoined, game.JobId) end
if followed and cfg.roleMain then
cfg.stats.altJoins = (tonumber(cfg.stats.altJoins) or 0) + 1
saveCfg()
end
if cfg.followJob ~= "" then cfg.followJob, cfg.followAt = "", 0 saveCfg() end
local checkSecs = math.max(1, tonumber(cfg.checkTime) or 5)
if followed then checkSecs = math.max(checkSecs, 5) setStatus("In the alt's server, looking for the find") end

local arriveAt = os.clock()
local deadline = followed and (os.clock() + checkSecs) or (os.clock() + 1.2)
local badSeen = 0
while alive() and not (r.vic or r.windy or r.spr or r.mondo or r.boss) and os.clock() < deadline do
if cfg.roleMain and not followed and RLY.hasFind() then
setStatus("Alt found something, going there")
hop()
return
end
local bad = (r.vicAny and not r.vicAny.ok and r.vicAny.certain and r.vicAny)
or (r.windyAny and not r.windyAny.ok and r.windyAny.certain and r.windyAny)
if bad then
badSeen = badSeen + 1
if badSeen >= 2 then
setStatus((r.vicAny and not r.vicAny.ok and "Vic" or "Windy") .. " Lvl " .. tostring(bad.lvl) .. " doesn't fit (" .. tostring(bad.why) .. "), hopping")
hop()
return
end
else
badSeen = 0
end
setStatus("Checking server (" .. math.ceil(deadline - os.clock()) .. "s)")
task.wait(followed and (cfg.roleMain and 0.2 or 0.5) or 0.1)
r = scan()
if not followed and os.clock() - arriveAt >= 0.5 and game:IsLoaded() then break end
end
if not alive() then return end
if not (r.vic or r.windy or r.spr or r.mondo or r.boss) then
setStatus("Nothing here, hopping")
hop()
return
end
if cfg.autoClaimHive and not cfg.roleAlt and RLY.F and RLY.F.ensureHive then pcall(RLY.F.ensureHive, alive) end
RLY.F.hiveBusy = false
if not alive() then return end
local stayStart = os.clock()
local saw = { vic = false, windy = false, spr = false, mondo = false, boss = false }
local was = { vic = false, windy = false, spr = false, mondo = false, boss = false }
local goneAt = {}
local stingBase, vicStingAt = nil, nil
local lastWindyLvl = 0
local reported, reportedAt = false, 0
local sprRewardAt = nil
while alive() do
r = scan()
local now = os.clock()
if RLY.F then
if r.vic then RLY.F.foundVic = true end
if r.spr or r.boss or r.mondo or r.windy then RLY.F.foundTix = true end
end
if r.windyAny and r.windyAny.lvl then lastWindyLvl = r.windyAny.lvl end
if r.vic and not saw.vic then
saw.vic = true
cfg.session.vics = cfg.session.vics + 1
cfg.stats.vics = cfg.stats.vics + 1
if r.vic.gifted then cfg.session.gifted = cfg.session.gifted + 1 end
saveCfg()
FHK.sendHook((r.vic.gifted and "Gifted " or "") .. "Vicious Bee found",
"Level " .. tostring(r.vic.lvl) .. " at " .. tostring(r.vic.field), 0xE04848)
end
if r.windy and not saw.windy then
saw.windy = true
cfg.session.windy = cfg.session.windy + 1
cfg.stats.windy = cfg.stats.windy + 1
saveCfg()
FHK.sendHook("Windy Bee found", "Level " .. tostring(r.windy.lvl) .. " at " .. tostring(r.windy.field), 0x5CA8FF)
end
if r.spr and not saw.spr then
saw.spr = true
cfg.session.sprouts = cfg.session.sprouts + 1
cfg.stats.sprouts = cfg.stats.sprouts + 1
saveCfg()
FHK.sendHook("Sprout found", "A sprout is active in this server", 0x50C878)
end
if cfg.roleAlt and RLY.ready() then
local tgt, tdet
if r.spr then tgt, tdet = "sprout", r.spr
elseif r.vic then tgt, tdet = "vic", "Lvl " .. tostring(r.vic.lvl) .. " " .. tostring(r.vic.field or "")
elseif r.windy then tgt, tdet = "windy", "Lvl " .. tostring(r.windy.lvl) .. " " .. tostring(r.windy.field or "")
elseif r.boss then tgt, tdet = "boss", tostring(type(r.boss) == "table" and r.boss.label or "Boss") end
if tgt and not reported then
reported, reportedAt = true, now
RLY.report(tgt, tdet)
if cfg.altKeepHopping then
setStatus("Sending " .. RLY.KIND[tgt] .. " to the main...")
local tw = os.clock()
while alive() and RLY.myFind and RLY.sentFind ~= RLY.myFind.id and os.clock() - tw < 5 do task.wait(0.1) end
if not alive() then return end
local delivered = RLY.myFind and RLY.sentFind == RLY.myFind.id
setStatus(RLY.KIND[tgt] .. (delivered and " sent to the main, hopping on" or " could not be sent, hopping on"))
hop(true)
return
end
elseif tgt and reported and not cfg.altKeepHopping then
if RLY.mainHere() then
setStatus("Main arrived, hopping")
hop()
return
elseif now - reportedAt > RLY.WAIT_MAIN then
setStatus("Main did not come, hopping")
hop()
return
end
elseif reported and not tgt then
reported = false
RLY.clearFind()
end
end
if r.boss and not saw.boss then
saw.boss = true
cfg.session.bosses = (cfg.session.bosses or 0) + 1
cfg.stats.bosses = (cfg.stats.bosses or 0) + 1
saveCfg()
FHK.sendHook(r.boss.name .. (r.boss.alive and " found" or " can be spawned"), "Boss server", 0xF2994A)
end
if r.mondo and not saw.mondo then
saw.mondo = true
cfg.session.mondo = cfg.session.mondo + 1
cfg.stats.mondo = cfg.stats.mondo + 1
saveCfg()
FHK.sendHook("Mondo Chick found", "Mondo Chick at " .. tostring(r.mondo.field), 0xF2C94C)
end
if r.vic and stingBase == nil then stingBase = FHK.stingerCount() end
for _, key in ipairs({ "vic", "windy", "spr", "mondo", "boss" }) do
if r[key] then
goneAt[key] = nil
elseif was[key] then
goneAt[key] = now
end
was[key] = r[key] ~= nil and r[key] ~= false
if goneAt[key] == now and key == "spr" then
cfg.stats.sproutKills = (cfg.stats.sproutKills or 0) + 1
saveCfg()
end
if goneAt[key] == now and RLY.F then
local secs = ({ vic = 8, windy = cfg.windyWait, spr = 2, mondo = 2, boss = 2 })[key]
RLY.F.lockAbility(secs)
end
end
if r.vic or r.windy or r.spr or r.mondo or r.boss then
local parts = {}
if r.vic then
parts[#parts + 1] = (r.vic.gifted and "Gifted " or "") .. "Vic Lvl " .. tostring(r.vic.lvl) .. " @ " .. tostring(r.vic.field)
end
if r.windy then parts[#parts + 1] = "Windy Lvl " .. tostring(r.windy.lvl) end
if r.spr then parts[#parts + 1] = "Sprout (" .. tostring(r.spr) .. ")" end
if r.mondo then parts[#parts + 1] = "Mondo Chick @ " .. tostring(r.mondo.field) end
if r.boss then parts[#parts + 1] = r.boss.name .. (r.boss.alive and " (alive)" or " (can spawn)") end
setStatus("Staying: " .. table.concat(parts, " + "))
if now - stayStart > cfg.maxStay then
setStatus("Max stay reached, hopping")
hop()
return
end
elseif cfg.dontHop then
setStatus("Targets gone (hop disabled)")
else
if saw.vic and stingBase ~= nil and not (saw.windy or saw.spr or saw.mondo or saw.boss) then
if not vicStingAt and FHK.stingerCount() > stingBase then vicStingAt = os.clock() end
if vicStingAt and now - vicStingAt >= 1 then
setStatus("Stingers collected, hopping")
hop()
return
end
if not vicStingAt and goneAt.vic and now - goneAt.vic > 8 then
setStatus("No stingers after kill, hopping")
hop()
return
end
end
local lastGone = math.max(goneAt.vic or 0, goneAt.windy or 0, goneAt.spr or 0, goneAt.mondo or 0, goneAt.boss or 0)
local wait = 0
local windyBelowMax = saw.windy and lastWindyLvl < cfg.windyMax
if saw.windy then
wait = math.max(wait, windyBelowMax and cfg.windyRespawn or cfg.windyWait)
end
local remain = (lastGone + wait) - now
if saw.spr and goneAt.spr and not (saw.vic or saw.windy or saw.mondo or saw.boss) then
local F2 = RLY.F
local last = sprRewardAt or 0
if F2 then
if F2.rewardUp and F2.rewardUp(F2.lootCenter) then last = now
elseif (F2.lastTokenAt or 0) >= goneAt.spr then last = math.max(last, F2.lastTokenAt) end
end
if last >= goneAt.spr then sprRewardAt = last else sprRewardAt = nil end
if sprRewardAt then remain = sprRewardAt + 3 - now else remain = goneAt.spr + 5 - now end
if now - goneAt.spr > 60 then remain = 0 end
elseif (saw.spr or saw.mondo or saw.boss) and not (saw.vic or saw.windy) then
local quietAt = math.max(RLY.F.lastTokenAt or 0, lastGone + 2)
if now - lastGone < 60 and RLY.F.rewardUp and RLY.F.rewardUp(RLY.F.lootCenter) then quietAt = now end
remain = math.max(remain, quietAt + 2 - now, (RLY.F.lootUntil or 0) - now)
end
if RLY.F and lastGone > 0 then RLY.F.lockAbility(math.max(remain, 0) + 1) end
if remain <= 0 then
setStatus("Done, hopping")
hop()
return
end
if windyBelowMax and not saw.spr then
setStatus("Windy Lvl " .. lastWindyLvl .. " killed, waiting for next level: " .. math.ceil(remain) .. "s")
elseif saw.spr or saw.windy or saw.mondo or saw.boss then
setStatus("Loot wait: " .. math.ceil(remain) .. "s")
else
setStatus("Anti-kick wait: " .. math.ceil(remain) .. "s")
end
end
task.wait(0.25)
end
end)
end
local function resetSession()
cfg.session = { secs = 0, alive = os.time(), vics = 0, gifted = 0, sprouts = 0, windy = 0, mondo = 0, bosses = 0, hops = 0, windyKills = 0, kills = 0, tokens = 0, planters = 0 }
rewards.earned = {}
rewards.srv = {}
saveCfg()
saveRewards(true)
end
local refreshControls
local function setEnabled(v)
cfg.enabled = v
saveCfg()
if refreshControls then refreshControls() end
if v then
startRun()
else
stopRun()
setStatus("Stopped")
end
end
local C
do
if not LEAN then 
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local F = { act = "Idle", detail = "", blocked = {}, kindCache = setmetatable({}, { __mode = "k" }), lootUntil = 0, lootCenter = nil, lootSkip = false,
planters = 0, platform = nil, excursion = false, lock = nil, tok = nil, planterNote = "", killed = setmetatable({}, { __mode = "k" }), texCache = setmetatable({}, { __mode = "k" }) }
RLY.F = F
local function parts()
local c = lp.Character
local hrp = c and c:FindFirstChild("HumanoidRootPart")
local hum = c and c:FindFirstChildOfClass("Humanoid")
if hrp and hum and hum.Health > 0 then return c, hrp, hum end
return nil
end

local function on() return not shuttingDown and cfg.enabled and cfg.farmOn and not cfg.roleAlt end
local function flat(a, b) return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude end
local function setAct(a, d) F.act, F.detail = a, d or "" end
local function blockedNow(k)
local t = F.blocked[k]
if t and t > os.clock() then return true end
if t then F.blocked[k] = nil end
return false
end
local function block(k, secs) F.blocked[k] = os.clock() + (secs or 25) end

local applyWalk
applyWalk = function(hum)
if hum ~= F.walkHum then
if F.walkSigConn then pcall(function() F.walkSigConn:Disconnect() end) F.walkSigConn = nil end
F.walkHum, F.lastWS, F.baseWS = hum, nil, nil

F.walkSigConn = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
if shuttingDown or not on() or F.walkHum ~= hum or (cfg.walkSpeedOn == false and not F.walkOverride) then return end
if F.lastWS and math.abs(hum.WalkSpeed - F.lastWS) <= 0.01 then return end
pcall(applyWalk, hum)
end)
end
local cur = hum.WalkSpeed
if F.lastWS == nil or math.abs(cur - F.lastWS) > 0.01 then F.baseWS = cur end
local want = F.walkOverride or math.clamp(tonumber(cfg.walkSpeed) or 50, 16, 90)

F.lastWS = want
if math.abs(cur - want) > 0.01 then hum.WalkSpeed = want end
end
local function restoreWalk()
if F.lastWS and F.baseWS then
local _, _, hum = parts()
if hum and math.abs(hum.WalkSpeed - F.lastWS) < 0.01 then hum.WalkSpeed = F.baseWS end
end
F.lastWS, F.baseWS, F.walkHum = nil, nil, nil
if F.walkSigConn then pcall(function() F.walkSigConn:Disconnect() end) F.walkSigConn = nil end
end
F.walkConn = RunService.Stepped:Connect(function()
if shuttingDown then return end
if on() then
local _, _, hum = parts()
if hum then
if cfg.walkSpeedOn ~= false or F.walkOverride then pcall(applyWalk, hum) elseif F.lastWS then restoreWalk() end
end
elseif F.lastWS then
restoreWalk()
end
end)

do
local list, forChar, at = {}, nil, 0
local seen = setmetatable({}, { __mode = "k" })
local warned, lastRun = false, 0
pcall(function() RunService:UnbindFromRenderStep("FrostHopShowSelf") end)
RunService:BindToRenderStep("FrostHopShowSelf", Enum.RenderPriority.Last.Value, function()
local c = lp.Character
if not c or shuttingDown then return end
if os.clock() - lastRun < 0.066 then return end
lastRun = os.clock()
if c ~= forChar or os.clock() - at > 1 then
list, forChar, at = {}, c, os.clock()
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("BasePart") or d:IsA("Decal") then list[#list + 1] = d end
end
end
for _, d in ipairs(list) do
local part = d:IsA("BasePart")
local tr = d.Transparency
if seen[d] == nil or tr < seen[d] then seen[d] = tr end
local fixed = nil
if part and d.LocalTransparencyModifier ~= 0 then d.LocalTransparencyModifier = 0 fixed = "LocalTransparencyModifier" end
if tr >= 0.99 and seen[d] < 0.99 then d.Transparency = seen[d] fixed = "Transparency" end
if fixed and not warned then warned = true warn("[FrostHop] restored visibility: " .. d:GetFullName() .. " (" .. fixed .. ")") end
end
end)
end
local ncParts, ncChar, ncFail = nil, nil, 0

local function ncExcludeList()
local ex = {}
for _, pl in ipairs(Players:GetPlayers()) do if pl.Character then ex[#ex + 1] = pl.Character end end
for _, n in ipairs({ "Monsters", "Collectibles", "Particles", "Bees", "Planters" }) do
local f = workspace:FindFirstChild(n)
if f then ex[#ex + 1] = f end
end
if F.platform then ex[#ex + 1] = F.platform end
return ex
end

function F.inSolid(pos)
local op = OverlapParams.new()
op.FilterType = Enum.RaycastFilterType.Exclude
op.RespectCanCollide = true
op.FilterDescendantsInstances = ncExcludeList()
local hits = workspace:GetPartBoundsInBox(CFrame.new(pos), Vector3.new(2.2, 3.6, 1.6), op)
for _, h in ipairs(hits) do if h.CanCollide then return true end end
return false
end

function F.unstick(hrp)
local p = hrp.Position
if not F.inSolid(p) then return true end
local cands = {}
for _, dy in ipairs({ 3, 6, 10, 16, 24, 36, 60 }) do cands[#cands + 1] = Vector3.new(0, dy, 0) end
for _, r in ipairs({ 4, 8, 14 }) do
for a = 0, 7 do
local ang = a * math.pi / 4
local off = Vector3.new(math.cos(ang) * r, 0, math.sin(ang) * r)
cands[#cands + 1] = off
cands[#cands + 1] = off + Vector3.new(0, 4, 0)
end
end
table.sort(cands, function(a, b) return a.Magnitude < b.Magnitude end)
for _, off in ipairs(cands) do
if not F.inSolid(p + off) then
hrp.CFrame = CFrame.new(p + off) * (hrp.CFrame - hrp.CFrame.Position)
hrp.AssemblyLinearVelocity = Vector3.zero
return true
end
end
return false
end
local function setNoclip(on)
if on then
local c = lp.Character
if ncParts and ncChar ~= c then ncParts = nil end
if not ncParts then
ncParts, ncChar = {}, c
if c then
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("BasePart") and d.CanCollide then ncParts[#ncParts + 1] = d end
end
end
end
for _, d in ipairs(ncParts) do d.CanCollide = false end
elseif ncParts then

local c = lp.Character
local hrp = c and c:FindFirstChild("HumanoidRootPart")
if hrp and ncChar == c then
local ok, free = pcall(F.unstick, hrp)
if ok and not free then
ncFail = ncFail + 1
if ncFail >= 8 and F.lastSafe and not (F.platform and F.platform.Parent) then
hrp.CFrame = CFrame.new(F.lastSafe + Vector3.new(0, 5, 0))
hrp.AssemblyLinearVelocity = Vector3.zero
ncFail = 0
end
return
end
end
ncFail = 0
for _, d in ipairs(ncParts) do if d.Parent then d.CanCollide = true end end
ncParts, ncChar = nil, nil
end
end
F.ncConn = RunService.Stepped:Connect(function()
if ncParts then
for _, d in ipairs(ncParts) do if d.CanCollide then d.CanCollide = false end end
end
end)
local zoneList, zoneListAt = nil, 0
local function zoneAt(pos)
local now = os.clock()
if not zoneList or now - zoneListAt > 3 then
zoneListAt = now
zoneList = {}
local fz = workspace:FindFirstChild("FlowerZones")
if fz then
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") then zoneList[#zoneList + 1] = z end
end
end
end
for _, z in ipairs(zoneList) do
if z.Parent then
local rel = z.CFrame:PointToObjectSpace(pos)
if math.abs(rel.X) <= z.Size.X / 2 and math.abs(rel.Z) <= z.Size.Z / 2 then return z end
end
end
return nil
end

function F.zoneGap(z, pos)
local rel = z.CFrame:PointToObjectSpace(pos)
local dx = math.max(math.abs(rel.X) - z.Size.X / 2, 0)
local dz = math.max(math.abs(rel.Z) - z.Size.Z / 2, 0)
return math.sqrt(dx * dx + dz * dz)
end
local function goToRun(pos, stop, abort, fast, mode, track)
stop = stop or 3
if not F.sanePos(pos) then return "stuck" end
local _, hrp0 = parts()
if not hrp0 then return "aborted" end
local d0 = flat(hrp0.Position, pos)
local speed = math.clamp(tonumber(cfg.tweenSpeed) or 12, 1, 40) * 5

if fast then speed = type(fast) == "number" and fast or (fast == "scale" and F.TOP_SPEED) or math.clamp(tonumber(cfg.lootTweenSpeed) or 200, 30, 200) end
local limit = os.clock() + math.max(6, d0 / speed * 1.8 + d0 / 12 + 4)
local mark, markT, stuck = hrp0.Position, os.clock(), 0
local targetZone = zoneAt(pos)
local tvel = nil
local lowY = nil
local forceTween = false
local floorAt, floorVal = nil, nil
while true do
if not on() or (abort and abort()) then return "aborted" end
if F.dodging then task.wait(0.1) return "aborted" end
local _, hrp, hum = parts()
if not hrp then return "aborted" end

if track and track.Parent then
local tp = track.Position
lowY = math.min(lowY or tp.Y, tp.Y)
pos = Vector3.new(tp.X, lowY, tp.Z)
end
local d = flat(hrp.Position, pos)
if fast == "scale" then speed = F.scaleSpeed(d) end
if d <= stop and math.abs(hrp.Position.Y - pos.Y) < 14 then return "ok" end
if os.clock() > limit then return "stuck" end


local refZone = targetZone or zoneAt(hrp.Position)
local nearField = refZone ~= nil and F.zoneGap(refZone, hrp.Position) <= 3 and F.zoneGap(refZone, pos) <= 3
local useTween
local outside = targetZone ~= nil and (not nearField or hrp.Position.Y - pos.Y > 10 or pos.Y - hrp.Position.Y > 10)
if fast or mode == "tween" or forceTween or outside then useTween = true
elseif mode == "walk" then useTween = false
else useTween = not nearField end
if useTween then
setNoclip(true)

if not floorAt or (floorAt - pos).Magnitude > 1 then floorAt, floorVal = pos, F.floorY(pos) end
local goalY = pos.Y + (fast and 0.5 or 3)
if floorVal and math.abs(pos.Y - floorVal) <= 14 then goalY = floorVal + F.standHeight() end
local goal = Vector3.new(pos.X, goalY, pos.Z)
local dt = math.min(RunService.Heartbeat:Wait(), 0.1)
local cur = hrp.Position
local delta = goal - cur
local dist = delta.Magnitude


local want = delta.Unit * math.min(speed, math.max(math.sqrt(2 * speed * 10 * dist), 25))
if dist < 0.05 then want = Vector3.zero end
tvel = tvel or Vector3.zero
local blend = 1 - math.exp(-dt * 14)
tvel = tvel:Lerp(want, blend)
local step = tvel.Magnitude * dt
local np = cur + tvel * dt
if dist <= math.max(step, 0.3) then np = goal tvel = Vector3.zero end
hrp.CFrame = CFrame.new(np) * (hrp.CFrame - hrp.CFrame.Position)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
mark, markT = np, os.clock()
else
tvel = nil
setNoclip(false)
applyWalk(hum)
hum:MoveTo(pos)
task.wait(0.1)
if os.clock() - markT >= 0.7 then
if (hrp.Position - mark).Magnitude < 0.8 then
stuck = stuck + 1
hum.Jump = true
if stuck >= 2 then forceTween, stuck = true, 0 limit = os.clock() + 8 end
else
stuck = 0
end
mark, markT = hrp.Position, os.clock()
end
end
end
end

F.mapBox, F.mapBoxAt = nil, 0
function F.sanePos(p)
if typeof(p) ~= "Vector3" or p.X ~= p.X or p.Y ~= p.Y or p.Z ~= p.Z then return false end
if p.Y < -150 or p.Y > 900 then return false end
if os.clock() - F.mapBoxAt > 30 or not F.mapBox then
F.mapBoxAt = os.clock()
local fz = workspace:FindFirstChild("FlowerZones")
if fz then
local x0, x1, z0, z1
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") then
local px, pz = z.Position.X, z.Position.Z
x0 = x0 and math.min(x0, px) or px
x1 = x1 and math.max(x1, px) or px
z0 = z0 and math.min(z0, pz) or pz
z1 = z1 and math.max(z1, pz) or pz
end
end
if x0 and #fz:GetChildren() >= 10 then F.mapBox = { x0, x1, z0, z1 } end
end
end
if PLT.sane(p) and workspace:FindFirstChild("FlowerZones") then return true end
local b = F.mapBox
if not b then return math.abs(p.X) < 5000 and math.abs(p.Z) < 5000 end
local M = 500
return p.X >= b[1] - M and p.X <= b[2] + M and p.Z >= b[3] - M and p.Z <= b[4] + M
end
F.moving = 0
local function goTo(pos, stop, abort, fast, mode, track)
F.moving = (F.moving or 0) + 1
local ok, res = pcall(goToRun, pos, stop, abort, fast, mode, track)
F.moving = math.max(0, (F.moving or 1) - 1)
if not F.keepNoclip then setNoclip(false) end
if not ok then error(res, 0) end
return res
end

local HONEY_ID, TREAT_ID = "1472135114", "2028574353"
local OWNER_KEYS = { "PlayerName", "Owner", "OwnerName", "OwnerId", "UserId", "Player" }
local mineCache = setmetatable({}, { __mode = "k" })
local mineRaw
local function mine(p)
local c = mineCache[p]
local now = os.clock()
if c and now - c[2] < 3 then return c[1] end
local r = mineRaw(p)
mineCache[p] = { r, now }
return r
end
mineRaw = function(p)
for _, k in ipairs(OWNER_KEYS) do
local a = p:GetAttribute(k)
if a ~= nil and type(a) ~= "boolean" and tostring(a) ~= "" then
local x = string.lower(tostring(a))
if x ~= string.lower(lp.Name) and x ~= string.lower(lp.DisplayName) and x ~= tostring(lp.UserId) then return false end
end
end
return true
end
local function squashName(x) return (string.gsub(string.lower(tostring(x)), "[^%w]", "")) end
F.RARE_ITEMS = {
{ "Red Extract", "rareRedExtract" }, { "Blue Extract", "rareBlueExtract" }, { "Oil", "rareOil" }, { "Enzymes", "rareEnzymes" },
{ "Glue", "rareGlue" }, { "Glitter", "rareGlitter" }, { "Star Jelly", "rareStarJelly" }, { "Magic Bean", "rareMagicBean" },
{ "Purple Potion", "rarePurplePotion" }, { "Super Smoothie", "rareSuperSmoothie" }, { "Atomic Treat", "rareAtomicTreat" },
{ "Silver Egg", "rareSilverEgg" }, { "Gold Egg", "rareGoldEgg" }, { "Diamond Egg", "rareDiamondEgg" },
{ "Gifted Silver Egg", "rareGiftedSilverEgg" }, { "Gifted Gold Egg", "rareGiftedGoldEgg" }, { "Gifted Diamond Egg", "rareGiftedDiamondEgg" },
{ "Star Egg", "rareStarEgg" }, { "Mythic Egg", "rareMythicEgg" }, { "Gifted Mythic Egg", "rareGiftedMythicEgg" },
{ "Choose-A-Mythic Egg", "rareChooseAMythicEgg" },
{ "Ticket", "rareTicket" }, { "Tropical Drink", "rareTropicalDrink" }, { "Smooth Dice", "rareSmoothDice" }, { "Loaded Dice", "rareLoadedDice" },
{ "Moon Charm", "rareMoonCharm" }, { "Blueberry", "rareBlueberry" }, { "Strawberry", "rareStrawberry" }, { "Pineapple", "rarePineapple" }, { "Sunflower Seed", "rareSunflowerSeed" },
{ "Robo Pass", "rareRoboPass" }, { "Voucher", "rareVoucher" }, { "Soft Wax", "rareSoftWax" }, { "Hard Wax", "rareHardWax" }, { "Caustic Wax", "rareCausticWax" }, { "Swirled Wax", "rareSwirledWax" },
}

F.OTHER_ITEMS = {}
F.OTHER_WALK = 75
F.otherCache = setmetatable({}, { __mode = "k" })
function F.otherItemOf(p)
local c = F.otherCache[p]
if c ~= nil then return c or nil end
local byId = F.itemById(p, F.OTHER_ITEMS)
if byId then F.otherCache[p] = byId return byId end
local pool = { squashName(p.Name) }
for _, v in pairs(p:GetAttributes()) do
if type(v) == "string" then pool[#pool + 1] = squashName(v) end
end
for _, ch in ipairs(p:GetDescendants()) do pool[#pool + 1] = squashName(ch.Name) end
local best, bl
for _, txt in ipairs(pool) do
for _, it in ipairs(F.OTHER_ITEMS) do
local w = squashName(it[1])
if txt == w or (#w >= 6 and string.find(txt, w, 1, true)) then
if not best or #w > bl then best, bl = it, #w end
end
end
end
if F.texCache[p] then F.otherCache[p] = best or false end
return best
end
local function texOf(p)
local c = F.texCache[p]
if c ~= nil then return c end
local t = {}
if p:IsA("MeshPart") then t[#t + 1] = tostring(p.TextureID) end
for _, ch in ipairs(p:GetDescendants()) do
if ch:IsA("Decal") or ch:IsA("Texture") then t[#t + 1] = tostring(ch.Texture)
elseif ch:IsA("ImageLabel") then t[#t + 1] = tostring(ch.Image)
elseif ch:IsA("MeshPart") then t[#t + 1] = tostring(ch.TextureID) end
end
local k = table.concat(t, " ")
if k ~= "" then F.texCache[p] = k end
return k
end


F.idItem = {}
F.gameIds = 0
function F.resetTokenCaches()
for _, k in ipairs({ "rareCache", "otherCache", "kindCache", "banCache", "damageCache" }) do
if F[k] then for p in pairs(F[k]) do F[k][p] = nil end end
end
end
F.MARKED = { "Marked token", "rareOn" }
F.LISTED = { "Listed rare", "rareOn" }
F.gameBan = {}
function F.loadTokenIds()
local function key(x) return (string.gsub(string.lower(tostring(x)), "[^%w]", "")) end
local byName = {}
for _, it in ipairs(F.RARE_ITEMS) do byName[key(it[1])] = it end
for _, it in ipairs(F.OTHER_ITEMS) do byName[key(it[1])] = it end
for _, n in ipairs({ "Silver", "Gold", "Diamond", "Star", "Mythic" }) do byName[key(n)] = byName[key(n .. "Egg")] end
for _, n in ipairs({ "Silver", "Gold", "Diamond", "Mythic" }) do byName[key("Gifted" .. n)] = byName[key("Gifted" .. n .. "Egg")] end
local known = {
["2495936060"] = "Blue Extract", ["2495935291"] = "Red Extract", ["2545746569"] = "Oil", ["2584584968"] = "Enzymes",
["2504978518"] = "Glue", ["2542899798"] = "Glitter", ["3835877932"] = "Tropical Drink",
}
known["1674871631"], known["2028453802"], known["1952796032"] = "Ticket", "Blueberry", "Pineapple"
known["1952740625"], known["1952682401"] = "Strawberry", "Sunflower Seed"
for id, n in pairs(known) do F.idItem[id] = byName[key(n)] end

for id in string.gmatch("6077173317 8277901755 2863468407 8055428094 8054996680 5144657109 4935580111 3030569073 2319943273 2028603146 1471848094 1471849394 1471850677 4520739302 8277778300 8277780065 8277781666 8277783113 1987253833 1987257040 1987255318 6134473023 2863122826 8310376128 2306224708 2529092020 2676715441", "%d+") do
F.idItem[id] = F.idItem[id] or F.LISTED
end
for id in string.gmatch(tostring(cfg.customRareTex or ""), "%d%d%d%d%d+") do F.idItem[id] = F.MARKED end
task.spawn(function()
pcall(function()
local mod = ReplicatedStorage:WaitForChild("EggTypes", 15)
local lib = require(mod)
local types = lib.GetTypes()
for name, def in pairs(types) do
if type(def) == "table" then
local k = key(name)
if k == "honey" or k == "treat" or k == "royaljelly" then
for field, v in pairs(def) do
local f = string.lower(tostring(field))
if (string.find(f, "icon", 1, true) or string.find(f, "image", 1, true) or string.find(f, "texture", 1, true) or string.find(f, "decal", 1, true)) and (type(v) == "string" or type(v) == "number") then
local id = string.match(tostring(v), "%d%d%d%d%d+")
if id then F.gameBan[id] = true F.idItem[id] = nil end
end
end
end
local it = byName[key(name)] or (def.DisplayName and byName[key(def.DisplayName)]) or (def.Name and byName[key(def.Name)])
if it then
for field, v in pairs(def) do
local f = string.lower(tostring(field))
if (string.find(f, "icon", 1, true) or string.find(f, "image", 1, true) or string.find(f, "texture", 1, true) or string.find(f, "decal", 1, true)) and (type(v) == "string" or type(v) == "number") then
local id = string.match(tostring(v), "%d%d%d%d%d+")
if id and id ~= "1472135114" and id ~= "2028574353" and F.idItem[id] ~= F.MARKED then
F.idItem[id] = it
F.gameIds = F.gameIds + 1
end
end
end
end
end
end
end)
F.resetTokenCaches()
end)
end
function F.itemById(p, list)
for id in string.gmatch(texOf(p), "%d%d%d%d%d+") do
local it = F.idItem[id]
if it then
if it == F.MARKED or it == F.LISTED then if list == F.RARE_ITEMS then return it end
else
for _, x in ipairs(list) do if x == it then return it end end
end
end
end
return nil
end
F.rareCache = setmetatable({}, { __mode = "k" })


function F.rareItemOf(p)
local c = F.rareCache[p]
if c ~= nil then return c or nil end
local byId = F.itemById(p, F.RARE_ITEMS)
if byId then F.rareCache[p] = byId return byId end
local pool = { squashName(p.Name) }
for _, v in pairs(p:GetAttributes()) do
if type(v) == "string" then pool[#pool + 1] = squashName(v) end
end
for _, ch in ipairs(p:GetDescendants()) do pool[#pool + 1] = squashName(ch.Name) end
local best, bl
for _, txt in ipairs(pool) do
for _, it in ipairs(F.RARE_ITEMS) do
local w = squashName(it[1])
if txt == w or (#w >= 6 and string.find(txt, w, 1, true)) then
if not best or #w > bl then best, bl = it, #w end
end
end
end
if F.texCache[p] then F.rareCache[p] = best or false end
return best
end
function F.rareWanted(p)
if not cfg.rareOn then return nil end
local it = F.rareItemOf(p)
if it and cfg[it[2]] == true then return it[1] end
return nil
end



F.DAMAGE_ITEMS = {
{ "Rage", { "rage" } }, { "Focus", { "focus" } }, { "Melody", { "melody" } }, { "Stinger", { "stinger", "sting" } }, { "Precision", { "precision" } },
{ "Flame", { "flame", "flamefuel", "fire" } }, { "Inferno", { "inferno" } }, { "Target Practice", { "targetpractice", "target" } },
{ "Triangulate", { "triangulate", "triangle" } }, { "Tornado", { "tornado" } }, { "Spicy Bee Flame", { "spicybeeflame", "spicy" } },
{ "Photon Beam", { "photonbeam", "photon", "beam" } }, { "Vicious Bee Impale", { "viciousbeeimpale", "spikeimpale", "impale", "spikes", "spike" } },
}
F.damageTex = {}
F.damageCache = setmetatable({}, { __mode = "k" })
function F.damageItemOf(p)
local c = F.damageCache[p]
if c ~= nil then return c or nil end
local pool = { squashName(p.Name) }
for _, v in pairs(p:GetAttributes()) do
if type(v) == "string" then pool[#pool + 1] = squashName(v) end
end
for _, ch in ipairs(p:GetDescendants()) do pool[#pool + 1] = squashName(ch.Name) end
local best, bl
for _, txt in ipairs(pool) do
for _, it in ipairs(F.DAMAGE_ITEMS) do
for _, w in ipairs(it[2]) do
if txt == w or (#w >= 5 and string.find(txt, w, 1, true)) then
if not best or #w > bl then best, bl = it, #w end
end
end
end
end
if F.texCache[p] then F.damageCache[p] = best or false end
return best
end
function F.damageMatch(p, tex)
local it = F.damageItemOf(p)
if it then
if tex and tex ~= "" then
for id in string.gmatch(tex, "%d%d%d%d%d+") do F.damageTex[id] = it[1] end
end
return it[1]
end
if tex and tex ~= "" then
for id in string.gmatch(tex, "%d%d%d%d%d+") do
if F.damageTex[id] then return F.damageTex[id] end
end
end
return nil
end
F.loadTokenIds()

local function isRareToken(p)
return F.rareItemOf(p) ~= nil
end
local function isBabyLove(p, tex, low)
if string.find(low, "babylove", 1, true) then return true end
if string.find(tex, "1472256444", 1, true) then return true end
local id = string.gsub(tostring(cfg.babyLoveId or ""), "%D", "")
if id ~= "" and string.find(tex, id, 1, true) then return true end
for _, v in pairs(p:GetAttributes()) do
if type(v) == "string" and string.find(squashName(v), "babylove", 1, true) then return true end
end
for _, ch in ipairs(p:GetDescendants()) do
if string.find(squashName(ch.Name), "babylove", 1, true) then return true end
end
return false
end
local function kindOf(p)
local c = F.kindCache[p]
if c then return c end
local tex = texOf(p)
local low = squashName(p.Name)
local k = "ability"
if isBabyLove(p, tex, low) then
k = "babylove"
elseif isRareToken(p) or F.rareItemOf(p) then
k = "rare"
elseif F.otherItemOf(p) then
k = "other"
elseif F.damageMatch(p, tex) then
k = "damage"
elseif string.find(tex, HONEY_ID, 1, true) or string.find(low, "honey", 1, true) then
k = "honey"
elseif string.find(tex, TREAT_ID, 1, true) or string.find(low, "treat", 1, true) then
k = "treat"
end
if tex ~= "" then F.kindCache[p] = k end
return k
end

local function isDrop(p, k)
return k == "rare"
end


F.trk = setmetatable({}, { __mode = "k" })
function F.isCollecting(p, checkRise)
local ok, res = pcall(function()
local y, sz, tr = p.Position.Y, p.Size.Magnitude, p.Transparency
local t = F.trk[p]
if not t then F.trk[p] = { y = y, sz = sz, tr = tr } return false end
if t.flag then return true end
if y < t.y then t.y = y end
if sz > t.sz then t.sz = sz end
if tr < t.tr then t.tr = tr end

if math.abs(p.Orientation.Z) > 1 then return true end
if sz < t.sz * 0.6 or tr - t.tr > 0.3 then t.flag = true return true end
return y - t.y > 3
end)
return ok and res or false
end
local function tokenPart(c)
if c:IsA("BasePart") then return c end
if c:IsA("Model") then return c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", true) end
return nil
end
F.firstSeen = setmetatable({}, { __mode = "k" })
F.texReg = {}
function F.texBusy(p)
local id = string.match(texOf(p), "%d%d%d%d%d+")
if not id then return true end
local reg = F.texReg[id]
if not reg then return false end
local now, n = os.clock(), 0
for q, t in pairs(reg) do
if q.Parent and now - t < 20 then n = n + 1 end
end
return n >= 5
end


F.lockUntil = 0

F.logged, F.logLines = {}, {}
F.noTouch = setmetatable({}, { __mode = "k" })
function F.logToken(p)
local tex = texOf(p)
if tex == "" or F.logged[tex] then return end
F.logged[tex] = true
local it = F.rareItemOf(p) or F.otherItemOf(p)
F.logLines[#F.logLines + 1] = tex .. " | " .. (F.isBannedToken(p) and "banned" or kindOf(p)) .. (it and (" | " .. it[1]) or "") .. " | name=" .. p.Name
if FHK.canFile then pcall(writefile, FHK.FOLDER .. "/token_log.txt", table.concat(F.logLines, "\n")) end
end
function F.lockAbility(secs) F.lockUntil = math.max(F.lockUntil, os.clock() + (tonumber(secs) or 0)) end
function F.abilityLocked()
if hopping then return true end
if F.lock then return false end 
return os.clock() < F.lockUntil
end
task.spawn(function()
local lastSprout, missing = nil, 0
while not shuttingDown do
task.wait(0.1)
if on() then
pcall(function()
local now = os.clock()
local fn = genv.__FH_sproutPos
if fn then
local sp = fn()
if sp then
if lastSprout and flat(sp, lastSprout) > 30 then F.lockAbility(2) end
lastSprout, missing = sp, 0
elseif lastSprout then
missing = missing + 1
F.lockAbility(0.5)
if missing >= 2 then F.lockAbility(2) lastSprout, missing = nil, 0 end
end
end
local folder = workspace:FindFirstChild("Collectibles")
if not folder then return end
for _, c in ipairs(folder:GetChildren()) do
local p = tokenPart(c)
if p then
do
local tid = string.match(texOf(p), "%d%d%d%d%d+")
if tid then
local reg = F.texReg[tid]
if not reg then reg = setmetatable({}, { __mode = "k" }) F.texReg[tid] = reg end
if not reg[p] then reg[p] = F.firstSeen[p] or now end
end
end
if not F.firstSeen[p] then
F.firstSeen[p] = now
elseif now - F.firstSeen[p] > 0.2 and F.isBannedToken then
if F.isBannedToken(p) then
if p.CanTouch then p.CanTouch = false F.noTouch[p] = true end
elseif F.noTouch[p] then
p.CanTouch, F.noTouch[p] = true, nil
end
F.logToken(p)
end
end
end
end)
end
end
end)

task.spawn(function()
local folder = workspace:WaitForChild("Collectibles", 30)
if not folder or shuttingDown then return end
local t0 = os.clock()
for _, c in ipairs(folder:GetChildren()) do
local p = tokenPart(c)
if p and not F.firstSeen[p] then F.firstSeen[p] = t0 - 1.5 end
end
F.colConn = folder.ChildAdded:Connect(function(c)
local p = tokenPart(c)
if p and not F.firstSeen[p] then F.firstSeen[p] = os.clock() end
end)
end)


F.banCache = setmetatable({}, { __mode = "k" })
F.banTex = {}
for id in string.gmatch(tostring(cfg.bannedTex or ""), "%d%d%d%d%d+") do F.banTex[id] = true end
F.HASTE_ID = "65867881"
F.JELLY_ID = "1471882621"
F.BAN_WORDS = { "honey", "royaljelly", "royal", "jelly", "haste", "treat", "ghost" }
function F.isBannedToken(p)
local c = F.banCache[p]
if c ~= nil then return c end
local k = kindOf(p)
if k == "babylove" then return false end
local tex = texOf(p)
local banned = (k == "honey" or k == "treat")
local isReward = F.rareItemOf(p) ~= nil or F.otherItemOf(p) ~= nil
if not isReward then
for id in string.gmatch(tex, "%d%d%d%d%d+") do
if id == F.JELLY_ID or F.gameBan[id] then banned = true break end
end
end
if not banned and tex ~= "" then
-- explicit bans (banNearest / your banned list) apply to every token, rewards included
for id in string.gmatch(tex, "%d%d%d%d%d+") do
if F.banTex[id] then banned = true break end
end
end
if not banned and tex ~= "" then
banned = string.find(tex, HONEY_ID, 1, true) ~= nil or string.find(tex, TREAT_ID, 1, true) ~= nil or string.find(tex, F.HASTE_ID, 1, true) ~= nil
end
if not banned and not isReward then
local pool = { squashName(p.Name) }
for _, v in pairs(p:GetAttributes()) do
if type(v) == "string" then pool[#pool + 1] = squashName(v) end
end
for _, ch in ipairs(p:GetDescendants()) do pool[#pool + 1] = squashName(ch.Name) end
for _, txt in ipairs(pool) do
for _, w in ipairs(F.BAN_WORDS) do
if string.find(txt, w, 1, true) then banned = true break end
end
if banned then break end
end
end
if banned and not isReward and tex ~= "" then
for id in string.gmatch(tex, "%d%d%d%d%d+") do F.banTex[id] = true end
end
if tex ~= "" then F.banCache[p] = banned end
return banned
end

function F.banNearest()
local _, hrp = parts()
if not hrp then return "no character" end
local folder = workspace:FindFirstChild("Collectibles")
if not folder then return "no Collectibles folder in this server" end
local best, bd
for _, c in ipairs(folder:GetChildren()) do
local p = tokenPart(c)
if p and p.Parent then
local d = (p.Position - hrp.Position).Magnitude
if d <= 40 and (not best or d < bd) then best, bd = p, d end
end
end
if not best then return "no token within 40 studs" end
local tex = texOf(best)
local added = {}
for id in string.gmatch(tex, "%d%d%d%d%d+") do
if not F.banTex[id] then F.banTex[id] = true added[#added + 1] = id end
end
if #added == 0 then return "nothing new to ban (" .. (tex ~= "" and tex or "no texture found") .. ")" end
cfg.bannedTex = (cfg.bannedTex ~= "" and (cfg.bannedTex .. ",") or "") .. table.concat(added, ",")
F.banCache = setmetatable({}, { __mode = "k" })
saveCfg()
return "banned texture " .. table.concat(added, ", ")
end
function F.markNearestRare()
local _, hrp = parts()
if not hrp then return "no character" end
local folder = workspace:FindFirstChild("Collectibles")
if not folder then return "no Collectibles folder in this server" end
local best, bd
for _, c in ipairs(folder:GetChildren()) do
local p = tokenPart(c)
if p and p.Parent then
local d = (p.Position - hrp.Position).Magnitude
if d <= 40 and (not best or d < bd) then best, bd = p, d end
end
end
if not best then return "no token within 40 studs" end
local added = {}
for id in string.gmatch(texOf(best), "%d%d%d%d%d+") do
if F.idItem[id] ~= F.MARKED then
F.idItem[id] = F.MARKED
F.banTex[id] = nil
added[#added + 1] = id
end
end
if #added == 0 then return "nothing new to mark" end
cfg.customRareTex = (cfg.customRareTex ~= "" and (cfg.customRareTex .. ",") or "") .. table.concat(added, ",")
F.resetTokenCaches()
saveCfg()
return "marked as rare: " .. table.concat(added, ", ")
end
function F.clearMarks()
cfg.customRareTex = ""
for id, it in pairs(F.idItem) do if it == F.MARKED then F.idItem[id] = nil end end
F.resetTokenCaches()
saveCfg()
return "marked list cleared"
end
function F.clearBans()
cfg.bannedTex = ""
for k in pairs(F.banTex) do F.banTex[k] = nil end
F.banCache = setmetatable({}, { __mode = "k" })
saveCfg()
return "banned list cleared"
end
function F.floorY(pos)
local now = os.clock()
if not F.floorRP or now - (F.floorRPAt or 0) > 1 or F.floorRPPlat ~= F.platform then
F.floorRP, F.floorRPAt, F.floorRPPlat = F.buildFloorRP(), now, F.platform
end
local hit = workspace:Raycast(pos + Vector3.new(0, 2, 0), Vector3.new(0, -400, 0), F.floorRP)
return hit and hit.Position.Y or nil
end
function F.buildFloorRP()
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
rp.RespectCanCollide = true
local ex = {}
for _, pl in ipairs(Players:GetPlayers()) do if pl.Character then ex[#ex + 1] = pl.Character end end
for _, n in ipairs({ "Monsters", "Collectibles", "Bees", "Particles" }) do
local f = workspace:FindFirstChild(n)
if f then ex[#ex + 1] = f end
end
if F.platform then ex[#ex + 1] = F.platform end
rp.FilterDescendantsInstances = ex
return rp
end

function F.standHeight()
local _, hrp, hum = parts()
if hrp and hum and hum.HipHeight > 0 then return hum.HipHeight + hrp.Size.Y / 2 end
return 3
end
F.FIELD_ONLY = { ["Blueberry"] = true, ["Strawberry"] = true, ["Pineapple"] = true, ["Sunflower Seed"] = true }
local function tokensNear(center, radius, skipHT, maxDy, dropsOnly, noAb)
local out = {}
local _, myHrp = parts()
local myZone = myHrp and zoneAt(myHrp.Position)
local folder = workspace:FindFirstChild("Collectibles")
if not folder then return out end
for _, c in ipairs(folder:GetChildren()) do
local p = tokenPart(c)
if p and p.Parent then
local pos = p.Position
if flat(pos, center) <= radius and math.abs(pos.Y - center.Y) <= (maxDy or 30) and mine(p) and not blockedNow(p) and not F.isBannedToken(p) then
local k = kindOf(p)
local unkReward = false
local ri = k == "rare" and F.rareItemOf(p)
local okTok = not F.isCollecting(p) and p.Transparency <= 0.5
if okTok and F.touchedAt[p] and os.clock() - F.touchedAt[p] < 1 then okTok = false end

if okTok and (k == "rare" or k == "other") then
F.fyCache = F.fyCache or setmetatable({}, { __mode = "k" })
local fc, nowF = F.fyCache[p], os.clock()
local fy
if fc and nowF - fc.at < 1 and math.abs(fc.x - pos.X) < 1 and math.abs(fc.z - pos.Z) < 1 then
fy = fc.y or nil
else
fy = F.floorY(pos)
F.fyCache[p] = { y = fy or false, x = pos.X, z = pos.Z, at = nowF }
end
if fy and pos.Y - fy > 12 then okTok = false end
end
okTok = okTok and not (ri and cfg[ri[2]] == false) and not (skipHT and (k == "honey" or k == "treat"))

if okTok and k == "babylove" and not F.babyOK then okTok = false end
if okTok and ri and F.FIELD_ONLY[ri[1]] then okTok = myZone ~= nil and zoneAt(pos) == myZone end

do
local now2 = os.clock()
local fs = F.firstSeen[p]

if okTok and k == "ability" and (not fs or (texOf(p) == "" and now2 - fs < 4)) then okTok = false end
end
if okTok and noAb and (k == "ability" or k == "damage") then okTok = false end
if okTok and (dropsOnly or F.abilityLocked()) then okTok = (k == "rare") or (k == "other") or (k == "babylove" and F.babyOK == true and not hopping) end
if okTok then
out[#out + 1] = { part = p, pos = pos, kind = k, rare = (k == "rare") and F.rareWanted(p) or nil, other = (k == "other") or nil }
end
end
end
end
return out
end
local function countToken() cfg.session.tokens = (cfg.session.tokens or 0) + 1 end
function F.rewardUp(center)
if not center then return false end
for _, tk in ipairs(tokensNear(center, 90, false, 60, true)) do
if tk.kind == "rare" or tk.kind == "other" then return true end
end
return false
end

function F.touchToken(p, abort, maxd, walk, quick)
local t0 = os.clock()
local y0 = p.Position.Y
local fired = 0
F.moving = (F.moving or 0) + 1
local ok = pcall(function()
while p.Parent and os.clock() - t0 < 0.7 do
if p.Position.Y - y0 > 2.5 or F.isCollecting(p, true) then break end
if not on() or (abort and abort()) then break end
local _, hrp = parts()
if not hrp then break end
local tp = p.Position
if (hrp.Position - tp).Magnitude > (maxd or 40) then break end
if walk then
local _, _, hum = parts()
if hum then hum:MoveTo(tp) end
else

setNoclip(true)
local ty = math.min(tp.Y, y0) + 1
local fy = F.floorY(tp)
if fy and tp.Y - fy <= 14 then ty = fy + F.standHeight() end
hrp.CFrame = CFrame.new(tp.X, ty, tp.Z) * (hrp.CFrame - hrp.CFrame.Position)
hrp.AssemblyLinearVelocity = Vector3.zero
end
if firetouchinterest then pcall(function() firetouchinterest(hrp, p, 0) firetouchinterest(hrp, p, 1) end) end
fired = fired + 1

if quick and fired >= 2 then break end
RunService.Heartbeat:Wait()
end
end)
F.moving = math.max(0, (F.moving or 1) - 1)
setNoclip(false)
return (not p.Parent) or (quick and fired >= 2) or false
end

function F.centerTouch(p, abort)
local _, hrp = parts()
if not hrp or not p.Parent then return end
local rot = hrp.CFrame - hrp.CFrame.Position
setNoclip(true)
pcall(function()
-- one clean hit: land dead centre on the token, touch, and stay there (no stepping off and back)
for _ = 1, 2 do
if not p.Parent or F.isCollecting(p) or (abort and abort()) then break end
local _, h = parts()
if not h then break end
h.CFrame = CFrame.new(p.Position) * rot
h.AssemblyLinearVelocity = Vector3.zero
if firetouchinterest then pcall(function() firetouchinterest(h, p, 0) end) end
RunService.Heartbeat:Wait()
end
local _, h = parts()
if h and p.Parent and firetouchinterest then pcall(function() firetouchinterest(h, p, 1) end) end
end)
setNoclip(false)
end
F.touchedAt = setmetatable({}, { __mode = "k" })
function F.touchOnce(p)
local _, hrp = parts()
if hrp and firetouchinterest then pcall(function() firetouchinterest(hrp, p, 0) firetouchinterest(hrp, p, 1) end) end
F.touchedAt[p] = os.clock()
end
F.fails = setmetatable({}, { __mode = "k" })
function F.failBlock(p, secs, lim)
F.fails[p] = (F.fails[p] or 0) + 1
block(p, F.fails[p] >= lim and 600 or secs)
end
F.ROUTE_WIDTH = 30
F.ROUTE_MAX = 10
F.ROUTE_SPEED = 200
F.TOP_SPEED = 200
F.MIN_SPEED = 125
-- rank 21+: every 5 studs closer = 5 slower (min 125), every 5 studs farther = 5 faster (max 200)
function F.scaleSpeed(dist)
return math.clamp(F.MIN_SPEED + math.floor(dist / 5) * 5, F.MIN_SPEED, F.TOP_SPEED)
end
F.RARE_SPEED = 300 -- rank 1-20: straight fast tween, no route
F.ROUTE_DWELL = 4
-- tokens that sit near the straight line between me and the target, nearest first
function F.routeWaypoints(tok)
local _, hrp = parts()
if not hrp then return {} end
local a, b = hrp.Position, tok.pos
local ab = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
local len = ab.Magnitude
if len < 6 then return {} end
local dir = ab.Unit
local out = {}
local looting = F.inLoot or (F.lootCenter ~= nil and os.clock() < (F.lootUntil or 0)) or F.sprLooting or F.abilityLocked()
for _, t in ipairs(tokensNear((a + b) / 2, len / 2 + F.ROUTE_WIDTH, false, 40, nil, looting)) do
if t.part ~= tok.part and not (looting and (t.kind == "ability" or t.kind == "damage")) then
local rel = Vector3.new(t.pos.X - a.X, 0, t.pos.Z - a.Z)
local along = rel:Dot(dir)
local side = (rel - dir * along).Magnitude
if along > 2 and along < len - 2 and side <= F.ROUTE_WIDTH then
out[#out + 1] = { part = t.part, along = along }
end
end
end
table.sort(out, function(x, y) return x.along < y.along end)
while #out > F.ROUTE_MAX do table.remove(out) end
return out
end
-- tween to the far token in one continuous run, flying through every token on the way
F.ROUTE_REPLAN = 0.1
-- tween to the far token, re-checking the route every F.ROUTE_REPLAN seconds so tokens that spawn
-- on the way (or right next to me, during sprouts) are picked up instead of missed
function F.routeFly(tok, abort)
local speed = F.TOP_SPEED
local result = "ok"
F.moving = (F.moving or 0) + 1
setNoclip(true)
pcall(function()
local deadline = os.clock() + 8
local done = setmetatable({}, { __mode = "k" })
local part, last, planAt = nil, true, 0
local gy, gyAt, gyX, gyZ, gyPart
while true do
local now = os.clock()
if not on() or (abort and abort()) then result = "aborted" return end
if now > deadline then result = "stuck" return end
if not tok.part.Parent then return end
local _, hrp = parts()
if not hrp then result = "aborted" return end

if not part or not part.Parent or done[part] or now - planAt >= F.ROUTE_REPLAN then
planAt = now
part, last = tok.part, true
local best, bd = nil, 1e18
if F.sprFast then
for _, t in ipairs(tokensNear(hrp.Position, 14, false, 40, nil, false)) do
if t.part ~= tok.part and not done[t.part] and not F.isCollecting(t.part) then
local d = (t.pos - hrp.Position).Magnitude
if d < bd then best, bd = t.part, d end
end
end
end
if best then
part, last = best, false
else
for _, e in ipairs(F.routeWaypoints(tok)) do
if not done[e.part] and e.part.Parent and not F.isCollecting(e.part) then part, last = e.part, false break end
end
end
end

local tp = part.Position
if gyPart ~= part or not gyAt or now - gyAt > 0.3 or math.abs(tp.X - gyX) > 1 or math.abs(tp.Z - gyZ) > 1 then
gy = tp.Y + 0.5
local fy = F.floorY(tp)
if fy and tp.Y - fy <= 14 then gy = fy + F.standHeight() end
gyPart, gyAt, gyX, gyZ = part, now, tp.X, tp.Z
end
local goal = Vector3.new(tp.X, gy, tp.Z)
local cur = hrp.Position
local delta = goal - cur
local dist = delta.Magnitude
local dt = math.min(RunService.Heartbeat:Wait(), 0.1)
speed = F.scaleSpeed(dist)
local step = speed * dt
local rot = hrp.CFrame - hrp.CFrame.Position
if dist <= math.max(step, 1.5) then
hrp.CFrame = CFrame.new(goal) * rot
hrp.AssemblyLinearVelocity = Vector3.zero
if last then return end
-- sit on the token for a few frames so the server registers the touch
for _ = 1, F.ROUTE_DWELL do
if not part.Parent or F.isCollecting(part) then break end
local _, h = parts()
if not h then break end
h.CFrame = CFrame.new(part.Position.X, goal.Y, part.Position.Z) * rot
h.AssemblyLinearVelocity = Vector3.zero
if firetouchinterest then pcall(function() firetouchinterest(h, part, 0) end) end
RunService.Heartbeat:Wait()
end
local _, h2 = parts()
if h2 and firetouchinterest and part.Parent then pcall(function() firetouchinterest(h2, part, 1) end) end
F.touchedAt[part] = os.clock()
countToken()
done[part] = true
deadline = math.max(deadline, os.clock() + 2)
planAt = 0
else
hrp.CFrame = CFrame.new(cur + delta.Unit * step) * rot
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
end
end)
F.moving = math.max(0, (F.moving or 1) - 1)
setNoclip(false)
return result
end
local function collect(tok, abort)
local p = tok.part
local _, hrp = parts()
if not hrp then return false end
if F.isBannedToken(p) then block(p, 600) return false end
local isOther = tok.kind == "other"
local isRare = tok.kind == "rare" or tok.rare ~= nil
local isDropTok = isRare or tok.kind == "babylove"

if tok.pos.Y - hrp.Position.Y > (isDropTok and 250 or 80) then block(p, isDropTok and 4 or 60) return false end

local protected = isRare or isOther or tok.kind == "babylove"
if not protected and F.abilityLocked() then return false end


local walkIt = false
local tweenSpd = (F.rankOf(tok) <= 20) and F.RARE_SPEED or "scale"
local fastArg = (not walkIt) and tweenSpd or false
local function ab() return (not p.Parent) or F.isCollecting(p) or (not protected and F.abilityLocked()) or (abort and abort()) end
local function halt()
local _, r, hum = parts()
if r and hum and not F.dodging then hum:MoveTo(r.Position) end
end
if walkIt then F.walkOverride = isOther and F.OTHER_WALK or nil end
local okg, res
if not isOther and F.rankOf(tok) > 20 then
okg, res = pcall(F.routeFly, tok, ab)
else
okg, res = pcall(goTo, walkIt and tok.pos or p.Position, walkIt and 2 or 1.2, ab, fastArg, walkIt and "walk" or nil, p)
end
F.walkOverride = nil
if not okg then error(res, 0) end
if not p.Parent then countToken() return true end
if res == "aborted" then
if walkIt then halt() end
if F.isCollecting(p) then countToken() block(p, 30) return true end
return false
end
if isOther and res == "stuck" then

local ok2, r2 = pcall(goTo, tok.pos, 1.2, ab, 150, "tween", p)
if not ok2 then error(r2, 0) end
if not p.Parent then countToken() return true end
if r2 == "aborted" then return false end
walkIt = false
end
if walkIt then
task.wait(0.1)
if not p.Parent then countToken() return true end
local got = F.touchToken(p, ab, 6, true)
halt()
if got or F.isCollecting(p) then countToken() block(p, 30) return true end
F.failBlock(p, isOther and 5 or 10, isOther and 4 or 2)
return false
end


F.centerTouch(p, ab)
if not p.Parent then F.touchedAt[p] = os.clock() countToken() return true end
local function touchAt(kind)
local _, h = parts()
if h and firetouchinterest then pcall(firetouchinterest, h, p, kind) end
end
if tok.rare ~= nil and F.rankOf(tok) <= 20 then
touchAt(0)
local tw = os.clock()
local got = false
for step = 1, 5 do
while os.clock() - tw < step * 0.01 do RunService.Heartbeat:Wait() end
if not p.Parent or F.isCollecting(p) then got = true break end
touchAt(0)
end
touchAt(1)
if not got and p.Parent and not F.isCollecting(p) then
block(p, 0.7)
return false
end
else
touchAt(0)
task.wait()
touchAt(0)
task.wait()
touchAt(1)
end
F.touchedAt[p] = os.clock()
if F.sprFast and not (tok.rare ~= nil and F.rankOf(tok) <= 20) then
task.wait(0.05)
if p.Parent and not F.isCollecting(p) then
pcall(F.touchToken, p, ab, 10, false, true)
end
end
countToken()
return true
end



F.REWARD_GROUPS = {
{ "Gifted Mythic Egg" }, { "Mythic Egg" }, { "Choose-A-Mythic Egg" }, { "Gifted Gold Egg" }, { "Gifted Diamond Egg" },
{ "Star Egg" }, { "Super Smoothie" }, { "Purple Potion" }, { "Atomic Treat" }, { "Star Jelly" }, { "Magic Bean" },
{ "Glue" }, { "Glitter" }, { "Blue Extract", "Red Extract" }, { "Oil" }, { "Enzymes" }, { "Ticket" }, { "Tropical Drink" },
{ "Smooth Dice" }, { "Loaded Dice" }, { "Moon Charm" }, { "Blueberry" }, { "Strawberry" }, { "Pineapple" }, { "Sunflower Seed" },
{ "Silver Egg" }, { "Gold Egg" }, { "Diamond Egg" }, { "Gifted Silver Egg" },
}
F.REWARD_RANK = {}
for i, g in ipairs(F.REWARD_GROUPS) do
for _, n in ipairs(g) do F.REWARD_RANK[n] = i end
end
function F.rewardScore(tk)
local rank = 100
if tk.kind == "ability" then rank = 0 end
local ri = F.rareItemOf(tk.part)
if ri then rank = F.REWARD_RANK[ri[1]] or 99
elseif tk.rare then rank = 99 end
local fs = F.firstSeen[tk.part] or os.clock()
return rank * 1e8 + fs
end
F.TOKEN_LIFE = 3
F.AGE_W = 100
F.TOP_WAIT = 0.05
F.NEW_AGE = 0.3
F.LATE_MARGIN = 0.5
function F.rankOf(tk)
if tk.kind == "ability" then return 0 end
local ri = F.rareItemOf(tk.part)
if ri then return F.REWARD_RANK[ri[1]] or 99 end
if tk.rare then return 99 end
return 100
end
function F.topRare()
local _, hrp = parts()
if not hrp then return nil end
local best, bd = nil, 1e18
for _, tk in ipairs(tokensNear(hrp.Position, 600, false, 200)) do
if tk.rare then
local rk = F.rankOf(tk)
if rk <= 20 then
local sc = rk * 1e6 + (tk.pos - hrp.Position).Magnitude
if sc < bd then best, bd = tk, sc end
end
end
end
return best
end
function F.hasTopRare()
local now = os.clock()
if now - (F.topAt or 0) < 0.1 then return F.topHas end
F.topAt = now
F.topHas = F.topRare() ~= nil
return F.topHas
end
-- ===== persistent sprout route =====
-- Builds ONE route through the tokens (best value per second) and keeps it. New tokens are only
-- inserted where they cost the least extra time, and only if they don't drag the rewards/sec down.
-- The route is never thrown away and rebuilt, so you don't zig-zag when something new spawns.
F.RT_SPEED = 160 -- studs/sec, only used to estimate the route (real speed is F.scaleSpeed)
F.RT_DWELL = 0.07 -- estimated seconds spent touching each token
F.RT_SCAN = 0.1 -- how often new tokens are looked for and inserted
F.RT_KEEP = 0.9 -- a new token must keep at least this fraction of the route's current value/sec
F.RT_LIFE = 4 -- ordinary tokens are skipped if they would despawn before the route reaches them
F.RT_HEAD_MAX = 2.5 -- give up on a single token after this many seconds
function F.rtValue(tk)
local rk = F.rankOf(tk)
if rk <= 20 then return 10 end
if rk < 100 then return 5 end
if tk.other then return 3 end
return 1
end
function F.rtInsert(rt, inRt, tk, from, now)
local part = tk.part
local v = F.rtValue(tk)
if v >= 10 then
-- priority 1-20: goes before every 21+ token (after other 1-20 ones already queued)
local at = 1
while rt[at] and rt[at].v >= 10 do at = at + 1 end
table.insert(rt, at, { part = part, v = v })
inRt[part] = true
return true
end
local spd = F.RT_SPEED
local p = tk.pos
local n = #rt
local arr, prevp, T, V = {}, from, 0, 0
for i, e in ipairs(rt) do
local ep = e.part.Position
T = T + (ep - prevp).Magnitude / spd + F.RT_DWELL
arr[i] = T
V = V + e.v
prevp = ep
end
local bestI, bestAdd, bestPrev, bestPrevT = nil, 1e18, from, 0
prevp = from
for i = 1, n + 1 do
local nxt = rt[i] and rt[i].part.Position
local add = (p - prevp).Magnitude / spd + F.RT_DWELL
if nxt then add = add + (nxt - p).Magnitude / spd - (nxt - prevp).Magnitude / spd end
if add < bestAdd then bestI, bestAdd, bestPrev, bestPrevT = i, add, prevp, (i > 1 and arr[i - 1] or 0) end
prevp = nxt
end
if not bestI then return false end
if v <= 1 then
local fs = F.firstSeen[part]
local age = fs and (now - fs) or 0
if age + bestPrevT + (p - bestPrev).Magnitude / spd > F.RT_LIFE then return false end
end
if n > 0 and T > 0 and bestAdd > 0.12 then
if (V + v) / (T + bestAdd) < (V / T) * F.RT_KEEP then return false end
end
table.insert(rt, bestI, { part = part, v = v })
inRt[part] = true
return true
end
function F.routeRun(center, abort)
local top = F.topRare()
if top and flat(top.pos, center) > 60 then
F.tok = top
collect(top, abort)
F.tok = nil
return true
end
local rt = {}
local inRt = setmetatable({}, { __mode = "k" })
local tries = setmetatable({}, { __mode = "k" })
local ran = false
local scanAt, t0 = 0, os.clock()
local headPart, headSince
local gy, gyAt, gyX, gyZ, gyPart
F.moving = (F.moving or 0) + 1
setNoclip(true)
local okR, errR = pcall(function()
while true do
local now = os.clock()
if not on() or (abort and abort()) then return end
if F.dodging then task.wait(0.1) return end
if now - t0 > 30 then return end
local _, hrp = parts()
if not hrp then return end

if now >= scanAt or #rt == 0 then
scanAt = now + F.RT_SCAN
for i = #rt, 1, -1 do
local e = rt[i]
if not e.part.Parent or F.isCollecting(e.part) or blockedNow(e.part) then
inRt[e.part] = nil
table.remove(rt, i)
end
end
if F.hasTopRare() then
local tp0 = F.topRare()
if tp0 and not inRt[tp0.part] and flat(tp0.pos, center) > 60 then return end
end
local cands = {}
for _, tk in ipairs(tokensNear(center, 100, true, 30, false, false)) do
if not inRt[tk.part] then
tk.rtScore = F.rtValue(tk) / ((tk.pos - hrp.Position).Magnitude + 10)
cands[#cands + 1] = tk
end
end
table.sort(cands, function(a, b) return a.rtScore > b.rtScore end)
for _, tk in ipairs(cands) do F.rtInsert(rt, inRt, tk, hrp.Position, now) end
end
if #rt == 0 then return end

local e = rt[1]
local part = e.part
if headPart ~= part then headPart, headSince = part, now end
if now - headSince > F.RT_HEAD_MAX then
block(part, 4)
inRt[part] = nil
table.remove(rt, 1)
headPart = nil
else
local tp = part.Position
if gyPart ~= part or not gyAt or now - gyAt > 0.3 or math.abs(tp.X - gyX) > 1 or math.abs(tp.Z - gyZ) > 1 then
gy = tp.Y + 0.5
local fy = F.floorY(tp)
if fy and tp.Y - fy <= 14 then gy = fy + F.standHeight() end
gyPart, gyAt, gyX, gyZ = part, now, tp.X, tp.Z
end
local goal = Vector3.new(tp.X, gy, tp.Z)
local cur = hrp.Position
local delta = goal - cur
local dist = delta.Magnitude
local dt = math.min(RunService.Heartbeat:Wait(), 0.1)
local step = F.scaleSpeed(dist) * dt
local rot = hrp.CFrame - hrp.CFrame.Position
if dist <= math.max(step, 1.5) then
hrp.CFrame = CFrame.new(goal) * rot
hrp.AssemblyLinearVelocity = Vector3.zero
for _ = 1, F.ROUTE_DWELL do
if not part.Parent or F.isCollecting(part) then break end
local _, h = parts()
if not h then break end
h.CFrame = CFrame.new(part.Position.X, goal.Y, part.Position.Z) * rot
h.AssemblyLinearVelocity = Vector3.zero
if firetouchinterest then pcall(function() firetouchinterest(h, part, 0) end) end
RunService.Heartbeat:Wait()
end
local _, h2 = parts()
if h2 and firetouchinterest and part.Parent then pcall(function() firetouchinterest(h2, part, 1) end) end
F.touchedAt[part] = os.clock()
ran = true
if not part.Parent or F.isCollecting(part) then
countToken()
else
tries[part] = (tries[part] or 0) + 1
if tries[part] >= 2 then block(part, 5) end
end
inRt[part] = nil
table.remove(rt, 1)
headPart = nil
else
hrp.CFrame = CFrame.new(cur + delta.Unit * step) * rot
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
end
end
end)
F.moving = math.max(0, (F.moving or 1) - 1)
setNoclip(false)
if not okR then error(errR, 0) end
return ran
end

local function sweep(center, radius, skipHT, abort, maxDy, dropsOnly, lootMode, allowTop)
local _, hrp = parts()
if not hrp then return false, false end
if allowTop then
local top = F.topRare()
if top then
F.tok = top
local got = collect(top, abort)
F.tok = nil
return true, got
end
end
local best, bd = nil, 1e18
local bestB, bdB = nil, 1e18
local now = os.clock()
for _, tk in ipairs(tokensNear(center, radius, skipHT, maxDy or 30, dropsOnly, lootMode)) do
if lootMode then
local rank = F.rankOf(tk)
local fs = F.firstSeen[tk.part] or 0
if rank <= 20 then
local sc = rank * 1e8 + fs
if sc < bd then best, bd = tk, sc end
else
local ageB = (fs > 0) and (os.clock() - fs) or 0
local scB = (tk.pos - hrp.Position).Magnitude - F.AGE_W * ageB
if scB < bdB then bestB, bdB = tk, scB end
end
else
local sc = F.rewardScore(tk)
if sc < bd then best, bd = tk, sc end
end
end
local t = best or bestB
F.tok = t
if not t then return false, false end
local abortT = abort
if allowTop and t == bestB then
abortT = function() return (abort and abort()) or F.hasTopRare() end
end
local got = collect(t, abortT)
F.tok = nil
task.wait(tonumber(cfg.tokenGap) or 0.022)
return true, got
end

local function rootOf(m) return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart") end
local function monsterDead(m)
return genv.__FH_dead(m) or F.killed[m] == true
end
local function findTarget(below)
if not below then
if F.lock and not monsterDead(F.lock.m) then return F.lock end
F.lock = nil
end
local ms = workspace:FindFirstChild("Monsters")
if not ms then return nil end
local list = ms:GetChildren()
if cfg.hopVic and (not below or below > 2) then
for _, m in ipairs(list) do
if string.find(m.Name, "Vicious Bee", 1, true) and rootOf(m) and not monsterDead(m) then
local ok = FHK.vicCheck(m)
if ok then return { m = m, kind = "vic", label = "Vicious Bee" } end
end
end
end
if cfg.hopWindy and (not below or below > 3) then
for _, m in ipairs(list) do
if string.find(string.lower(m.Name), "windy", 1, true) and rootOf(m) and not monsterDead(m) then
local ok = FHK.windyCheck(m)
if ok then return { m = m, kind = "windy", label = "Windy Bee" } end
end
end
end
if not below and cfg.hopMondo and BOSS.window() then
for _, m in ipairs(list) do
if string.find(string.lower(m.Name), "mondo", 1, true) and rootOf(m) and not monsterDead(m) then return { m = m, kind = "boss", label = "Mondo Chick" } end
end
end
if below then return nil end

for _, key in ipairs({ "tunnel", "king" }) do
for _, b in ipairs(BOSS.LIST) do
if b.key == key then
local want = (key == "tunnel" and cfg.killTunnel) or (key == "king" and cfg.killKing)
if want then
local m = BOSS.alive(b)
if m and rootOf(m) and not monsterDead(m) and BOSS.mine(b, m) then return { m = m, kind = "boss", label = b.label } end
end
end
end
end
return nil
end
local function groundBelow(pos)
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
local ex = {}
if lp.Character then ex[#ex + 1] = lp.Character end
local ms = workspace:FindFirstChild("Monsters")
if ms then ex[#ex + 1] = ms end
local cl = workspace:FindFirstChild("Collectibles")
if cl then ex[#ex + 1] = cl end
if F.platform then ex[#ex + 1] = F.platform end
rp.FilterDescendantsInstances = ex
local hit = workspace:Raycast(pos, Vector3.new(0, -400, 0), rp)
if hit then return Vector3.new(pos.X, hit.Position.Y, pos.Z) end
return pos
end

local function hasClearance(top)
local op = OverlapParams.new()
op.FilterType = Enum.RaycastFilterType.Exclude
local ex = {}
if lp.Character then ex[#ex + 1] = lp.Character end
for _, n in ipairs({ "Monsters", "Collectibles", "Particles", "Bees", "Planters" }) do
local f = workspace:FindFirstChild(n)
if f then ex[#ex + 1] = f end
end
op.FilterDescendantsInstances = ex
local hits = workspace:GetPartBoundsInBox(CFrame.new(top + Vector3.new(0, 4, 0)), Vector3.new(14, 7, 14), op)
for _, h in ipairs(hits) do
if h.CanCollide then return false end
end
return true
end
local function removePlatform()
if F.conn then pcall(function() F.conn:Disconnect() end) F.conn = nil end
if F.platform then
pcall(function() F.platform.CanCollide = false end)
pcall(function() F.platform:Destroy() end)
F.platform = nil
end
F.excursion = false
end
local function makePlatform(m, extra, skipClear)
extra = extra or 0
local r = rootOf(m)
if not r then return nil end
local top = r.Position + Vector3.new(0, 5 + extra, 0)
if not skipClear and not hasClearance(top) then return nil end
local plat = Instance.new("Part")
plat.Name = "FH_Platform"
plat.Anchored = true
plat.CanCollide = true
plat.CanTouch = false
plat.CanQuery = false
plat.CastShadow = false
plat.Transparency = 1
plat.Size = Vector3.new(14, 1, 14)
plat.CFrame = CFrame.new(top - Vector3.new(0, 0.5, 0))
plat.Parent = workspace
F.platform = plat
F.conn = RunService.Heartbeat:Connect(function(dt)
if not plat.Parent then return end
local rr = rootOf(m)
if not rr or monsterDead(m) then return end
local goal = CFrame.new(rr.Position + Vector3.new(0, 4.5 + extra, 0))
plat.CFrame = plat.CFrame:Lerp(goal, math.clamp(dt * 6, 0, 1))
if not F.excursion then
local _, hrp = parts()
if hrp then
local want = plat.Position + Vector3.new(0, 3.5, 0)
local np = hrp.Position:Lerp(want, math.clamp(dt * 10, 0, 1))
hrp.CFrame = CFrame.new(np) * (hrp.CFrame - hrp.CFrame.Position)
hrp.AssemblyLinearVelocity = Vector3.zero
end
end
end)
return plat
end
local function lootWaitFor(kind)
if kind == "vic" then return 6 end
if kind == "windy" then return cfg.windyWait or 20 end
return 60
end
local lastIntAt, lastInt = 0, false
local function interrupt()
if F.inLoot and os.clock() - (F.inLootAt or 0) < 60 then return false end
if os.clock() - lastIntAt > 0.5 then
lastIntAt = os.clock()
lastInt = findTarget() ~= nil
end
return lastInt
end
local function lootAround(center, secs, skipHT, dropsOnly)
F.inLoot, F.inLootAt = true, os.clock()
local untilT = os.clock() + secs
local hardEnd = os.clock() + math.max(secs * 3, 60)
local quietSince = os.clock()
local gotAny = false
F.lootCenter, F.lootUntil, F.lootSkip = center, untilT, skipHT
while on() and os.clock() < F.lootUntil and os.clock() < hardEnd do
if interrupt() then return end
local _, hrp = parts()
if not hrp then return end
setAct("Loot", string.format("%ds", math.max(0, math.ceil(F.lootUntil - os.clock()))))
local tried, got = sweep(center, 130, skipHT, interrupt, 60, dropsOnly, true, true)

if tried then quietSince = os.clock() F.lastTokenAt = quietSince gotAny = true
elseif F.rewardUp(center) then quietSince = os.clock() end
local quietLimit = F.sprLooting and (gotAny and 3 or 5) or 2
if os.clock() - quietSince > quietLimit then F.lootUntil = 0 end
if not tried then
if not F.abilityLocked() and flat(hrp.Position, center) > 40 then
goTo(groundBelow(center + Vector3.new(0, 4, 0)), 12, interrupt, nil, "walk")
quietSince = os.clock()
else
task.wait(0.1)
end
end
end
F.lootUntil = 0
F.inLoot = false
F.sprLooting = false
end

F.LM = {
lair = { "kingbeetleslairentrance", "kingbeetleslair" },
tunnelEntrance = { "tunnelbearentrance" },
whiteTunnel = { "whitetunnel" },
converter = { "pineapplepatchinstantconverter", "instantconverter" },
spirit = { "spiritbear" },
windyCloud = { "windybeecloud" },
}
F.lm, F.lmAt = {}, {}
function F.pivotOf(d)
local ok, pos = pcall(function()
if d:IsA("Model") then return d:GetPivot().Position end
if d:IsA("BasePart") then return d.Position end
local sum, n = Vector3.zero, 0
for _, x in ipairs(d:GetDescendants()) do
if x:IsA("BasePart") then sum = sum + x.Position n = n + 1 end
end
if n > 0 then return sum / n end
return nil
end)
return ok and pos or nil
end
function F.topOf(d)
local ok, y = pcall(function()
if d:IsA("Model") then
local cf, size = d:GetBoundingBox()
return cf.Position.Y + size.Y / 2
end
return d.Position.Y + d.Size.Y / 2
end)
return ok and y or nil
end
function F.fieldPos(word)
local fz = workspace:FindFirstChild("FlowerZones")
if not fz then return nil end
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") and string.find(squashName(z.Name), word, 1, true) then return z.Position end
end
return nil
end
function F.scanLM(keys, nearFor)
local ms = workspace:FindFirstChild("Monsters")
local best, n = {}, 0
for _, d in ipairs(workspace:GetDescendants()) do
n = n + 1
if n % 4000 == 0 then task.wait() end
if (d:IsA("Model") or d:IsA("BasePart") or d:IsA("Folder")) and not (ms and d:IsDescendantOf(ms)) and not (lp.Character and d:IsDescendantOf(lp.Character)) then
local nm = squashName(d.Name)
for _, key in ipairs(keys) do
for pri, w in ipairs(F.LM[key]) do
if string.find(nm, w, 1, true) then
local pos = F.pivotOf(d)
if pos then
local near = nearFor and nearFor[key]
local dist = near and (pos - near).Magnitude or 0
local b = best[key]
if not b or pri < b.pri or (pri == b.pri and dist < b.dist) then best[key] = { d = d, pri = pri, dist = dist } end
end
break
end
end
end
end
end
for _, key in ipairs(keys) do F.lm[key] = best[key] and best[key].d or nil end
end
function F.landmark(key, near)
local c = F.lm[key]
if c and c.Parent then return c end
if F.lmAt[key] and os.clock() - F.lmAt[key] < 120 then return nil end
F.lmAt[key] = os.clock()
F.scanLM({ key }, near and { [key] = near } or nil)
return F.lm[key]
end
function F.landmarkReport()
F.lmAt = {}
local pine, pep = F.fieldPos("pineapple"), F.fieldPos("pepper")
F.scanLM({ "lair", "tunnelEntrance", "whiteTunnel", "converter", "spirit", "windyCloud" }, { converter = pine, spirit = pep })
local function fmt(v) return string.format("%.0f, %.0f, %.0f", v.X, v.Y, v.Z) end
local lines = {}
local names = { lair = "King Beetle's Lair Entrance", tunnelEntrance = "Tunnel Bear Entrance", whiteTunnel = "White Tunnel",
converter = "Instant Converter (nearest Pineapple Patch)", spirit = "Spirit Bear", windyCloud = "Windy Bee Cloud" }
for _, key in ipairs({ "lair", "tunnelEntrance", "whiteTunnel", "converter", "spirit", "windyCloud" }) do
local d = F.lm[key]
local pos = d and F.pivotOf(d)
lines[#lines + 1] = names[key] .. ": " .. (pos and (d.Name .. " @ " .. fmt(pos)) or "NOT FOUND")
end
for _, w in ipairs({ "pineapple", "pepper", "mountaintop" }) do
local p = F.fieldPos(w)
lines[#lines + 1] = "field '" .. w .. "': " .. (p and fmt(p) or "NOT FOUND")
end
local text = table.concat(lines, "\n")
print("[FrostHop] boss landmarks:\n" .. text)
return text
end
local function converterPos()
local c = F.conv
if not (c and c.Parent) then
if F.convAt and os.clock() - F.convAt < 90 then return nil end
F.convAt = os.clock()
local _, hrp0 = parts()
local near = F.fieldPos("pineapple") or (hrp0 and hrp0.Position)
F.scanLM({ "converter" }, near and { converter = near } or nil)
c = F.lm.converter
if not c then
for _, d in ipairs(workspace:GetDescendants()) do
if (d:IsA("Model") or d:IsA("BasePart")) and string.find(squashName(d.Name), "ticketconverter", 1, true) then c = d break end
end
end
F.conv = c
if not c then return nil end
end
local pos = F.pivotOf(c)
if not pos then return nil end
return Vector3.new(pos.X, (F.topOf(c) or pos.Y) + 2, pos.Z)
end


function F.converterCorner(toward)
local c = F.conv
if not (c and c.Parent) then return nil end
local list = c:IsA("BasePart") and { c } or c:GetDescendants()
local cand, maxTop = {}, -1e9
for _, d in ipairs(list) do
if d:IsA("BasePart") and d.Size.X >= 4 and d.Size.Z >= 4 and d.CFrame.UpVector.Y > 0.9 then
local top = d.Position.Y + d.Size.Y / 2
cand[#cand + 1] = { d = d, top = top }
if top > maxTop then maxTop = top end
end
end
local best, bestTop
for _, e in ipairs(cand) do
if e.top >= maxTop - 3 then
local col = e.d.Color
local green = col.G > col.R * 1.15 and col.G > col.B * 1.15
if green and (not best or e.top > bestTop or not best.green) then best, bestTop = { d = e.d, green = true }, e.top
elseif not best or (not best.green and e.top > bestTop) then best, bestTop = { d = e.d, green = false }, e.top end
end
end
if not best then return nil end
local d = best.d
local inset = math.min(2, d.Size.X / 4, d.Size.Z / 4)
local ref = toward
if not ref then
local _, hrp = parts()
ref = hrp and hrp.Position or d.Position
end
local pick, pd
for _, sx in ipairs({ -1, 1 }) do
for _, sz in ipairs({ -1, 1 }) do
local w = d.CFrame:PointToWorldSpace(Vector3.new(sx * (d.Size.X / 2 - inset), d.Size.Y / 2, sz * (d.Size.Z / 2 - inset)))
local dist = (Vector3.new(w.X, 0, w.Z) - Vector3.new(ref.X, 0, ref.Z)).Magnitude
if not pd or dist < pd then pick, pd = w, dist end
end
end
return Vector3.new(pick.X, pick.Y + 2, pick.Z)
end
local function tunnelDef()
for _, b in ipairs(BOSS.LIST) do if b.key == "tunnel" then return b end end
end
local function monsterHP(m)
local h = m:FindFirstChildOfClass("Humanoid")
if h and h.MaxHealth > 0 then return h.Health end
for _, d in ipairs(m:GetDescendants()) do
if d:IsA("TextLabel") then
local a = string.match(d.Text, "([%d,]+)%s*/%s*[%d,]+")
if a then
local n = tonumber((string.gsub(a, ",", "")))
if n then return n end
end
end
end
return nil
end

local function monsterHPFrac(m)
local h = m:FindFirstChildOfClass("Humanoid")
if h and h.MaxHealth > 0 then return h.Health / h.MaxHealth end
for _, d in ipairs(m:GetDescendants()) do
if d:IsA("TextLabel") then
local a, b = string.match(d.Text, "([%d,]+)%s*/%s*([%d,]+)")
if a and b then
local x, y = tonumber((string.gsub(a, ",", ""))), tonumber((string.gsub(b, ",", "")))
if x and y and y > 0 then return x / y end
end
end
end
return nil
end
function F.babyAtConverter(cp, abort)
F.babyOK = true
local ok, a, b = pcall(function()
local best
for _, tk in ipairs(tokensNear(cp, 80, false, 80)) do
if tk.kind == "babylove" then best = tk break end
end
if not best then return false, false end
setAct("Tunnel Bear", "collecting Baby Love")
return true, collect(best, abort)
end)
F.babyOK = false
if not ok then error(a, 0) end
return a, b
end

function F.babyGrab(center, abort, plat)
if not cfg.babyLove or hopping then return false end
if not center and not F.lock then return false end
if F.tb and (F.tb.baby or (F.tb.stage or 0) >= 2) then return false end
local _, hrp = parts()
if not hrp then return false end
F.babyOK = true
local ok, did = pcall(function()
local best, bd
for _, tk in ipairs(tokensNear(center or hrp.Position, 160, false, 200)) do
if tk.kind == "babylove" then
local d = (tk.pos - hrp.Position).Magnitude
if not best or d < bd then best, bd = tk, d end
end
end
if not best then return false end
setAct("Baby Love", "collecting")
F.excursion = plat ~= nil
local gotIt = collect(best, abort)
if gotIt and F.tb then F.tb.baby = true end
F.excursion = false
return true
end)
F.babyOK = false
if not ok then error(did, 0) end
return did
end
function F.sproutUp()
local fn = genv.__FH_sproutPos
if not (cfg.hopSprouts and fn) then return false end
if F.sproutBlock and os.clock() < F.sproutBlock then return false end
return fn() ~= nil
end
function F.windyDamageOk(p)
local it = F.damageItemOf(p)
return it ~= nil and (it[1] == "Rage" or it[1] == "Focus" or it[1] == "Vicious Bee Impale")
end
F.KITE_DIST = 30
-- keeps a point inside the field the boss is standing in (no clamp if it is not in a field)
function F.fieldClamp(c, p)
local z = zoneAt(c)
if z then return F.inZone(z, p, p.Y, 6) end
return p
end
function F.kiteAway(m, label, want)
want = want or F.KITE_DIST
local _, h, hum = parts()
local r = rootOf(m)
if not h or not r then return end
local c = r.Position
local away = Vector3.new(h.Position.X - c.X, 0, h.Position.Z - c.Z)
local dist = away.Magnitude
if dist > want + 10 then
if hum then hum:MoveTo(h.Position) end
setAct("Attacking " .. label, "waiting, it is " .. math.floor(dist) .. " studs away")
elseif dist < want then
local dir = dist > 0.1 and away.Unit or Vector3.new(1, 0, 0)
local goal = F.fieldClamp(c, Vector3.new(c.X + dir.X * want, h.Position.Y, c.Z + dir.Z * want))
if hum then hum:MoveTo(goal) end
setAct("Attacking " .. label, "walking straight away, staying " .. want .. " studs back")
else
if hum then hum:MoveTo(h.Position) end
setAct("Attacking " .. label, "holding " .. want .. " studs away")
end
task.wait(0.2)
end
local function kingKite(m)
while on() and not monsterDead(m) do
if os.clock() - (F.preAt or 0) > 0.5 then
F.preAt = os.clock()
if F.sproutUp() then break end
end
F.kiteAway(m, "King Beetle")
end
end

-- my bees: a bee counts as mine only if one of its owner attributes is exactly me
local function isMyBee(b)
for _, k in ipairs(OWNER_KEYS) do
local a = b:GetAttribute(k)
if a ~= nil then
local x = string.lower(tostring(a))
if x == string.lower(lp.Name) or x == string.lower(lp.DisplayName) or x == tostring(lp.UserId) then return true end
end
end
return false
end
-- awake: reads a boolean attribute if the game uses one (Awake / Asleep / Sleeping); otherwise unknown -> not awake
local function isAwakeBee(b)
local aw = b:GetAttribute("Awake")
if type(aw) == "boolean" then return aw end
local asl = b:GetAttribute("Asleep") or b:GetAttribute("Sleeping")
if type(asl) == "boolean" then return not asl end
return false
end
F.beeMaxOwned = F.beeMaxOwned or 0
F.waitBees = F.waitBees or false
function F.beesReady()
local _, hrp = parts()
local folder = workspace:FindFirstChild("Bees")
if not (hrp and folder) then return false end
local total, nearAwake = 0, 0
local sample = nil
for _, b in ipairs(folder:GetChildren()) do
if isMyBee(b) then
total = total + 1
sample = sample or b
local pos = b:IsA("BasePart") and b.Position or (b:IsA("Model") and b:GetPivot().Position)
if pos and flat(pos, hrp.Position) <= 20 and isAwakeBee(b) then nearAwake = nearAwake + 1 end
end
end
if total > F.beeMaxOwned then F.beeMaxOwned = total end
local need = math.min(35, F.beeMaxOwned)
local ready = total > 0 and nearAwake >= need
F.dbg.bees = string.format("%d owned, %d awake within 25 studs, need %d", total, nearAwake, need)
if total == 0 and not F.dbg.beeDump then
F.dbg.beeDump = {}
local kids = folder:GetChildren()
F.dbg.beeDump.folderCount = #kids
for i = 1, math.min(3, #kids) do
local k = kids[i]
local attrs = {}
for n, v in pairs(k:GetAttributes()) do attrs[#attrs + 1] = n .. "=" .. tostring(v) end
F.dbg.beeDump[i] = k.Name .. " (" .. k.ClassName .. ") attrs: " .. table.concat(attrs, ", ")
end
local okS, st = pcall(function() return require(game:GetService("ReplicatedStorage").ClientStatCache):Get() end)
if okS and type(st) == "table" then
local keys = {}
for n, v in pairs(st) do
if string.find(string.lower(tostring(n)), "bee") then keys[#keys + 1] = tostring(n) end
end
F.dbg.beeStatKeys = table.concat(keys, ", ")
end
end
if sample and not F.dbg.beeAttrs then
local names = {}
for n, v in pairs(sample:GetAttributes()) do names[#names + 1] = n .. "=" .. tostring(v) end
F.dbg.beeAttrs = table.concat(names, ", ")
end
return ready
end
function F.beesNearby()
local _, hrp = parts()
local folder = workspace:FindFirstChild("Bees")
if not (hrp and folder) then F.dbg.beeOwned = 0 return false end
local owned, near = 0, 0
for _, b in ipairs(folder:GetChildren()) do
if isMyBee(b) then
owned = owned + 1
local pos = b:IsA("BasePart") and b.Position or (b:IsA("Model") and b:GetPivot().Position)
if pos and flat(pos, hrp.Position) <= 20 then near = near + 1 end
end
end
F.dbg.beeOwned = owned
return near > 0
end
F.dbg = F.dbg or {}
F.gen = F.gen or 0
-- death/respawn: bump the generation so every running combat/dodge loop exits and re-reads the character
task.spawn(function()
while not shuttingDown do
local c = lp.Character
local hum = c and c:FindFirstChildOfClass("Humanoid")
if hum then
hum.Died:Wait()
F.gen = F.gen + 1
F.dodging, F.lock, F.dbg.recover = false, nil, "died, cancelling combat/dodge"
end
task.wait(0.5)
end
end)
local function combat(t)
local m = t.m
local isTunnel = t.label == "Tunnel Bear"

local isVic, isWindy = t.kind == "vic", t.kind == "windy"
local giftedVic = isVic and string.find(m.Name, "Gifted", 1, true) ~= nil
local windyHigh = isWindy and (FHK.levelInfo(m)) >= 7
local noAbility = isVic or isWindy or isTunnel
local dmgAllowed = not isTunnel and not isVic and not isWindy
local root = rootOf(m)
if not root then F.lock = nil return end
F.lock = t
F.mode = t.kind == "vic" and "Vichop" or (t.kind == "windy" and "Windy" or "Bosses")
local started = os.clock()
local lastHpAt, lastHpShow = 0, 0
local lastFrac, lastFracAt = nil, 0
local lastPos = root.Position
setAct("Attacking " .. t.label, FHK.nearestField(root.Position))


local ground = groundBelow(root.Position)
local travel = (t.label == "King Beetle" or t.label == "Windy Bee" or t.label == "Mondo Chick" or isTunnel) and "tween" or nil
local travelSpd = isTunnel and math.clamp(tonumber(cfg.rareTweenSpeed) or 400, 30, 400) or nil
local _, hrpT = parts()
local isKing = t.label == "King Beetle"
if isKing then
kingKite(m)
if not monsterDead(m) then F.lock = nil return end
end

if not isTunnel and not isKing then
goTo(ground, 10, function() return monsterDead(m) end, travelSpd, travel)
end
if monsterDead(m) then F.lock = nil return end
local plat
if isTunnel then

if not F.tunnelMove(F.TB_SPOT) then F.lock = nil return end
if monsterDead(m) then F.lock = nil return end
local tw = os.clock()
while on() and not monsterDead(m) and os.clock() - tw < 3 do
setAct("Tunnel Bear", "bear spawned, waiting 3s at the spawn spot")
task.wait(0.1)
end
elseif not isKing then
plat = makePlatform(m, 0, false)
end
if not plat and not isTunnel then setAct("Attacking " .. t.label, "no clearance for platform, fighting from the ground") end
while on() and not monsterDead(m) do
local _, hrp = parts()
if not hrp then break end

if os.clock() - (F.preAt or 0) > 0.5 then
F.preAt = os.clock()
if F.sproutUp() or (t.kind ~= "vic" and findTarget(t.kind == "windy" and 3 or 4)) then break end
end
local r = rootOf(m)
if r then lastPos = r.Position end
local did = false
if isTunnel and r then
F.tunnelKite(m)
did = true
end
local hp
if r and os.clock() - lastHpAt > 0.25 then
lastHpAt = os.clock()
hp = monsterHP(m)
if hp and os.clock() - lastHpShow > 1 then
lastHpShow = os.clock()
setAct("Attacking " .. t.label, FHK.nearestField(r.Position) .. " | HP " .. tostring(math.floor(hp)))
end
end
if r and not monsterDead(m) and os.clock() - lastFracAt > 0.5 then
lastFracAt = os.clock()
local fr = monsterHPFrac(m)
if fr then lastFrac = fr end
end
if not isTunnel and r and not monsterDead(m) and F.babyGrab(r.Position, function() return monsterDead(m) end, plat) then did = true end
if cfg.damageTokens and r and dmgAllowed then
local best, bd = nil, 1e9
for _, tk in ipairs(tokensNear(r.Position, 45, true, 50)) do
if tk.kind == "damage" and (not isWindy or F.windyDamageOk(tk.part)) then
local d = (tk.pos - hrp.Position).Magnitude
if d < bd then best, bd = tk, d end
end
end
if best then
did = true
setAct("Attacking " .. t.label, "attack token: " .. tostring(F.damageItemOf(best.part) and F.damageItemOf(best.part)[1] or "damage"))
F.excursion = plat ~= nil
collect(best, function() return monsterDead(m) end)
F.excursion = false
end
end

if cfg.farmTokens and r and not isTunnel then
local best, bd = nil, 1e9


for _, tk in ipairs(tokensNear(r.Position, 60, true, 50)) do
local okTk = true
if noAbility then
okTk = tk.kind == "rare" or tk.kind == "other"
end
if okTk then
local d = (tk.pos - hrp.Position).Magnitude
if d < bd then best, bd = tk, d end
end
end
if best then
did = true
F.excursion = plat ~= nil
collect(best, function() return monsterDead(m) end)
F.excursion = false
end
end
if not plat and not isTunnel and r and (flat(hrp.Position, r.Position) > 25 or (travel and math.abs(hrp.Position.Y - r.Position.Y) > 30)) then
goTo(groundBelow(r.Position), 10, function() return monsterDead(m) end, nil, travel)
did = true
end
if not did then task.wait(0.15) end
end
local _, hrpNow = parts()
if isTunnel and not monsterDead(m) and not hrpNow then F.tunnelDeathAt = os.clock() F.tb, F.tunnelStart = nil, nil end
if isTunnel and on() then F.tunnelMove(F.TB_SPOT) end
if isTunnel then setNoclip(false) end
removePlatform()
F.lock = nil

local hh = m:FindFirstChildOfClass("Humanoid")
local wasKilled = lastFrac == nil or lastFrac <= 0.2 or (hh ~= nil and hh.Health <= 0)
if monsterDead(m) and on() and not wasKilled then
F.killed[m] = true
setAct("Boss despawned", t.label)
elseif monsterDead(m) and on() then
F.killed[m] = true
F.lockAbility(lootWaitFor(t.kind))
if os.clock() - started > 2 then
cfg.session.kills = (cfg.session.kills or 0) + 1
cfg.stats.kills = (cfg.stats.kills or 0) + 1
if t.kind == "vic" then cfg.stats.vicKills = (cfg.stats.vicKills or 0) + 1 end
if t.kind == "windy" then
cfg.session.windyKills = (cfg.session.windyKills or 0) + 1
cfg.stats.windyKills = (cfg.stats.windyKills or 0) + 1
end
saveCfg()
if F.popup and cfg.popups then pcall(F.popup, t.label .. " killed") end
end
if cfg.farmTokens then
F.fastRewards = isTunnel
lootAround(groundBelow(lastPos), isTunnel and math.max(lootWaitFor(t.kind), 25) or lootWaitFor(t.kind), false, true)
F.fastRewards = false
end
end
end

function F.inZone(zone, p, y, margin)
if zone then
local rel = zone.CFrame:PointToObjectSpace(p)
local m = margin or 4
local hx, hz = math.max(zone.Size.X / 2 - m, 0), math.max(zone.Size.Z / 2 - m, 0)
p = zone.CFrame:PointToWorldSpace(Vector3.new(math.clamp(rel.X, -hx, hx), rel.Y, math.clamp(rel.Z, -hz, hz)))
end
return Vector3.new(p.X, y, p.Z)
end
local function sproutPhase()
local fn = genv.__FH_sproutPos
if not (cfg.hopSprouts and fn) then return false end
if F.sproutBlock and os.clock() < F.sproutBlock then return false end
local lock = F.sprLock
if lock and not fn(lock, true) then
F.sprLock, lock = nil, nil
F.sprLooting = true
end
if F.sprLooting then
if cfg.farmTokens and F.lootCenter and os.clock() < F.lootUntil then return false end
F.sprLooting = false
end
local pos, name, mdl = fn(lock)
if not pos then F.sprinkledAt = nil return false end
if mdl ~= lock then F.sprLock = mdl end
local _, hrp = parts()
if not hrp then return false end
F.mode = "Sprouts"
local okL, lbl = pcall(FHK.sproutLabel, mdl)
setAct("Sprout", (mdl and okL and lbl) or "sprout")
local function gone() return fn(mdl, true) == nil end
F.lootCenter, F.lootUntil, F.lootSkip = pos, os.clock() + 60, false
local zone = zoneAt(pos)

local inField = zone == nil or (zoneAt(hrp.Position) == zone and (hrp.Position.Y - zone.Position.Y) <= 40)
if not inField or flat(hrp.Position, pos) > 45 then
local dir = Vector3.new(hrp.Position.X - pos.X, 0, hrp.Position.Z - pos.Z)
dir = dir.Magnitude > 0.1 and dir.Unit or Vector3.new(1, 0, 0)
local baseY = zone and zone.Position.Y or pos.Y
local spot = F.inZone(zone, pos + dir * 18, baseY + 12)
local res = goTo(groundBelow(spot), 5, gone, nil, "tween")
if res == "stuck" then F.sproutBlock = os.clock() + 5 end
return true
end
if cfg.sproutSprinklers and not (F.sprinkledAt and flat(F.sprinkledAt, pos) <= 25) then
if F.placeSprinklers(pos, gone) then F.sprinkledAt = pos F.sprTries = 0
else task.wait(0.3) end
return true
end
F.fastRewards, F.sprFast = true, true
local okSw, swRes
if F.sprRoute ~= false then
okSw, swRes = pcall(F.routeRun, pos, gone)
if not okSw then
F.sprRoute, F.rtErr = false, tostring(swRes)
pcall(warn, "[FrostHop] sprout route error, using old sweep: " .. F.rtErr)
end
end
if F.sprRoute == false then okSw, swRes = pcall(sweep, pos, 100, true, gone, 30, false, true, true) end
F.fastRewards, F.sprFast = false, false
if not okSw then error(swRes, 0) end
if swRes then return true end

F.wander = (F.wander or 0) + 0.8
local radius = (math.floor(F.wander / 6.3) % 2 == 0) and 16 or 24
local spot = F.inZone(zone, pos + Vector3.new(math.cos(F.wander) * radius, 0, math.sin(F.wander) * radius), hrp.Position.Y, 0)
local checkAt, found = 0, false
local res = goTo(spot, 4, function()
if os.clock() >= checkAt then
checkAt = os.clock() + 0.1
found = interrupt()
if not found then
found = #tokensNear(pos, 100, true, 30, false, false) > 0
end
end
return found or gone()
end, nil, "walk")
if res ~= "ok" then task.wait(0.1) end
return true
end
local function lootPhase()
if not (cfg.farmTokens and F.lootCenter and os.clock() < F.lootUntil) then return false end
local _, hrp = parts()
if not hrp then return false end
F.fastRewards = true
lootAround(F.lootCenter, math.max(F.lootUntil - os.clock(), 1), false, true)
F.fastRewards = false
return true
end


local function interact(model)
local fired = false
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("ProximityPrompt") and fireproximityprompt then
pcall(fireproximityprompt, d)
fired = true
elseif d:IsA("ClickDetector") and fireclickdetector then
pcall(fireclickdetector, d)
fired = true
end
end
return fired
end

function F.planterTp(pos)
if not F.sanePos(pos) then return false end
local _, hrp = parts()
if not hrp then return false end
setNoclip(false)
hrp.CFrame = CFrame.new(pos) * (hrp.CFrame - hrp.CFrame.Position)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
task.wait(0.4)
return parts() ~= nil
end
function F.planterDue(e)
if e.unknownPct then return false end
if cfg.harvestAtPct and e.pct >= math.clamp(tonumber(cfg.harvestAt) or 100, 1, 100) - 0.01 then return true end
if cfg.harvestAfterTime and PLT.ageOf(e) >= (tonumber(cfg.harvestHours) or 1) * 3600 then return true end
return false
end

function F.ownedPlanter(P)
if not F._inv or os.clock() - (F._invAt or 0) > 5 then
F._inv, F._invAt = readInventory() or false, os.clock()
end
local eggs = F._inv
if type(eggs) ~= "table" then return nil end
local base = PLT.sq(P.name)
local want = { [base .. "planter"] = true, ["the" .. base .. "planter"] = true }
if string.find(base, "plenty", 1, true) then want["the" .. base] = true end
local found = false
for k, v in pairs(eggs) do
if type(k) == "string" and want[PLT.sq(k)] then
found = true
if type(v) == "number" and v > 0 then return true end
end
end
if found then return false end
return nil
end
function F.allowedPlanters()
local out, now = {}, os.time()
for _, P in ipairs(PLT.PLANTERS) do
if cfg[PLT.plKey(P.name)] and (tonumber(cfg.planterNA[P.name]) or 0) <= now and F.ownedPlanter(P) ~= false then out[#out + 1] = P end
end
return out
end
-- a field gets worse after a planter is placed in it; treat it as deteriorated until deterRecoverH hours pass
function F.fieldDeteriorated(name)
if not cfg.skipDeterior then return false end
local t = cfg.fieldPlanted and cfg.fieldPlanted[PLT.sq(name)]
if not t then return false end
return os.time() - t < (tonumber(cfg.deterRecoverH) or 24) * 3600
end
function F.allowedFields(occ)
local out = {}
local fz = workspace:FindFirstChild("FlowerZones")
if not fz then return out end
for _, f in ipairs(PLT.FIELDS) do
if cfg[PLT.fldKey(f.name)] and not occ[PLT.sq(f.name)] and not F.fieldDeteriorated(f.name) and fz:FindFirstChild(f.name) then out[#out + 1] = f end
end
return out
end

function F.planCandidates(entries)
local free = 3 - #entries
if free <= 0 then return {} end
local method = cfg.planterMethod
local occ = {}
for _, e in ipairs(entries) do if e.field then occ[PLT.sq(e.field)] = true end end
local out = {}
if method == "Manual" then
local r = F.replant
if r and r.P and r.field and not occ[PLT.sq(r.field)] and (tonumber(cfg.planterNA[r.P.name]) or 0) <= os.time() then
out[1] = { P = r.P, field = r.field, replant = true }
end
return out
end
local planters = F.allowedPlanters()
if #planters == 0 then return out end
if method == "Cycles" then
local fields = F.allowedFields(occ)
if #fields == 0 then return out end
local pi, fi = tonumber(cfg.planterCycle) or 1, tonumber(cfg.fieldCycle) or 1
for i = 1, math.min(free, #fields) do
out[#out + 1] = { P = planters[((pi + i - 2) % #planters) + 1], field = fields[((fi + i - 2) % #fields) + 1].name, cycle = true }
end
return out
end

local need = {}
for _, N in ipairs(PLT.NECTARS) do
if cfg["nectar" .. N] then
local min = math.min(24, tonumber(cfg["nectar" .. N .. "Min"]) or 12)

local covered = false
for _, e in ipairs(entries) do if e.nectar == N then covered = true end end
local after = PLT.nectarAfterCycle(N, entries)
if not covered and after < min then
need[#need + 1] = { N = N, pri = tonumber(cfg["nectar" .. N .. "Pri"]) or 3, lack = min - after }
end
end
end
table.sort(need, function(a, b)
if a.pri ~= b.pri then return a.pri < b.pri end
return a.lack > b.lack
end)
local used = {}
local usedP = {}
for _, e in ipairs(entries) do if e.P then usedP[e.P.name] = true end end
for _, nd in ipairs(need) do
if #out >= free then break end
local ranked = {}
for _, P in ipairs(planters) do ranked[#ranked + 1] = P end

table.sort(ranked, function(a, b)
local ua, ub = usedP[a.name] and 1 or 0, usedP[b.name] and 1 or 0
if ua ~= ub then return ua < ub end
local ma, mb = PLT.mult(a, nd.N), PLT.mult(b, nd.N)
if ma ~= mb then return ma > mb end
return a.hours > b.hours
end)
local fields = {}
for _, f in ipairs(F.allowedFields(occ)) do
if f.nectar == nd.N and not used[f.name] then fields[#fields + 1] = f end
end
if #fields > 0 then
local P = ranked[1]
table.sort(fields, function(a, b) return (PLT.favours(P, a) and 1 or 0) > (PLT.favours(P, b) and 1 or 0) end)
out[#out + 1] = { P = P, field = fields[1].name, N = nd.N }
used[fields[1].name] = true
usedP[P.name] = true
end
end
return out
end
function F.harvestPlanter(e, aliveFn)
setAct("Planter", "harvesting " .. e.name)
setStatus("Harvesting planter: " .. e.name)
local abort = function() return not aliveFn() end
if e.pos then
local hres = goTo(groundBelow(e.pos + Vector3.new(0, 4, 0)), 4, function() return not aliveFn() end, 150, "tween")
if hres == "aborted" then return false end
if hres ~= "ok" and not F.planterTp(e.pos + Vector3.new(0, 4, 0)) then block(e.key, 120) F.planterNote = "could not reach " .. e.name return false end
end
local ev = ReplicatedStorage:FindFirstChild("Events")
local collect = ev and ev:FindFirstChild("PlanterModelCollect")
local function gone() return not PLT.has(e.id) end
if collect then pcall(function() collect:FireServer(e.id) end) end
local t0 = os.clock()
while aliveFn() and os.clock() - t0 < 4 and not gone() do task.wait(0.25) end
if not gone() then
local m = PLT.modelFor(e)
if m then interact(m) end
t0 = os.clock()
while aliveFn() and os.clock() - t0 < 3 and not gone() do task.wait(0.25) end
end
if not gone() then
block(e.key, 180)
F.planterNote = e.name .. " did not respond to harvest"
return false
end
PLT.onHarvest(e)
cfg.session.planters = (cfg.session.planters or 0) + 1
F.planters = F.planters + 1
F.planterNote = "harvested " .. e.name .. (e.field and (" in " .. e.field) or "")
if cfg.planterMethod == "Manual" and e.P and e.field then F.replant = { P = e.P, field = e.field } end
if e.pos then
local t1 = os.clock()
while aliveFn() and os.clock() - t1 < 6 do
if not sweep(e.pos, 40, false, nil) then task.wait(0.2) end
end
end
saveCfg()
return true
end
function F.placePlanter(c, entries, aliveFn)
local fz = workspace:FindFirstChild("FlowerZones")
local zone = fz and fz:FindFirstChild(c.field)
if not (zone and zone:IsA("BasePart")) then return false end
local abort = function() return not aliveFn() end
setAct("Planter", "placing " .. c.P.name .. " in " .. c.field)
setStatus("Placing planter: " .. c.P.name .. " in " .. c.field)
for _, e in ipairs(PLT.entries(true)) do
if e.field and PLT.sq(e.field) == PLT.sq(c.field) then F.planterNote = c.field .. " already has a planter" return false end
end
local spot = groundBelow(Vector3.new(zone.Position.X, zone.Position.Y + 8, zone.Position.Z))
local res = goTo(spot, 3, abort, 150, "tween")
if res == "aborted" then return false end
if res ~= "ok" and not F.planterTp(spot + Vector3.new(0, 4, 0)) then F.planterNote = "could not reach " .. c.field return false end
task.wait(0.35)
local ev = ReplicatedStorage:FindFirstChild("Events")
local cmd = ev and ev:FindFirstChild("PlayerActivesCommand")
if not cmd then F.planterNote = "PlayerActivesCommand not found" return false end
local before = {}
for _, e in ipairs(PLT.entries(true)) do before[tostring(e.id)] = true end
local function plCount() local r = workspace:FindFirstChild("Planters") return r and #r:GetChildren() or 0 end
local beforeN = plCount()
local names = PLT.placeNames(c.P)
while #names > 4 do table.remove(names) end
local placed, seenModel
for _, nm in ipairs(names) do
if not aliveFn() then return false end
pcall(function() cmd:FireServer({ Name = nm }) end)
local t0 = os.clock()
while aliveFn() and os.clock() - t0 < 4 do
task.wait(0.25)
for _, e in ipairs(PLT.entries(true)) do
if not before[tostring(e.id)] then placed = e break end
end
if not placed and plCount() > beforeN then seenModel = true end
if placed or seenModel then break end
end
if placed or seenModel then break end
end
if placed or seenModel then
F.plFail = F.plFail or {}
F.plFail[c.P.name] = nil
if c.field then cfg.fieldPlanted = cfg.fieldPlanted or {} cfg.fieldPlanted[PLT.sq(c.field)] = os.time() end
if placed then cfg.planterTimes[tostring(placed.id)] = os.time() end
if c.cycle then
cfg.planterCycle = (tonumber(cfg.planterCycle) or 1) + 1
cfg.fieldCycle = (tonumber(cfg.fieldCycle) or 1) + 1
end
if c.replant then F.replant = nil end
F.planterNote = "placed " .. c.P.name .. " in " .. c.field
saveCfg()
return true
end

F.plFail = F.plFail or {}
F.plFail[c.P.name] = (F.plFail[c.P.name] or 0) + 1
cfg.planterNA[c.P.name] = os.time() + (F.plFail[c.P.name] >= 3 and 1800 or 300)
if c.replant then F.replant = nil end
F.planterNote = c.P.name .. " not placed, tried: " .. table.concat(names, " / ")
saveCfg()
return false
end

function F.planterRound(aliveFn)
if not cfg.autoPlanters then return false end
if not PLT.ready() then
if PLT.loading() and cfg.planterMethod ~= "Manual" and #F.allowedPlanters() > 0 and aliveFn() then
setAct("Planter", "waiting for planter data")
task.wait(0.5)
return true
end
return false
end
local entries = PLT.entries(true)
PLT.noteSeen(entries)
for _, e in ipairs(entries) do
if F.planterDue(e) and not blockedNow(e.key) then
F.harvestPlanter(e, aliveFn)
return true
end
end
if #entries < 3 and (F.placeTries or 0) < 8 then
local cands = F.planCandidates(entries)
if cands[1] then
F.placeTries = (F.placeTries or 0) + 1
F.placePlanter(cands[1], entries, aliveFn)
return true
end
end
return false
end
function F.beforeHop(aliveFn)
if cfg.roleAlt or not (cfg.farmOn and cfg.enabled and cfg.autoPlanters) then return end
F.pause = true
setStatus("Checking planters...")
local w = os.clock()
while F.stepping and os.clock() - w < 5 do task.wait(0.1) end
F.placeTries = 0
local t0 = os.clock()
local done, cancelled = false, false
local function alive() return not cancelled and aliveFn() end
task.spawn(function()
local ok, err = pcall(function()
while alive() and os.clock() - t0 < 40 and parts() do
if not F.planterRound(alive) then break end
end
end)
if not ok then warn("[FrostHop] planter error: " .. tostring(err)) end
done = true
end)
while not done and os.clock() - t0 < 45 do task.wait(0.1) end
cancelled = true
F.pause = false
end

function F.ensureHive(aliveFn)
if not cfg.autoClaimHive or cfg.roleAlt then return true end
local function mineHive()
local v = lp:FindFirstChild("Honeycomb")
if v and v:IsA("ObjectValue") and v.Value then return v.Value end
local hcs = workspace:FindFirstChild("Honeycombs")
if hcs then
for _, h in ipairs(hcs:GetChildren()) do
local o = h:FindFirstChild("Owner")
if o and o:IsA("ObjectValue") and o.Value == lp then return h end
end
end
return nil
end
if mineHive() then return true end
local hcs = workspace:WaitForChild("Honeycombs", 10)
local ev = ReplicatedStorage:FindFirstChild("Events") or ReplicatedStorage:WaitForChild("Events", 10)
local claim = ev and (ev:FindFirstChild("ClaimHive") or ev:WaitForChild("ClaimHive", 10))
if not (hcs and claim) then F.hiveNote = "hive folder or ClaimHive remote not found" return false end
setStatus("Claiming a hive...")
local function hiveId(h)
local idv = h:FindFirstChild("HiveID")
return (idv and tonumber(idv.Value)) or tonumber(string.match(h.Name, "%d+"))
end
local function hivePos(h)
local arrow = h:FindFirstChild("patharrow")
local base = arrow and arrow:FindFirstChild("Base")
return base and base:IsA("BasePart") and base.CFrame or h:GetPivot()
end
local function freeHives()
local out = {}
for _, h in ipairs(hcs:GetChildren()) do
local o = h:FindFirstChild("Owner")
if o and o:IsA("ObjectValue") and o.Value == nil and hiveId(h) then out[#out + 1] = h end
end
local _, hrp = parts()
if hrp then
table.sort(out, function(a, b)
return (hivePos(a).Position - hrp.Position).Magnitude < (hivePos(b).Position - hrp.Position).Magnitude
end)
end
return out
end
local t0, attempts, noneSince = os.clock(), 0, nil
while aliveFn() and not mineHive() do
if os.clock() - t0 > 120 then break end
local _, hrp = parts()
if not hrp then
task.wait(0.5)
else
local free = freeHives()
if #free == 0 then
noneSince = noneSince or os.clock()
F.hiveNote = "no free hive yet, waiting"
setStatus("No free hive, waiting for one to open up")
if os.clock() - noneSince > 15 then break end
task.wait(1)
else
noneSince = nil
for _, h in ipairs(free) do
if not aliveFn() or mineHive() then break end
local o = h:FindFirstChild("Owner")
if o and o:IsA("ObjectValue") and o.Value == nil then
local id = hiveId(h)
local _, hrp2 = parts()
if hrp2 then
attempts = attempts + 1
setStatus("Claiming hive " .. tostring(id) .. " (try " .. attempts .. ")")
hrp2.CFrame = hivePos(h) + Vector3.new(0, 4, 0)
hrp2.AssemblyLinearVelocity = Vector3.zero
task.wait(0.4)
pcall(function()
if claim:IsA("RemoteFunction") then claim:InvokeServer(id) else claim:FireServer(id) end
end)
local w = os.clock()
while os.clock() - w < 1 and not mineHive() do task.wait(0.1) end
if mineHive() then
F.hiveNote = "claimed hive " .. tostring(id) .. " after " .. attempts .. " tries"
setStatus("Hive claimed")
return true
end
end
end
end
task.wait(0.3)
end
end
end
if mineHive() then return true end
F.hiveNote = F.hiveNote == "no free hive yet, waiting" and "no free hive" or "could not claim a hive"
return false
end
function F.cleanup()
if F.colConn then pcall(function() F.colConn:Disconnect() end) F.colConn = nil end
if F.ncConn then pcall(function() F.ncConn:Disconnect() end) F.ncConn = nil end
pcall(function() RunService:UnbindFromRenderStep("FrostHopShowSelf") end)
if F.walkConn then pcall(function() F.walkConn:Disconnect() end) F.walkConn = nil end
setNoclip(false)
removePlatform()
restoreWalk()
end
function F.tokenReport()
local _, hrp = parts()
if not hrp then return "no character" end
local folder = workspace:FindFirstChild("Collectibles")
if not folder then return "workspace.Collectibles NOT FOUND" end
local n = { ability = 0, honey = 0, treat = 0, rare = 0, babylove = 0, damage = 0 }
for _, tk in ipairs(tokensNear(hrp.Position, 60, false, 60)) do n[tk.kind] = n[tk.kind] + 1 end
local drops = #tokensNear(hrp.Position, 60, false, 60, true)
local ids, order = {}, {}
for _, tk in ipairs(tokensNear(hrp.Position, 120, false, 80)) do
local id = string.match(texOf(tk.part), "%d+") or "none"
local e = ids[id]
if not e then
local at = {}
for _, v in pairs(tk.part:GetAttributes()) do if type(v) == "string" then at[#at + 1] = v end end
local it = F.rareItemOf(tk.part)
e = { n = 0, kind = tk.kind, drop = isDrop(tk.part, tk.kind), name = tk.part.Name, item = it and it[1], attrs = table.concat(at, "/") }
ids[id] = e
order[#order + 1] = id
end
e.n = e.n + 1
end
table.sort(order, function(x, y) return ids[x].n > ids[y].n end)
local lines = {}
for _, id in ipairs(order) do
local e = ids[id]
lines[#lines + 1] = id .. " x" .. e.n .. " " .. e.kind .. (e.drop and " DROP" or "") .. (e.item and (" RARE=" .. e.item) or "") .. " name=" .. tostring(e.name) .. (e.attrs ~= "" and (" attrs=" .. e.attrs) or "")
end
local dump = table.concat(lines, "\n")
print("[FrostHop] token textures nearby:\n" .. dump)
if FHK.canFile then pcall(writefile, FHK.FOLDER .. "/tokens_seen.txt", dump) end
return string.format("Within 60 studs: %d ability, %d honey, %d treat, %d rare, %d baby love, %d attack | %d count as drops | %d item pictures read from the game (%d parts in Collectibles) | texture IDs printed and saved to FrostHop/tokens_seen.txt", n.ability, n.honey, n.treat, n.rare, n.babylove, n.damage, drops, F.gameIds, #folder:GetChildren())
end



F.attempt = F.attempt or {}


function F.tunnelFloorY(p)
local hit = workspace:Raycast(Vector3.new(p.X, p.Y + 40, p.Z), Vector3.new(0, -120, 0), F.buildFloorRP())
if hit and math.abs(hit.Position.Y - p.Y) <= 40 then return hit.Position.Y end
return nil
end

F.TB_SPOT = Vector3.new(507.3, 5.7, -45.7)


function F.tunnelMove(target, keep)
setNoclip(true)
local spd = math.clamp(tonumber(cfg.rareTweenSpeed) or 400, 30, 400)
while on() do
local _, h = parts()
if not h then break end
local cur = h.Position
local delta = target - cur
local d = delta.Magnitude
if d <= 0.5 then if not keep then setNoclip(false) end return true end
local dt = math.min(RunService.Heartbeat:Wait(), 0.1)
local np = cur + delta.Unit * math.min(d, spd * dt)
h.CFrame = CFrame.new(np) * (h.CFrame - h.CFrame.Position)
h.AssemblyLinearVelocity = Vector3.zero
h.AssemblyAngularVelocity = Vector3.zero
end
setNoclip(false)
return false
end

function F.tunnelKite(m)
F.kiteAway(m, "Tunnel Bear")
end

local function tunnelPhase()
if F.keepNoclip and not (F.tb and F.tb.stage == 2) then F.keepNoclip = false setNoclip(false) end
if not cfg.killTunnel then return false end
local b = tunnelDef()
if F.tunnelDeathAt and b and not BOSS.alive(b) then F.tunnelDeathAt = nil end
if not b or (BOSS.alive(b) and not F.tunnelDeathAt) then F.tb = nil F.attempt.tunnel = os.clock() return false end
if F.tunnelQuiet and os.clock() < F.tunnelQuiet then return false end
local _, state = BOSS.timer(b)
if state == "cooldown" then F.tunnelStart, F.tb = nil, nil return false end
local conv = converterPos()
if not conv then return false end
local _, hrp = parts()
if not hrp then return false end
F.mode = "Bosses"
F.tunnelStart = F.tunnelStart or os.clock()
if os.clock() - F.tunnelStart > 100 + (tonumber(cfg.gatherWait) or 8) then
F.tunnelStart, F.tunnelQuiet, F.tb = nil, os.clock() + 120, nil
F.attempt.tunnel = os.clock()
return false
end
BOSS.arm(b)
local function appeared() BOSS.arm(b) return BOSS.alive(b) ~= nil end
local spd = math.clamp(tonumber(cfg.rareTweenSpeed) or 400, 30, 400)
local tb = F.tb
if not tb then tb = { stage = 0, at = os.clock(), babyTries = 0, retries = 0 } F.tb = tb end
if not tb.cp then
local ent0 = F.landmark("tunnelEntrance", conv)
local e0 = ent0 and F.pivotOf(ent0)
tb.cp = F.converterCorner(e0 or hrp.Position) or conv
end
local cp = tb.cp
if tb.stage == 0 then
setAct("Tunnel Bear", "going to the corner of the Instant Converter")
if flat(hrp.Position, cp) > 3 then
goTo(cp, 2, appeared, spd, "tween")
else
tb.stage, tb.at = 1, os.clock()
end
elseif tb.stage == 1 then
local gw = tonumber(cfg.gatherWait) or 8
local left = math.max(0, gw - (os.clock() - tb.at))

if cfg.babyLove and not tb.baby and tb.babyTries < 8 then
local found, got = F.babyAtConverter(cp, appeared)
if found then
tb.babyTries = tb.babyTries + 1
if got then tb.baby = true end
local _, h2 = parts()
if h2 and flat(h2.Position, cp) > 3 then goTo(cp, 2, appeared, spd, "tween") end
return true
end
end


local waitedB = os.clock() - tb.at
local ready
if cfg.babyLove then ready = tb.baby == true or waitedB >= 60 else ready = left <= 0 end
if ready then
tb.stage, tb.at = 2, os.clock()
else
setAct("Tunnel Bear", cfg.babyLove and string.format("waiting for Baby Love (%ds left)", math.max(0, math.ceil(60 - waitedB))) or string.format("bees gathering at the converter (%ds)", math.ceil(left)))
task.wait(0.15)
end
elseif tb.stage == 2 then
setAct("Tunnel Bear", "noclip tween to the spawn spot")
if F.tunnelMove(F.TB_SPOT) then
tb.stage, tb.at = 3, os.clock()
F.tbDoneAt = os.clock()
F.tunnelDeathAt = nil
end
else
local waited = os.clock() - tb.at

if waited > 14 and tb.retries < 2 and tb.wps and #tb.wps > 0 then
tb.retries = tb.retries + 1
tb.stage, tb.wi, tb.wat = 2, 1, os.clock()
return true
end
setAct("Tunnel Bear", string.format("at the spawn spot, waiting for it to spawn (%ds)", math.floor(waited)))
task.wait(0.3)
end
return true
end


function F.kingPhase()
if not cfg.killKing then return false end
local b
for _, x in ipairs(BOSS.LIST) do if x.key == "king" then b = x end end
if not b or BOSS.alive(b) then F.kingStart = nil F.attempt.king = os.clock() return false end
if F.kingQuiet and os.clock() < F.kingQuiet then return false end
local _, state = BOSS.timer(b)
if state == "cooldown" then F.kingStart = nil return false end
local _, hrp = parts()
if not hrp then return false end
local ent = F.landmark("lair", F.fieldPos("clover") or hrp.Position)
local epos = ent and F.pivotOf(ent)
if not epos then

local sp = BOSS.spawner(b)
epos = sp and F.pivotOf(sp)
if epos then
F.kingNote = "no Lair Entrance object, going to the King Beetle spawner instead"
else
epos = F.fieldPos("clover")
if epos then F.kingNote = "no Lair Entrance or spawner found, going to the Clover Field instead" end
end
end
if not epos then F.kingNote = "no King Beetle's Lair Entrance, spawner or Clover Field in this server" return false end
F.mode = "Bosses"
F.kingStart = F.kingStart or os.clock()
if os.clock() - F.kingStart > 20 then
F.kingStart, F.kingQuiet = nil, os.clock() + 120
F.attempt.king = os.clock()
return false
end
BOSS.arm(b)
local function appeared() BOSS.arm(b) return BOSS.alive(b) ~= nil end
if flat(hrp.Position, epos) > 6 then
setAct("King Beetle", "going to the Lair Entrance")
goTo(epos, 4, appeared, nil, "tween")
else
setAct("King Beetle", "waiting for it to appear")
task.wait(0.3)
end
return true
end

function F.mondoPhase()
if not (cfg.hopMondo and BOSS.window()) then return false end
local _, hrp = parts()
if not hrp then return false end
local mf = F.fieldPos("mountaintop")
if not mf then return false end
F.mode = "Bosses"
local function appeared() return BOSS.find() ~= nil end
if flat(hrp.Position, mf) > 25 then
setAct("Mondo Chick", "going to Mountain Top Field")
goTo(groundBelow(mf + Vector3.new(0, 4, 0)), 10, appeared, nil, "tween")
else
setAct("Mondo Chick", "waiting for it to appear")
task.wait(0.3)
end
return true
end


function F.rarePhase()
if not cfg.rareOn then return false end
local did = false
for _ = 1, 40 do
if not on() or F.pause or interrupt() then break end
local _, hrp = parts()
if not hrp then break end
local best, bd = nil, 1e18
local bestB, bdB = nil, 1e18
local nowR = os.clock()
for _, tk in ipairs(tokensNear(hrp.Position, 600, false, 200)) do
if tk.rare then
local rk = F.rankOf(tk)
local d = (tk.pos - hrp.Position).Magnitude
if rk <= 20 then
local sc = rk * 1e6 + d
if sc < bd then best, bd = tk, sc end
else
local fs = F.firstSeen[tk.part] or 0
local ageB = (fs > 0) and (os.clock() - fs) or 0
local scB = (tk.pos - hrp.Position).Magnitude - F.AGE_W * ageB
if scB < bdB then bestB, bdB = tk, scB end
end
elseif tk.other then
local fs = F.firstSeen[tk.part] or 0
local ageB = (fs > 0) and (os.clock() - fs) or 0
local scB = (tk.pos - hrp.Position).Magnitude - F.AGE_W * ageB
if scB < bdB then bestB, bdB = tk, scB end
end
end
best = best or bestB
if not best then break end
setAct("Rare drop", tostring(best.rare or "item"))
local abR = interrupt
if best == bestB then abR = function() return interrupt() or F.hasTopRare() end end
collect(best, abR)
did = true
end
return did
end

function F.othersPhase()
local did = false
for _ = 1, 60 do
if not on() or F.pause or interrupt() then break end
local _, hrp = parts()
if not hrp then break end
local best, bd
for _, tk in ipairs(tokensNear(hrp.Position, 300, false, 150, true)) do
if tk.other then
local d = (tk.pos - hrp.Position).Magnitude
if not best or d < bd then best, bd = tk, d end
end
end
if not best then break end
local it = F.otherItemOf(best.part)
setAct("Reward item", it and it[1] or "item")
collect(best, interrupt)
did = true
end
return did
end

F.SPR_MAX = { 1, 2, 3, 4, 1 }
F.SPR_NAMES = { { "supremesaturator", 5 }, { "diamonddrencher", 4 }, { "goldengusher", 3 }, { "silversoaker", 2 }, { "basicsprinkler", 1 } }

function F.detectSprinkler()
if F.sprTier ~= nil and os.clock() - (F.sprTierAt or 0) < 600 then return F.sprTier end
F.sprTier, F.sprTierAt = false, os.clock()
local ev = ReplicatedStorage:FindFirstChild("Events")
local rf = ev and ev:FindFirstChild("RetrievePlayerStats")
if not (rf and rf:IsA("RemoteFunction")) then return false end
local done = false
task.spawn(function()
local ok, data = pcall(function() return rf:InvokeServer() end)
if ok and type(data) == "table" and type(data.EquippedSprinkler) == "string" then
local sq = squashName(data.EquippedSprinkler)
for _, e in ipairs(F.SPR_NAMES) do
if string.find(sq, e[1], 1, true) then F.sprTier = e[2] break end
end
end
if ok and type(data) == "table" and not F.sprTier then
local best = 0
local function walk(t, depth)
for _, v in pairs(t) do
if type(v) == "string" then
local sq = squashName(v)
for _, e in ipairs(F.SPR_NAMES) do
if string.find(sq, e[1], 1, true) and e[2] > best then best = e[2] end
end
elseif type(v) == "table" and depth < 4 then
walk(v, depth + 1)
end
end
end
pcall(walk, data, 0)
if best > 0 then F.sprTier = best end
end
done = true
end)
local t0 = os.clock()
while not done and os.clock() - t0 < 3 do task.wait(0.1) end
return F.sprTier
end



F.SPR_LEAD = 0.08
F.SPR_DELAY = 1.0 -- seconds to wait after each sprinkler is placed, before tweening to the next spot
function F.jumpPlace(cmd, name, abort)
local _, hrp, hum = parts()
if not (hrp and hum) then return false end
hum:Move(Vector3.zero)
hum:MoveTo(hrp.Position)
local t0 = os.clock()
while os.clock() - t0 < 0.6 do
if not on() or abort() then return false end
local v = hrp.AssemblyLinearVelocity
if Vector3.new(v.X, 0, v.Z).Magnitude < 1 and hum.FloorMaterial ~= Enum.Material.Air then break end
hum:MoveTo(hrp.Position)
task.wait()
end
local g = workspace.Gravity
local v0 = hum.UseJumpPower and hum.JumpPower or math.sqrt(2 * g * hum.JumpHeight)
local tApex = v0 / g
local fireAt = math.max(tApex - F.SPR_LEAD, 0.05)
local thresh = g * F.SPR_LEAD
local oldPower, oldHeight = hum.JumpPower, hum.JumpHeight
if F.bigJump then
if hum.UseJumpPower then hum.JumpPower = 70 else hum.JumpHeight = 12.5 end
v0 = hum.UseJumpPower and hum.JumpPower or math.sqrt(2 * g * hum.JumpHeight)
tApex = v0 / g
fireAt = math.max(tApex - F.SPR_LEAD, 0.05)
end
hum.Jump = true
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
local tj = os.clock()
local started = false
while os.clock() - tj < tApex + 0.4 do
RunService.Heartbeat:Wait()
if not on() or abort() then hum.JumpPower, hum.JumpHeight = oldPower, oldHeight return false end
local e = os.clock() - tj
local vy = hrp.AssemblyLinearVelocity.Y
if vy > 1 then started = true end
if started and vy <= thresh then break end
if e >= fireAt + (started and 0.05 or 0.1) then break end
end
pcall(function() cmd:FireServer({ Name = name }) end)
if F.bigJump then hum.JumpPower, hum.JumpHeight = oldPower, oldHeight end
return true
end
function F.placeSprinklers(pos, abort)
local ev = ReplicatedStorage:FindFirstChild("Events")
local cmd = ev and ev:FindFirstChild("PlayerActivesCommand")
local name = tostring(cfg.sprinklerName or "")
if not cmd or name == "" then
F.sprinkNote = "PlayerActivesCommand remote or sprinkler name missing"
return true
end
local tier = math.floor(tonumber(cfg.sprinklerTier) or 0)
if tier < 1 or tier > 5 then tier = F.detectSprinkler() or 1 end
local n = F.SPR_MAX[tier] or 1

local zone = zoneAt(pos)
local R = 14
local OFF
if n == 1 then OFF = { { R, 0 } }
elseif n == 2 then OFF = { { R, 0 }, { -R, 0 } }
elseif n == 3 then OFF = { { 0, R }, { -R * 0.866, -R * 0.5 }, { R * 0.866, -R * 0.5 } }
else OFF = { { R, 0 }, { 0, R }, { -R, 0 }, { 0, -R } } end
if not (F.sprDoneAt and flat(F.sprDoneAt, pos) <= 25) then F.sprDoneSet, F.sprDoneAt = {}, pos end
F.sprDoneSet = F.sprDoneSet or {}
for i = 1, n do
if not on() or abort() then return false end
if not F.sprDoneSet[i] then
local _, hrp = parts()
if not hrp then return false end
local o = OFF[i]
setAct("Sprout", "placing sprinkler " .. i .. "/" .. n)
local spot = F.inZone(zone, pos + Vector3.new(o[1], 0, o[2]), zone and zone.Position.Y or pos.Y)
local res = goTo(spot, 3, abort, nil, "tween")
if res == "aborted" then return false end
task.wait(0.15)
F.bigJump = n > 1
if not F.jumpPlace(cmd, name, abort) then return false end
local tw = os.clock()
while os.clock() - tw < F.SPR_DELAY do
if not on() or abort() then return false end
task.wait(0.05)
end
F.sprDoneSet[i] = true
F.sprinkNote = "fired '" .. name .. "' x" .. i .. " of " .. n .. " (tier " .. tostring(tier) .. ")"
end
end
F.sprDoneSet = {}
return true
end

local swingWarned = {}
local function swingWarn(key, msg)
	if swingWarned[key] then return end
	swingWarned[key] = true
	warn("[FrostHop swing] " .. msg)
end
local function swingClick(tool)
	return tool:FindFirstChild("ClickEvent", true)
end
-- fallback used only when nothing else swung this pass (no ToolCollect, ClickEvent or collectStart):
-- a virtual left click at the screen centre (same idea as BeeMasterX's Auto Dig), throttled
local lastVimClick = 0
local function vimClick()
	if os.clock() - lastVimClick < 0.2 then return false end
	lastVimClick = os.clock()
	local cam = workspace.CurrentCamera
	if not cam then return false end
	local vim = game:GetService("VirtualInputManager")
	local x, y = cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2
	local ok = pcall(function()
		vim:SendMouseButtonEvent(x, y, 0, true, game, 1)
		task.wait(0.03)
		vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
	end)
	return ok
end

task.spawn(function()
	while not shuttingDown do
		task.wait(0.05)
		if not (on() and cfg.sproutSwing and cfg.hopSprouts) then F.dbg.swing = "off (sproutSwing/hopSprouts/farm off)" end
		if on() and cfg.sproutSwing and cfg.hopSprouts then
			local ok, err = pcall(function()
				local fn = genv.__FH_sproutPos
				local pos = fn and fn()
				local c, hrp, hum = parts()
				if not c then return end
				if not pos then
					swingWarn("nopos", "no sprout position found yet")
					return
				end
				if flat(hrp.Position, pos) > 60 then F.dbg.swing = "sprout more than 60 studs away" return end

				local tools = {}
				for _, t in ipairs(c:GetChildren()) do
					if t:IsA("Tool") then tools[#tools + 1] = t end
				end
				if #tools == 0 then
					F.dbg.swing = "no tool equipped, equipping one"
					local bp = lp:FindFirstChild("Backpack")
					local pick
					if bp then
						for _, t in ipairs(bp:GetChildren()) do
							if t:IsA("Tool") then
								if swingClick(t) then pick = t break end
								pick = pick or t
							end
						end
					end
					if pick then
						hum:EquipTool(pick)
					else
						swingWarn("notool", "no tool equipped or in backpack")
					end
					return
				end

				local ev = ReplicatedStorage:FindFirstChild("Events")
				local remote = ev and ev:FindFirstChild("ToolCollect")
				if remote then remote:FireServer() end
				local swung = remote ~= nil

				for _, tool in ipairs(tools) do
					local click = swingClick(tool)
					if click and click:IsA("RemoteEvent") then
						click:FireServer()
						swung = true
					else
						local names = {}
						for _, d in ipairs(tool:GetDescendants()) do
							if #names < 15 then names[#names + 1] = d.ClassName .. ":" .. d.Name end
						end
						swingWarn("noclick" .. tool.Name, "no ClickEvent inside '" .. tool.Name .. "'. contents: " .. table.concat(names, ", "))
					end
					-- same call the Kocmoc script uses: the tool's own client script swings it with the local mouse object (no real click)
					local ms = tool:FindFirstChild("ClientScriptMouse")
					if not ms then F.dbg.swing = "tool '" .. tool.Name .. "' has no ClientScriptMouse" end
					if ms and getsenv then
						local okE, env = pcall(getsenv, ms)
						if okE and env and env.collectStart then
							pcall(env.collectStart, lp:GetMouse())
							F.dbg.swing = "collectStart"
							swung = true
						end
					end
					tool:Activate()
					if firesignal then pcall(firesignal, tool.Activated) end
				end
				if not swung and vimClick() then
					F.dbg.swing = "virtual click fallback"
				end
			end)
			if not ok then swingWarn(tostring(err), "error: " .. tostring(err)) end
		end
	end
end)


F.dodging = false
F.dodgeIgnore = setmetatable({}, { __mode = "k" })
F.DODGE_SKIP = { "stump", "snail", "vicious", "windy", "mondo", "tunnel bear", "king beetle" }
function F.isBossMob(m)
local n = string.lower(m.Name)
for _, w in ipairs(F.DODGE_SKIP) do
if string.find(n, w, 1, true) then return true end
end
return false
end
function F.mobThreats(hrp, radius)
local out = {}
local ms = workspace:FindFirstChild("Monsters")
if not ms then return out end
local now = os.clock()
for _, m in ipairs(ms:GetChildren()) do
if not F.isBossMob(m) and not monsterDead(m) and not (F.dodgeIgnore[m] and F.dodgeIgnore[m] > now) then
local r = rootOf(m)
if r then
local d = flat(r.Position, hrp.Position)
if d <= radius and math.abs(r.Position.Y - hrp.Position.Y) <= 40 then
out[#out + 1] = { m = m, pos = r.Position, d = d }
end
end
end
end
return out
end
task.spawn(function()
local jumpAt, holdSince = 0, nil
while not shuttingDown do
task.wait(0.1)
pcall(function()
local _, hrp, hum = parts()
if not (on() and cfg.mobDodge ~= false and hrp and hum and hum.Health > 0) or F.pause or F.platform or interrupt() then
F.dodging, holdSince = false, nil
return
end
local range = math.clamp(tonumber(cfg.mobDodgeRange) or 22, 8, 60)
local near = F.mobThreats(hrp, range + 30)
if #near == 0 then F.dodging, holdSince = false, nil return end
local nearest = near[1]
for _, t in ipairs(near) do if t.d < nearest.d then nearest = t end end
if not F.dodging and nearest.d > range then return end 
F.dodging = true
holdSince = holdSince or os.clock()

if os.clock() - holdSince > 25 then
for _, t in ipairs(near) do F.dodgeIgnore[t.m] = os.clock() + 40 end
F.dodging, holdSince = false, nil
return
end
setAct("Dodging mob", string.format("%d studs away, waiting for the bees", nearest.d))
if nearest.d < range + 6 then
local away = Vector3.zero
for _, t in ipairs(near) do
if t.d <= range + 6 then
local v = Vector3.new(hrp.Position.X - t.pos.X, 0, hrp.Position.Z - t.pos.Z)
if v.Magnitude < 0.1 then v = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5) end
away = away + v.Unit / math.max(t.d, 4)
end
end
if away.Magnitude > 0 then
applyWalk(hum)
hum:MoveTo(hrp.Position + away.Unit * 18)
end
else
hum:MoveTo(hrp.Position)
end
if os.clock() - jumpAt >= 2 then
jumpAt = os.clock()
hum.Jump = true
end
end)
end
end)

task.spawn(function()
local safe
while not shuttingDown do
task.wait(0.25)
pcall(function()
local _, hrp, hum = parts()
if not (hrp and hum) then safe = nil return end
if (F.moving or 0) <= 0 then setNoclip(false) end
if hum.Health > 0 and hum.FloorMaterial ~= Enum.Material.Air and F.sanePos(hrp.Position) then
safe = hrp.Position
F.lastSafe = safe
elseif safe and on() and not (F.platform and F.platform.Parent) and (hrp.Position.Y < safe.Y - 80 or not F.sanePos(hrp.Position)) then
setNoclip(false)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.CFrame = CFrame.new(safe + Vector3.new(0, 5, 0))
end
end)
end
end)
function F.sproutFirst()
if not (cfg.hopSprouts and cfg.sproutSprinklers) then return false end
local fn = genv.__FH_sproutPos
local pos = fn and fn()
if not pos then return false end
if F.sprinkledAt and flat(F.sprinkledAt, pos) <= 25 then return false end
return sproutPhase()
end
local ftAt, ftRes = 0, nil
local function findTargetCached()
if F.lock then ftAt, ftRes = 0, nil return findTarget() end
if ftRes and (not ftRes.m.Parent or monsterDead(ftRes.m)) then ftRes, ftAt = nil, 0 end
if os.clock() - ftAt < 0.2 then return ftRes end
ftAt = os.clock()
ftRes = findTarget()
return ftRes
end
local function step()
local _, hrp = parts()
if not hrp then return end

if F.hiveBusy then task.wait(0.25) return end
if F.babyGrab(nil, nil, nil) then return end
if sproutPhase() then return end
local t = findTargetCached()
if t and not (F.tunnelDeathAt and t.label == "Tunnel Bear") then combat(t) return end
if F.kingStart and F.kingPhase() then return end
if F.sproutFirst() then return end
if F.rarePhase() then return end
if F.othersPhase() then return end
do
local ph = {
{ "tunnel", tunnelPhase, F.tunnelStart, 1 },
{ "king", F.kingPhase, F.kingStart, 2 },
}
table.sort(ph, function(a, b2)
local ai, bi = a[3] ~= nil, b2[3] ~= nil
if ai ~= bi then return ai end
return a[4] < b2[4]
end)
for _, e in ipairs(ph) do
if e[2]() then return end
end
end
if sproutPhase() then return end
if lootPhase() then return end
if F.mondoPhase() then return end
setAct("Idle", "")
if cfg.farmTokens then
if sweep(hrp.Position, 130, false, nil, nil, nil, nil, true) then return end
end
task.wait(0.25)
end
task.spawn(function()
while not shuttingDown do
task.wait()
if on() and parts() and not F.pause and not F.dodging then
F.stepping = true
local ok, err = pcall(step)
F.stepping = false
if not ok then
setNoclip(false)
removePlatform()
F.lock = nil
setAct("Error", tostring(err))
warn("[FrostHop] farm error: " .. tostring(err))
task.wait(1)
end
else
if F.platform then removePlatform() end
if F.lastWS then restoreWalk() end
F.tok, F.lock = nil, nil
setAct(cfg.roleAlt and "Alt: search only" or (cfg.farmOn and "Idle" or "Off"), "")
end
end
removePlatform()
end)
end
local function hex(h)
h = (string.gsub(h, "#", ""))
return Color3.fromRGB(tonumber(string.sub(h, 1, 2), 16), tonumber(string.sub(h, 3, 4), 16), tonumber(string.sub(h, 5, 6), 16))
end
C = {
bg = hex("#080D18"),
side = hex("#0B1220"),
card = hex("#111D2D"),
sel = hex("#1A3452"),
line = hex("#2B4968"),
acc = hex("#69D9FF"),
text = hex("#E5F8FF"),
dim = hex("#91A5C2"),
faint = hex("#5C7291"),
deep = hex("#0A1424"),
ice = hex("#BDEBFF"),
}
C.status, C.statusLine, C.btn, C.pill, C.pillText = C.card, C.line, C.sel, C.sel, C.acc
end
FHK.TI = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local U = {}
U.TI_SLOW = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
FHK.TI_TOG = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
function U.tween(o, props, info)
local t = TweenService:Create(o, info or FHK.TI, props)
t:Play()
return t
end
function U.hoverFx(b, base, st)
local function cur() return type(base) == "function" and base() or base end
b.MouseEnter:Connect(function()
local c = cur()
local target = (c.R + c.G + c.B > 1.5) and C.text or C.acc
U.tween(b, { BackgroundColor3 = c:Lerp(target, 0.16) })
if st then U.tween(st, { Color = C.acc }) end
end)
b.MouseLeave:Connect(function()
U.tween(b, { BackgroundColor3 = cur() })
if st then U.tween(st, { Color = C.line }) end
end)
end
function U.pressFx(b)
local sc = Instance.new("UIScale")
sc.Parent = b
b.MouseButton1Down:Connect(function() U.tween(sc, { Scale = 0.96 }) end)
b.MouseButton1Up:Connect(function() U.tween(sc, { Scale = 1 }) end)
b.MouseLeave:Connect(function() U.tween(sc, { Scale = 1 }) end)
end
local function new(class, props, parent)
local o = Instance.new(class)
for k, v in pairs(props) do o[k] = v end
if parent then o.Parent = parent end
return o
end
function U.round(o, r)
new("UICorner", { CornerRadius = type(r) == "number" and UDim.new(0, r) or r }, o)
end
function U.stroke(o, color, thick, transp)
return new("UIStroke", {
Color = color, Thickness = thick or 1, Transparency = transp or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, o)
end
function U.pad(o, t, r, b, l)
new("UIPadding", {
PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r),
PaddingBottom = UDim.new(0, b), PaddingLeft = UDim.new(0, l),
}, o)
end
function U.listLayout(o, gap)
return new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, gap or 0) }, o)
end
function U.glow(parent, radius, thick, transp, color)
local g = new("Frame", {
Name = "Glow", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), ZIndex = parent.ZIndex,
}, parent)
U.round(g, radius)
local s = U.stroke(g, color or C.acc, thick, transp)
return g, s
end
U.orders = setmetatable({}, { __mode = "k" })
function U.nextOrder(p)
U.orders[p] = (U.orders[p] or 0) + 1
return U.orders[p]
end
function U.lbl(parent, props)
local d = {
BackgroundTransparency = 1, BorderSizePixel = 0, Font = Enum.Font.Gotham, TextSize = 14,
TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left,
}
for k, v in pairs(props) do d[k] = v end
return new("TextLabel", d, parent)
end
local function fmt(n)
n = math.floor(tonumber(n) or 0)
local s = tostring(n):reverse():gsub("(%d%d%d)", "%1,"):reverse()
return (string.gsub(s, "^,", ""))
end
function U.fmtTime(sec)
sec = math.floor(sec)
local h, m, s = math.floor(sec / 3600), math.floor(sec % 3600 / 60), sec % 60
if h > 0 then return string.format("%dh %dm %ds", h, m, s) end
if m > 0 then return string.format("%dm %ds", m, s) end
return s .. "s"
end
local live = {}
function U.buildCrystal(root, S, lite, z)
z = z or 1
local parts = {}
local c = S / 2
local function part(w, h, x, y, rot, color, tr, zi, circle)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromOffset(x, y)
f.Size = UDim2.fromOffset(w, h)
f.Rotation = rot
f.BackgroundColor3 = color
f.BackgroundTransparency = tr
f.BorderSizePixel = 0
f.ZIndex = zi
if circle then
local u = Instance.new("UICorner")
u.CornerRadius = UDim.new(1, 0)
u.Parent = f
end
f.Parent = root
parts[#parts + 1] = f
return f
end
part(S * 0.64, S * 0.64, c, c, 0, C.acc, 0.8, z, true)
local barT = math.max(1.5, S * 0.075)
for k = 0, 2 do
part(S * 0.96, barT, c, c, k * 60, C.ice, 0, z + 1, true)
end
for k = 0, 5 do
local a = k * 60
local rad = math.rad(a)
local d = math.max(2.5, S * 0.19)
part(d, d, c + math.cos(rad) * S * 0.43, c + math.sin(rad) * S * 0.43, a + 45, C.text, 0, z + 2)
if not lite then
local d2 = math.max(2, S * 0.12)
part(d2, d2, c + math.cos(rad) * S * 0.26, c + math.sin(rad) * S * 0.26, a + 45, C.text, 0.1, z + 2)
end
end
part(S * 0.2, S * 0.2, c, c, 45, C.acc, 0, z + 3)
part(S * 0.09, S * 0.09, c, c, 45, C.text, 0, z + 4)
return parts
end
function U.makeLogoBox(parent, size, props, class, circle)
props.Size = UDim2.fromOffset(size, size)
props.BackgroundColor3 = C.sel
props.BorderSizePixel = 0
local box = new(class or "Frame", props, parent)
local r = math.floor(size * 0.3)
if circle then
U.round(box, UDim.new(0.5, 0))
U.stroke(box, C.acc, 1, 0.45)
else
U.round(box, r)
U.stroke(box, C.acc, 1, 0.45)
U.glow(box, r, 5, 0.87)
end
local inner = math.floor(size * 0.72)
local crystalRoot = new("Frame", {
Name = "FrostHopCrystal",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(inner, inner),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = box.ZIndex + 2,
}, box)
U.buildCrystal(crystalRoot, inner, false, crystalRoot.ZIndex)
return box
end
local W, H, SIDE, HEAD = 540, 360, 150, 66
local guiParent
pcall(function() guiParent = (gethui and gethui()) end)
if not guiParent then
local ok, cg = pcall(function() return game:GetService("CoreGui") end)
guiParent = ok and cg or lp:WaitForChild("PlayerGui")
end
pcall(function()
local stale = guiParent:FindFirstChild("FrostHop_UI_x7q")
if stale then stale:Destroy() end
end)
local gui = new("ScreenGui", {
Name = "FrostHop_UI_x7q", ResetOnSpawn = false, DisplayOrder = 1, IgnoreGuiInset = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

do
local GuiSvc = game:GetService("GuiService")
local hiddenByMenu = false
conns[#conns + 1] = GuiSvc.MenuOpened:Connect(function()
if gui.Parent and gui.Enabled then
hiddenByMenu = true
gui.Enabled = false
end
end)
conns[#conns + 1] = GuiSvc.MenuClosed:Connect(function()
if hiddenByMenu and gui.Parent then gui.Enabled = true end
hiddenByMenu = false
end)
end
local function viewport()
local s = gui.AbsoluteSize
if s.X > 0 and s.Y > 0 then return s end
local cam = workspace.CurrentCamera
return cam and cam.ViewportSize or Vector2.new(800, 400)
end
local main = new("Frame", {
Size = UDim2.new(0, W, 0, H), Position = UDim2.fromOffset(0, 0),
BackgroundColor3 = C.bg, BorderSizePixel = 0, ClipsDescendants = true, Active = true,
}, gui)
U.round(main, 20)
local mainStroke = U.stroke(main, C.line, 1, 0)
local uiScale = new("UIScale", {}, main)
if not LEAN then
local shimmer = new("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, C.line),
ColorSequenceKeypoint.new(0.5, C.acc:Lerp(C.line, 0.2)),
ColorSequenceKeypoint.new(1, C.line),
}),
Rotation = 30, Offset = Vector2.new(-1, 0),
}, mainStroke)
TweenService:Create(shimmer, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false, 1),
{ Offset = Vector2.new(1, 0) }):Play()
end
local snow = new("Frame", {
Name = "Snow", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), ClipsDescendants = true, ZIndex = 0,
}, main)
if cfg.bgSnow and not LEAN then
for _ = 1, 9 do
local sz = math.random(2, 4)
local x = math.random(5, 95) / 100
local dur = 9 + math.random() * 8
local f = new("Frame", {
Size = UDim2.fromOffset(sz, sz), Position = UDim2.new(x, 0, 0, -6), Rotation = 45, BackgroundColor3 = C.ice,
BackgroundTransparency = 0.86 + math.random() * 0.08, BorderSizePixel = 0, ZIndex = 0,
}, snow)
TweenService:Create(f, TweenInfo.new(dur, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false, math.random() * dur),
{ Position = UDim2.new(x + (math.random() - 0.5) * 0.12, 0, 1, 6) }):Play()
end
end
local function targetScale()
local vp = viewport()
return math.min(1, (vp.X - 16) / W, (vp.Y - 16) / H)
end
local function fitScale() uiScale.Scale = targetScale() end
local function clampFrame(f, w, h, s)
local vp = viewport()
local x = math.clamp(f.Position.X.Offset, 0, math.max(0, vp.X - w * s))
local y = math.clamp(f.Position.Y.Offset, 0, math.max(0, vp.Y - h * s))
f.Position = UDim2.fromOffset(x, y)
end
local veil = new("Frame", {
Name = "Veil", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.bg, BackgroundTransparency = 1, BorderSizePixel = 0,
ZIndex = 50, Visible = false,
}, main)
do
local fx = new("Frame", {
Name = "FrostFX", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0),
ClipsDescendants = true, ZIndex = 60, Active = false,
}, main)
local P_INFO = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local MAX_PARTICLES = 20
local activeParticles = 0
local canvasOk = true
local function newParticleRoot(size)
local root
if canvasOk then
local ok, inst = pcall(Instance.new, "CanvasGroup")
if ok and inst then root = inst else canvasOk = false end
end
root = root or Instance.new("Frame")
root.BackgroundTransparency = 1
root.BorderSizePixel = 0
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Size = UDim2.fromOffset(size, size)
return root
end
local function burst(px, py)
local n = math.random(3, 5)
local base = math.random() * math.pi * 2
for i = 1, n do
if activeParticles >= MAX_PARTICLES or not fx.Parent then return end
activeParticles = activeParticles + 1
local size = math.random(9, 15)
local root = newParticleRoot(size)
local parts = U.buildCrystal(root, size, true, 1)
local rot0 = math.random(0, 359)
root.Position = UDim2.fromOffset(px, py)
root.Rotation = rot0
root.Parent = fx
local ang = base + (i - 1) * (math.pi * 2 / n) + (math.random() - 0.5) * 0.8
local dist = math.random(9, 22)
local props = {
Position = UDim2.fromOffset(px + math.cos(ang) * dist, py + math.sin(ang) * dist),
Rotation = rot0 + math.random(-160, 160),
}
if root:IsA("CanvasGroup") then
props.GroupTransparency = 1
else
for _, p in ipairs(parts) do
TweenService:Create(p, P_INFO, { BackgroundTransparency = 1 }):Play()
end
end
local finished = false
local tw = TweenService:Create(root, P_INFO, props)
local conn
local function finish()
if finished then return end
finished = true
activeParticles = activeParticles - 1
if conn then conn:Disconnect() end
root:Destroy()
end
conn = tw.Completed:Connect(finish)
tw:Play()
task.delay(0.35, finish)
end
end
conns[#conns + 1] = UserInputService.InputBegan:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
if not (gui.Enabled and main.Visible and fx.Parent) then return end
local p, ap, as = i.Position, fx.AbsolutePosition, fx.AbsoluteSize
local rx, ry = p.X - ap.X, p.Y - ap.Y
if rx < 0 or ry < 0 or rx > as.X or ry > as.Y then return end
local s = uiScale.Scale
if s <= 0 then s = 1 end
burst(rx / s, ry / s)
end)
end
local square
do
square = new("TextButton", {
Position = UDim2.fromOffset(16, 120), Size = UDim2.fromOffset(360, 54), BackgroundColor3 = C.bg,
BorderSizePixel = 0, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 2,
}, gui)
U.round(square, 27)
U.stroke(square, C.acc, 1, 0.55)
U.makeLogoBox(square, 38, { Position = UDim2.fromOffset(8, 8), ZIndex = 3 }, nil, true)
local sqTitle = U.lbl(square, { Position = UDim2.fromOffset(56, 7), Size = UDim2.new(1, -200, 0, 20), Text = "", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = C.text, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3 })
local sqSub = U.lbl(square, { Position = UDim2.fromOffset(56, 28), Size = UDim2.new(1, -200, 0, 18), Text = "", TextSize = 12, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3 })
local sqNum = U.lbl(square, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 7), Size = UDim2.fromOffset(130, 20), Text = "0", Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = C.acc, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3 })
local sqUnit = U.lbl(square, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 28), Size = UDim2.fromOffset(130, 18), Text = "rewards", TextSize = 12, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3 })
task.spawn(function()
while not shuttingDown do
task.wait(0.5)
if square.Visible then
pcall(function()
local F = RLY.F
local mode = F and F.mode
if not mode then
mode = (cfg.hopVic and "Vichop") or (cfg.hopWindy and "Windy") or (cfg.hopSprouts and "Sprouts") or ((cfg.hopBosses or cfg.hopMondo) and "Bosses") or "Hopper"
end
sqTitle.Text = mode .. " - " .. (cfg.enabled and "running" or "stopped") .. " " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers
local act, det = F and F.act or "Idle", F and F.detail or ""
local sub
if string.sub(act, 1, 9) == "Attacking" then
sub = act .. (det ~= "" and (" at " .. det) or "")
elseif act ~= "Idle" and act ~= "Off" and act ~= "Error" then
sub = act .. (det ~= "" and (" - " .. det) or "")
else
sub = statusText
end
do
local short = tostring(sub)
short = short:gsub("Attacking ", "Hit "):gsub("Tunnel Bear", "Tunnel"):gsub("King Beetle", "King"):gsub("Mondo Chick", "Mondo")
short = short:gsub("waiting for it to appear", "waiting for it")
sqSub.Text = short
end
local tix, sting = 0, 0
for k, v in pairs(rewards.earned) do
local d = math.max(0, v - (rewards.srv[k] or 0))
local n = norm(k)
if fixedSets[11][n] then sting = sting + d end
if fixedSets[1][n] then tix = tix + d end
end
local fv = (F and F.foundVic) or mode == "Vichop"
local ft = (F and F.foundTix) or (mode ~= "Vichop" and mode ~= "Hopper")
if fv and ft then
sqNum.Text, sqUnit.Text = fmt(sting) .. " - " .. fmt(tix), "stingers - tickets"
elseif fv then
sqNum.Text, sqUnit.Text = fmt(sting), "stingers"
else
sqNum.Text, sqUnit.Text = fmt(tix), "tickets"
end
end)
end
end
end)
end
local sqScale = new("UIScale", {}, square)
local function placeInitial()
fitScale()
local vp = viewport()
local s = uiScale.Scale
local wx = cfg.win.x >= 0 and cfg.win.x or (vp.X - W * s) / 2
local wy = cfg.win.y >= 0 and cfg.win.y or (vp.Y - H * s) / 2
main.Position = UDim2.fromOffset(wx, wy)
clampFrame(main, W, H, s)
local sx = cfg.sq.x >= 0 and cfg.sq.x or 16
local sy = cfg.sq.y >= 0 and cfg.sq.y or vp.Y * 0.35
square.Position = UDim2.fromOffset(sx, sy)
clampFrame(square, 360, 54, 1)
end
placeInitial()
conns[#conns + 1] = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
fitScale()
clampFrame(main, W, H, uiScale.Scale)
clampFrame(square, 360, 54, 1)
end)
local function makeDraggable(handle, target, w, h, getScale, onTap, onDone)
local dragging, moved, startPos, startMouse = false, false, nil, nil
handle.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
moved = false
startMouse = i.Position
startPos = target.Position
i.Changed:Connect(function()
if i.UserInputState == Enum.UserInputState.End and dragging then
dragging = false
if moved then
if onDone then onDone() end
elseif onTap then
onTap()
end
end
end)
end
end)
conns[#conns + 1] = UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - startMouse
if d.Magnitude > 6 then moved = true end
if moved then
target.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
clampFrame(target, w, h, getScale())
end
end
end)
end
local function setCollapsed(v, animate)
cfg.collapsed = v
saveCfg()
if not animate then
main.Visible = not v
square.Visible = v
return
end
if v then
local sc = uiScale.Scale
local wx, wy = main.Position.X.Offset, main.Position.Y.Offset
local ww, wh = W * sc, H * sc
local ex, ey = square.Position.X.Offset + 180, square.Position.Y.Offset + 27
local FL = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
pcall(function()
local layer = new("Frame", {
Name = "FrostFlakes", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0),
ZIndex = 100, Active = false,
}, gui)
local canvas = true
for _ = 1, 14 do
local size = math.random(8, 13)
local root
if canvas then
local okC, inst = pcall(Instance.new, "CanvasGroup")
if okC and inst then root = inst else canvas = false end
end
root = root or Instance.new("Frame")
root.BackgroundTransparency = 1
root.BorderSizePixel = 0
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Size = UDim2.fromOffset(size, size)
local parts = U.buildCrystal(root, size, true, 1)
root.Position = UDim2.fromOffset(wx + math.random() * ww, wy + math.random() * wh)
root.Rotation = math.random(0, 359)
root.Parent = layer
local props = {
Position = UDim2.fromOffset(ex + (math.random() - 0.5) * 10, ey + (math.random() - 0.5) * 10),
Rotation = root.Rotation + math.random(-200, 200),
}
if root:IsA("CanvasGroup") then
props.GroupTransparency = 1
else
for _, p in ipairs(parts) do U.tween(p, { BackgroundTransparency = 1 }, FL) end
end
U.tween(root, props, FL)
end
task.delay(0.4, function() layer:Destroy() end)
end)
veil.BackgroundTransparency = 1
veil.Visible = true
U.tween(veil, { BackgroundTransparency = 0 }, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
U.tween(uiScale, { Scale = targetScale() * 0.9 }, FL)
task.delay(0.16, function()
if not cfg.collapsed then return end
main.Visible = false
veil.Visible = false
fitScale()
end)
task.delay(0.3, function()
if not cfg.collapsed then return end
sqScale.Scale = 0.85
square.Visible = true
U.tween(sqScale, { Scale = 1 }, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
end)
else
square.Visible = false
local target = targetScale()
uiScale.Scale = target * 0.92
veil.BackgroundTransparency = 0
veil.Visible = true
main.Visible = true
U.tween(uiScale, { Scale = target }, U.TI_SLOW)
local t = U.tween(veil, { BackgroundTransparency = 1 }, U.TI_SLOW)
t.Completed:Connect(function()
if not cfg.collapsed then veil.Visible = false end
end)
end
end
local sidebar = new("Frame", { Size = UDim2.new(0, SIDE, 1, 0), BackgroundColor3 = C.side, BorderSizePixel = 0 }, main)
U.round(sidebar, 20)
new("Frame", { Position = UDim2.new(1, -24, 0, 0), Size = UDim2.new(0, 24, 1, 0), BackgroundColor3 = C.side, BorderSizePixel = 0 }, sidebar)
new("Frame", { Position = UDim2.new(1, -1, 0, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = C.line, BorderSizePixel = 0 }, sidebar)
U.makeLogoBox(sidebar, 40, { Position = UDim2.new(0, 12, 0, 13), ZIndex = 3 })
local displayName = (lp.DisplayName and lp.DisplayName ~= "") and lp.DisplayName or lp.Name
U.lbl(sidebar, { Position = UDim2.new(0, 60, 0, 13), Size = UDim2.new(1, -66, 0, 22), Text = FHK.UI_NAME, Font = Enum.Font.GothamBold, TextSize = 16, ZIndex = 3 })
U.lbl(sidebar, { Position = UDim2.new(0, 60, 0, 33), Size = UDim2.new(1, -66, 0, 18), Text = displayName, TextSize = 12, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3 })
local sideList = new("ScrollingFrame", {
Position = UDim2.new(0, 0, 0, 68), Size = UDim2.new(1, 0, 1, -72), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 3,
}, sidebar)
U.pad(sideList, 0, 12, 6, 12)
U.listLayout(sideList, 3)
local function section(text)
local l = U.lbl(sideList, {
Size = UDim2.new(1, 0, 0, 24), Text = text, Font = Enum.Font.GothamBold, TextSize = 11,
TextColor3 = C.faint, LayoutOrder = U.nextOrder(sideList), TextYAlignment = Enum.TextYAlignment.Bottom, ZIndex = 3,
})
U.pad(l, 0, 0, 3, 6)
end
local header = new("Frame", {
Position = UDim2.new(0, SIDE, 0, 0), Size = UDim2.new(1, -SIDE, 0, HEAD), BackgroundTransparency = 1,
}, main)
local pageTitle = U.lbl(header, { Position = UDim2.new(0, 18, 0, 12), Size = UDim2.new(1, -190, 0, 26), Text = "Main", Font = Enum.Font.GothamBold, TextSize = 21 })
local pageSub = U.lbl(header, { Position = UDim2.new(0, 18, 0, 38), Size = UDim2.new(1, -170, 0, 18), Text = "", TextSize = 12, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd })
local body = new("Frame", {
Position = UDim2.new(0, SIDE, 0, HEAD), Size = UDim2.new(1, -SIDE, 1, -HEAD), BackgroundTransparency = 1, ClipsDescendants = true,
}, main)
do
local function headerButton(text, size, x, fontSize)
local b = new("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0, 32), Size = UDim2.new(0, 26, 0, 26),
BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamMedium, TextSize = fontSize, TextColor3 = C.dim, AutoButtonColor = false,
}, header)
b.MouseEnter:Connect(function() U.tween(b, { TextColor3 = C.acc }) end)
b.MouseLeave:Connect(function() U.tween(b, { TextColor3 = C.dim }) end)
return b
end
local btnClose = headerButton("x", 26, -10, 20)
local btnDrag = headerButton("-", 26, -40, 22)
local pill = new("Frame", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -72, 0, 32), Size = UDim2.new(0, 64, 0, 24),
BackgroundColor3 = C.pill, BorderSizePixel = 0,
}, header)
U.round(pill, 12)
U.stroke(pill, C.line, 1, 0.3)
U.lbl(pill, { Size = UDim2.new(1, 0, 1, 0), Text = FHK.VERSION, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.pillText, TextXAlignment = Enum.TextXAlignment.Center })
local dotsHandle = U.lbl(main, {
AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, SIDE / 2, 1, -1), Size = UDim2.new(0, 60, 0, 14),
Text = ". . .", TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Center, Active = true,
})
local function savePos()
cfg.win.x = main.Position.X.Offset
cfg.win.y = main.Position.Y.Offset
saveCfg()
end
local function winScale() return uiScale.Scale end
makeDraggable(header, main, W, H, winScale, nil, savePos)
makeDraggable(btnDrag, main, W, H, winScale, nil, savePos)
makeDraggable(dotsHandle, main, W, H, winScale, nil, savePos)
makeDraggable(square, square, 360, 54, function() return 1 end, function() setCollapsed(false, true) end, function()
cfg.sq.x = square.Position.X.Offset
cfg.sq.y = square.Position.Y.Offset
saveCfg()
end)
btnClose.MouseButton1Click:Connect(function() setCollapsed(true, true) end)

end
local pages, wraps, tabs = {}, {}, {}
local pageInfo = {}
local currentTab
local addTab, selectTab
do
local ICON_IMG = { Main = 98755624629571, Vichop = 83626408925438, Sprouts = 100091687832508, Windy = 114551690399915,
Bosses = 127843403295538, Planters = 72934574245145 }
local ICON_DRAW = {
Settings = { { "c", 12, 12, 6 }, { "c", 12, 12, 2.4 },
{ "l", 18, 12, 21, 12 }, { "l", 16.2, 16.2, 18.4, 18.4 }, { "l", 12, 18, 12, 21 }, { "l", 7.8, 16.2, 5.6, 18.4 },
{ "l", 6, 12, 3, 12 }, { "l", 7.8, 7.8, 5.6, 5.6 }, { "l", 12, 6, 12, 3 }, { "l", 16.2, 7.8, 18.4, 5.6 } },
Main = { { "l", 4, 11, 12, 5 }, { "l", 12, 5, 20, 11 }, { "l", 5, 10, 5, 20 }, { "l", 19, 10, 19, 20 },
{ "l", 5, 20, 19, 20 }, { "l", 10, 20, 10, 15 }, { "l", 14, 20, 14, 15 }, { "l", 10, 15, 14, 15 } },
Vichop = { { "l", 12, 3, 15, 13 }, { "l", 15, 13, 12, 21 }, { "l", 12, 21, 9, 13 }, { "l", 9, 13, 12, 3 } },
Sprouts = { { "l", 12, 21, 12, 11 }, { "o", 7.6, 8.2, 9.5, 5.2, 35 }, { "o", 16.4, 6.6, 9.5, 5.2, -35 } },
Windy = { { "l", 3, 8, 13, 8 }, { "l", 3, 12, 17, 12 }, { "l", 3, 16, 10, 16 }, { "c", 15.5, 6, 2.3 }, { "c", 19, 14.2, 2.3 } },
Bosses = { { "l", 4, 18, 4, 8 }, { "l", 4, 8, 9, 13 }, { "l", 9, 13, 12, 6 }, { "l", 12, 6, 15, 13 }, { "l", 15, 13, 20, 8 },
{ "l", 20, 8, 20, 18 }, { "l", 4, 18, 20, 18 } },
Planters = { { "l", 6, 12, 18, 12 }, { "l", 6, 12, 8, 20 }, { "l", 18, 12, 16, 20 }, { "l", 8, 20, 16, 20 },
{ "l", 12, 12, 12, 7 }, { "c", 12, 5, 2.6 } },
}
local function drawIcon(parent, key, color)
local box = new("Frame", {
Name = "DrawnIcon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 20, 0.5, 0),
Size = UDim2.fromOffset(20, 20), ZIndex = 4,
}, parent)
local parts = {}
local k = 20 / 24
for _, t in ipairs(ICON_DRAW[key] or {}) do
if t[1] == "l" then
local x1, y1, x2, y2 = t[2] * k, t[3] * k, t[4] * k, t[5] * k
local dx, dy = x2 - x1, y2 - y1
local f = new("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2),
Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + 1.6, 1.6), Rotation = math.deg(math.atan2(dy, dx)),
BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = 4,
}, box)
U.round(f, UDim.new(1, 0))
parts[#parts + 1] = { frame = f }
else
local w, h, rot
if t[1] == "c" then
w, h, rot = t[4] * 2 * k, t[4] * 2 * k, 0
else
w, h, rot = t[4] * k, t[5] * k, t[6]
end
local f = new("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(t[2] * k, t[3] * k), Size = UDim2.fromOffset(w, h),
Rotation = rot, BackgroundTransparency = 1, ZIndex = 4,
}, box)
U.round(f, UDim.new(1, 0))
parts[#parts + 1] = { stroke = new("UIStroke", { Color = color, Thickness = 1.6 }, f) }
end
end
return parts
end
local function paintIcon(t, color)
if t.img then U.tween(t.img, { ImageColor3 = color }) end
for _, p in ipairs(t.parts or {}) do
if p.stroke then U.tween(p.stroke, { Color = color }) else U.tween(p.frame, { BackgroundColor3 = color }) end
end
end
local hl = new("Frame", {
Name = "TabHighlight", BackgroundColor3 = C.sel, BorderSizePixel = 0, ZIndex = 2, Visible = false,
Size = UDim2.fromOffset(100, 36),
}, sidebar)
U.round(hl, 12)
U.stroke(hl, C.acc, 1, 0.2)
U.glow(hl, 12, 5, 0.8)
local HL = { info = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), target = nil, tw = nil, job = 0 }
function HL.calc(t)
local sc = uiScale.Scale
if sc <= 0 then sc = 1 end
local ap, as, sp = t.btn.AbsolutePosition, t.btn.AbsoluteSize, sidebar.AbsolutePosition
local lw = sideList.AbsoluteSize.X
if lw <= 0 or as.Y <= 0 then return nil end
local cy = ap.Y + as.Y / 2
return UDim2.fromOffset((sideList.AbsolutePosition.X - sp.X) / sc + 12, (cy - sp.Y) / sc - 18),
UDim2.fromOffset(lw / sc - 24, 36)
end
function HL.move(t, animate)
if not t then return end
HL.target = t
HL.job = HL.job + 1
local job = HL.job
local function apply(pos, size)
if HL.tw then HL.tw:Cancel() HL.tw = nil end
if animate and hl.Visible then
HL.tw = U.tween(hl, { Position = pos, Size = size }, HL.info)
else
hl.Position, hl.Size = pos, size
hl.Visible = true
end
end
local pos, size = HL.calc(t)
if pos then return apply(pos, size) end
task.spawn(function()
for _ = 1, 20 do
task.wait()
if job ~= HL.job then return end
local p2, s2 = HL.calc(t)
if p2 then return apply(p2, s2) end
end
end)
end
sideList:GetPropertyChangedSignal("CanvasPosition"):Connect(function() HL.move(HL.target, false) end)
main:GetPropertyChangedSignal("Visible"):Connect(function()
if main.Visible and HL.target then task.defer(HL.move, HL.target, false) end
end)
selectTab = function(name)
local first = currentTab == nil
for n, t in pairs(tabs) do
local on = (n == name)
t.on = on
U.tween(t.selBg, { BackgroundTransparency = 1 }, U.TI_SLOW)
U.tween(t.label, { TextColor3 = on and C.text or C.dim })
paintIcon(t, on and C.acc or C.dim)
end
HL.move(tabs[name], not first)
for n, w in pairs(wraps) do
local show = (n == name)
if show and currentTab ~= name then
pages[n].Position = UDim2.new(0, 0, 0, 10)
w.Visible = true
U.tween(pages[n], { Position = UDim2.new(0, 0, 0, 0) }, U.TI_SLOW)
if w:IsA("CanvasGroup") then
w.GroupTransparency = 1
U.tween(w, { GroupTransparency = 0 }, U.TI_SLOW)
end
else
w.Visible = show
end
end
currentTab = name
pageTitle.Text = name
pageSub.Text = pageInfo[name] or ""
if cfg.tab ~= name then
cfg.tab = name
saveCfg()
end
end
addTab = function(name, iconKey, subtitle)
pageInfo[name] = subtitle
local b = new("TextButton", {
Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0,
LayoutOrder = U.nextOrder(sideList), ZIndex = 3,
}, sideList)
U.pressFx(b)
local selBg = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.sel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3 }, b)
U.round(selBg, 12)
local selStroke = U.stroke(selBg, C.acc, 1, 1)
local _, glowStroke = U.glow(selBg, 12, 5, 1)
local t = { btn = b, selBg = selBg, selStroke = selStroke, glowStroke = glowStroke, on = false, key = iconKey }
local img = new("ImageLabel", {
BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 20, 0.5, 0),
Size = UDim2.fromOffset(18, 18), Image = "rbxassetid://" .. tostring(ICON_IMG[iconKey] or 0), ImageColor3 = C.dim,
ScaleType = Enum.ScaleType.Fit, ZIndex = 4,
}, b)
t.img = img
task.delay(ICON_IMG[iconKey] and 8 or 0, function()
if img.Parent and (not ICON_IMG[iconKey] or not img.IsLoaded) then
img:Destroy()
t.img = nil
t.parts = drawIcon(b, iconKey, t.on and C.acc or C.dim)
end
end)
t.label = U.lbl(b, { Position = UDim2.new(0, 40, 0, 0), Size = UDim2.new(1, -44, 1, 0), Text = name, TextSize = 14, Font = Enum.Font.GothamMedium, TextColor3 = C.dim, ZIndex = 4 })
tabs[name] = t
b.MouseEnter:Connect(function()
if not t.on then U.tween(selBg, { BackgroundTransparency = 0.65 }) end
end)
b.MouseLeave:Connect(function()
if not t.on then U.tween(selBg, { BackgroundTransparency = 1 }) end
end)
local wrap
local okGroup, grp = pcall(Instance.new, "CanvasGroup")
if okGroup and grp then
wrap = grp
wrap.BackgroundTransparency = 1
wrap.BorderSizePixel = 0
wrap.Size = UDim2.new(1, 0, 1, 0)
wrap.Visible = false
wrap.Parent = body
else
wrap = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false }, body)
end
local page = new("ScrollingFrame", {
Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
ScrollBarImageColor3 = C.line, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
}, wrap)
U.pad(page, 4, 14, 14, 14)
U.listLayout(page, 8)
pages[name] = page
wraps[name] = wrap
b.MouseButton1Click:Connect(function() selectTab(name) end)
return page
end
end
local function card(page, title)
local f = new("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.card,
BorderSizePixel = 0, LayoutOrder = U.nextOrder(page),
}, page)
U.round(f, 14)
U.stroke(f, C.line, 1, 0.35)
U.pad(f, 4, 14, 4, 14)
U.listLayout(f, 0)
if title then
U.lbl(f, { Size = UDim2.new(1, 0, 0, 30), Text = title, Font = Enum.Font.GothamBold, TextSize = 14, LayoutOrder = U.nextOrder(f) })
end
return f
end
local function row(c, h)
return new("Frame", { Size = UDim2.new(1, 0, 0, h or 38), BackgroundTransparency = 1, LayoutOrder = U.nextOrder(c) }, c)
end
local function rowLabel(r, t)
return U.lbl(r, { Size = UDim2.new(1, -110, 1, 0), Text = t, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd })
end
local function addToggle(c, text, key, onChange)
local r = row(c)
rowLabel(r, text)
local sw = new("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 46, 0, 24),
Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = C.deep,
}, r)
U.round(sw, 12)
local sst = U.stroke(sw, C.line, 1, 0)
U.pressFx(sw)
local knob = new("Frame", {
AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.new(0, 18, 0, 18),
BackgroundColor3 = C.dim, BorderSizePixel = 0,
}, sw)
U.round(knob, 9)
local function refresh(animate)
local on = cfg[key]
local kp = { Position = on and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = on and C.bg or C.dim }
local sp = { BackgroundColor3 = on and C.acc or C.deep }
local lp2 = { Color = on and C.acc or C.line }
if animate then
U.tween(knob, kp, FHK.TI_TOG)
U.tween(sw, sp)
U.tween(sst, lp2)
else
for k, v in pairs(kp) do knob[k] = v end
for k, v in pairs(sp) do sw[k] = v end
for k, v in pairs(lp2) do sst[k] = v end
end
end
refresh(false)
sw.MouseButton1Click:Connect(function()
cfg[key] = not cfg[key]
refresh(true)
saveCfg()
if onChange then onChange(cfg[key]) end
end)
return refresh
end
local function addStepper(c, text, key, lo, hi, step)
local r = row(c)
rowLabel(r, text)
local function mk(txt, x)
local b = new("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.new(0, 34, 0, 28),
BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = txt, Font = Enum.Font.GothamBold, TextSize = 16,
TextColor3 = C.text, AutoButtonColor = false,
}, r)
U.round(b, 10)
local st = U.stroke(b, C.line, 1, 0.2)
U.hoverFx(b, C.btn, st)
U.pressFx(b)
return b
end
local plus = mk("+", 0)
local val = U.lbl(r, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -38, 0.5, 0), Size = UDim2.new(0, 40, 0, 28),
Text = tostring(cfg[key]), Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Center,
})
local minus = mk("-", -78)
local function bump(d)
cfg[key] = math.clamp((cfg[key] or 0) + d * (step or 1), lo, hi)
val.Text = tostring(cfg[key])
saveCfg()
end
plus.MouseButton1Click:Connect(function() bump(1) end)
minus.MouseButton1Click:Connect(function() bump(-1) end)
end
local sliderRefresh = {}
local function addSlider(c, text, key, lo, hi, pairKey, isMin, suffix, scale)
local HANDLE, TRACK_H = 26, 14
suffix = suffix or ""
local function shown(v) return tostring(scale and (v * scale) or v) end
cfg[key] = math.clamp(math.floor(tonumber(cfg[key]) or lo), lo, hi)
local r = row(c, 60)
U.lbl(r, { Position = UDim2.new(0, 0, 0, 4), Size = UDim2.new(1, -70, 0, 22), Text = text, TextColor3 = C.dim })
local val = U.lbl(r, {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 4), Size = UDim2.new(0, 70, 0, 22),
Text = shown(cfg[key]) .. suffix, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = C.acc,
})
local hit = new("TextButton", {
Position = UDim2.new(0, 0, 0, 28), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
}, r)
local track = new("Frame", {
AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, HANDLE / 2, 0.5, 0), Size = UDim2.new(1, -HANDLE, 0, TRACK_H),
BackgroundColor3 = C.deep, BorderSizePixel = 0, ZIndex = 2,
}, hit)
U.round(track, UDim.new(0.5, 0))
U.stroke(track, C.line, 1, 0.1)
U.glow(track, UDim.new(0.5, 0), 4, 0.9)
local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.acc, BorderSizePixel = 0, ZIndex = 3 }, track)
U.round(fill, UDim.new(0.5, 0))
new("UIGradient", { Color = ColorSequence.new(C.acc:Lerp(C.line, 0.35), C.acc) }, fill)
U.glow(fill, UDim.new(0.5, 0), 3, 0.78)
local knob = new("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(HANDLE, HANDLE),
BackgroundTransparency = 1, ZIndex = 5,
}, track)
local knobScale = new("UIScale", {}, knob)
U.buildCrystal(knob, HANDLE, false, 5)
local function frac() return (cfg[key] - lo) / math.max(1, hi - lo) end
local function place(f, animate)
f = math.clamp(f, 0, 1)
fill.Visible = f > 0.004
local fs, kp, kr = UDim2.new(f, 0, 1, 0), UDim2.new(f, 0, 0.5, 0), f * 120
if animate then
U.tween(fill, { Size = fs })
U.tween(knob, { Position = kp, Rotation = kr })
else
fill.Size, knob.Position, knob.Rotation = fs, kp, kr
end
end
local function refresh()
val.Text = shown(cfg[key]) .. suffix
place(frac(), true)
end
sliderRefresh[key] = refresh
val.Text = shown(cfg[key]) .. suffix
place(frac(), false)
local function setValue(v)
v = math.clamp(v, lo, hi)
if v == cfg[key] then return end
cfg[key] = v
val.Text = shown(v) .. suffix
if pairKey then
if isMin and cfg[key] > cfg[pairKey] then
cfg[pairKey] = cfg[key]
if sliderRefresh[pairKey] then sliderRefresh[pairKey]() end
elseif (not isMin) and cfg[key] < cfg[pairKey] then
cfg[pairKey] = cfg[key]
if sliderRefresh[pairKey] then sliderRefresh[pairKey]() end
end
end
end
local dragging, dragInput, scroller = false, nil, nil
local function fromInput(pos)
local w = track.AbsoluteSize.X
if w <= 0 then return end
local f = math.clamp((pos.X - track.AbsolutePosition.X) / w, 0, 1)
setValue(lo + math.floor(f * (hi - lo) + 0.5))
place(f, false)
end
local function finish()
if not dragging then return end
dragging, dragInput = false, nil
if scroller then scroller.ScrollingEnabled = true end
scroller = nil
U.tween(knobScale, { Scale = 1 }, FHK.TI_TOG)
refresh()
saveCfg()
end
hit.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging, dragInput = true, i
scroller = hit:FindFirstAncestorOfClass("ScrollingFrame")
if scroller then scroller.ScrollingEnabled = false end
U.tween(knobScale, { Scale = 1.18 }, FHK.TI_TOG)
fromInput(i.Position)
end
end)
conns[#conns + 1] = UserInputService.InputChanged:Connect(function(i)
if not dragging then return end
if i.UserInputType == Enum.UserInputType.MouseMovement or (i.UserInputType == Enum.UserInputType.Touch and i == dragInput) then
fromInput(i.Position)
end
end)
conns[#conns + 1] = UserInputService.InputEnded:Connect(function(i)
if dragging and (i == dragInput or i.UserInputType == Enum.UserInputType.MouseButton1) then finish() end
end)
end
local function addStat(c, text, getter)
local r = row(c, 34)
rowLabel(r, text)
local v = U.lbl(r, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 160, 1, 0),
Text = "0", Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Right,
})
live[#live + 1] = function() local s = getter() if v.Text ~= s then v.Text = s end end
return v
end
local function addTextBox(c, text, key, placeholder, onChange)
local r = row(c)
U.lbl(r, { Size = UDim2.new(0.5, 0, 1, 0), Text = text, TextColor3 = C.dim })
local box = new("TextBox", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.45, 0, 0, 28),
BackgroundColor3 = C.deep, BorderSizePixel = 0, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = C.text,
PlaceholderText = placeholder or "", PlaceholderColor3 = C.faint, Text = tostring(cfg[key]), ClearTextOnFocus = false,
}, r)
U.round(box, 10)
local st = U.stroke(box, C.line, 1, 0.1)
box.Focused:Connect(function() U.tween(st, { Color = C.acc }) end)
box.FocusLost:Connect(function()
U.tween(st, { Color = C.line })
cfg[key] = box.Text
saveCfg()
if onChange then onChange(box.Text) end
end)
return box
end
local function addButton(c, text, cb, color)
local b = new("TextButton", {
Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = color or C.btn, BorderSizePixel = 0, Text = text,
Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = C.text, LayoutOrder = U.nextOrder(c), AutoButtonColor = false,
}, c)
U.round(b, 10)
local st = U.stroke(b, C.line, 1, 0.2)
U.hoverFx(b, color or C.btn, st)
U.pressFx(b)
b.MouseButton1Click:Connect(function() cb(b) end)
return b
end
local function addNote(c, text, h)
local l = U.lbl(c, {
Size = UDim2.new(1, 0, 0, h or 34), Text = text, TextSize = 12, TextColor3 = C.faint, TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Center, LayoutOrder = U.nextOrder(c),
})
return l
end
local function footer(page)
U.lbl(page, {
Size = UDim2.new(1, 0, 0, 26), Text = "RightShift hides  |  drag the title to move", TextSize = 12,
TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 9999,
})
end
local controls = {}
local function addStatusCard(page)
local f = new("Frame", {
Size = UDim2.new(1, 0, 0, 128), BackgroundColor3 = C.status, BorderSizePixel = 0, LayoutOrder = U.nextOrder(page),
}, page)
U.round(f, 14)
U.stroke(f, C.statusLine, 1, 0.1)
U.pad(f, 12, 14, 12, 14)
local dot = new("Frame", { Position = UDim2.new(0, 0, 0, 7), Size = UDim2.new(0, 10, 0, 10), BackgroundColor3 = C.faint, BorderSizePixel = 0 }, f)
U.round(dot, 5)
local _, dotGlow = U.glow(dot, 5, 4, 1)
local head = U.lbl(f, { Position = UDim2.new(0, 20, 0, 0), Size = UDim2.new(1, -100, 0, 24), Text = "Stopped", Font = Enum.Font.GothamBold, TextSize = 17 })
local tag = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 1), Size = UDim2.new(0, 56, 0, 22), BackgroundColor3 = C.pill, BorderSizePixel = 0 }, f)
U.round(tag, 11)
U.stroke(tag, C.line, 1, 0.3)
U.lbl(tag, { Size = UDim2.new(1, 0, 1, 0), Text = "HOP", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.pillText, TextXAlignment = Enum.TextXAlignment.Center })
local sub = U.lbl(f, { Position = UDim2.new(0, 0, 0, 30), Size = UDim2.new(1, 0, 0, 20), Text = statusText, TextSize = 13, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd })
FHK.statusLabels[#FHK.statusLabels + 1] = sub
local startBtn = new("TextButton", {
Position = UDim2.new(0, 0, 1, -38), Size = UDim2.new(0.58, -4, 0, 38), BackgroundColor3 = C.acc, BorderSizePixel = 0,
Text = "Start", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = C.bg, AutoButtonColor = false,
}, f)
U.round(startBtn, 12)
local startStroke = U.stroke(startBtn, C.acc, 1, 1)
U.glow(startBtn, 12, 4, 0.88)
U.hoverFx(startBtn, function() return cfg.enabled and C.sel or C.acc end)
U.pressFx(startBtn)
local hopBtn = new("TextButton", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 1, -38), Size = UDim2.new(0.42, -4, 0, 38),
BackgroundColor3 = C.card, BorderSizePixel = 0, Text = "Hop server", Font = Enum.Font.GothamMedium, TextSize = 14,
TextColor3 = C.faint, AutoButtonColor = false,
}, f)
U.round(hopBtn, 12)
U.stroke(hopBtn, C.line, 1, 0.2)
U.hoverFx(hopBtn, function() return cfg.enabled and C.btn or C.card end)
U.pressFx(hopBtn)
startBtn.MouseButton1Click:Connect(function() setEnabled(not cfg.enabled) end)
hopBtn.MouseButton1Click:Connect(function()
if cfg.enabled then
setStatus("Manual hop")
hop()
end
end)
controls[#controls + 1] = { dot = dot, dotGlow = dotGlow, head = head, start = startBtn, startStroke = startStroke, hop = hopBtn }
end
refreshControls = function()
for _, c in ipairs(controls) do
c.head.Text = cfg.enabled and "Running" or "Stopped"
U.tween(c.dot, { BackgroundColor3 = cfg.enabled and C.acc or C.faint })
U.tween(c.dotGlow, { Transparency = cfg.enabled and 0.7 or 1 })
c.start.Text = cfg.enabled and "Stop" or "Start"
U.tween(c.start, { BackgroundColor3 = cfg.enabled and C.sel or C.acc, TextColor3 = cfg.enabled and C.acc or C.bg })
U.tween(c.startStroke, { Transparency = cfg.enabled and 0.2 or 1 })
U.tween(c.hop, { TextColor3 = cfg.enabled and C.text or C.faint, BackgroundColor3 = cfg.enabled and C.btn or C.card })
end
end
local function addTiles(page, defs)
local f = new("Frame", { Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, LayoutOrder = U.nextOrder(page) }, page)
new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, f)
for i, d in ipairs(defs) do
local t = new("Frame", { Size = UDim2.new(0.25, -4.5, 1, 0), BackgroundColor3 = C.card, BorderSizePixel = 0, LayoutOrder = i }, f)
U.round(t, 14)
U.stroke(t, C.line, 1, 0.35)
local v = U.lbl(t, { Position = UDim2.new(0, 10, 0, 8), Size = UDim2.new(1, -12, 0, 26), Text = "0", Font = Enum.Font.GothamBold, TextSize = 19, TextTruncate = Enum.TextTruncate.AtEnd })
U.lbl(t, { Position = UDim2.new(0, 10, 0, 36), Size = UDim2.new(1, -12, 0, 16), Text = d[1], TextSize = 11, TextColor3 = C.dim, TextTruncate = Enum.TextTruncate.AtEnd })
live[#live + 1] = function() local s = d[2]() if v.Text ~= s then v.Text = s end end
end
end
local function stingersEarned() return earnedFor(11) end
section("OVERVIEW")
local pMain = addTab("Main", "Main", "Overview, session stats and rewards")
section("FARMING")
local pVic = addTab("Vichop", "Vichop", "Hops servers and stays while a Vicious Bee is alive")
local pSpr = addTab("Sprouts", "Sprouts", "Hops servers and stays while a sprout is alive")
local pWin = addTab("Windy", "Windy", "Hops servers and stays while Windy Bee is alive")
local pBoss, pPlant
if not LEAN then
pBoss = addTab("Bosses", "Bosses", "Mondo Chick hopping")
pPlant = addTab("Planters", "Planters", "Harvests and replants your planters before each hop")
end
do
addStatusCard(pMain)
addTiles(pMain, {
{ "vics (session)", function() return fmt(cfg.session.vics) end },
{ "sprouts (session)", function() return fmt(cfg.session.sprouts) end },
{ "stingers", function() return fmt(stingersEarned()) end },
{ "session time", function() return U.fmtTime(cfg.session.secs) end },
})
local cRew = card(pMain, "Rewards earned (session)")
local rewardVals = {}
for i, r in ipairs(FHK.REWARD_ROWS) do
local rw = row(cRew, 30)
rw.LayoutOrder = i + 1
rowLabel(rw, r[1])
rewardVals[i] = U.lbl(rw, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 140, 1, 0),
Text = "0", Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Right,
})
end
local dyn = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 50 }, cRew)
U.listLayout(dyn, 0)
local dynRows = {}
local dynCount = 0
local resetBtn = addButton(cRew, "Reset session", function() resetSession() end)
resetBtn.LayoutOrder = 100
resetBtn.Size = UDim2.new(1, 0, 0, 32)
live[#live + 1] = function()
for i = 1, #FHK.REWARD_ROWS do rewardVals[i].Text = fmt(earnedFor(i)) end
for k, v in pairs(rewards.earned) do
local n = norm(k)
if v > 0 and not fixedAll[n] and n ~= "honey" then
local d = dynRows[k]
if not d then
dynCount = dynCount + 1
local rw = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = dynCount }, dyn)
local pretty = (string.gsub(k, "(%l)(%u)", "%1 %2"))
rowLabel(rw, pretty)
local val = U.lbl(rw, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 140, 1, 0),
Text = "0", Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Right,
})
d = { row = rw, val = val }
dynRows[k] = d
end
d.row.Visible = true
d.val.Text = fmt(v)
end
end
for k, d in pairs(dynRows) do
if (rewards.earned[k] or 0) <= 0 then d.row.Visible = false end
end
end
local cMain = card(pMain)
addToggle(cMain, "Don't hop", "dontHop")
addSlider(cMain, "Alt follow check time", "checkTime", 1, 60, nil, nil, "s")
addStepper(cMain, "Don't rejoin for (min)", "seenMins", 0, 120, 1)
local cFarm = card(pMain, "Farming")
addToggle(cFarm, "Auto farm (walk / tween)", "farmOn")
addToggle(cFarm, "Collect my tokens", "farmTokens")
addToggle(cFarm, "Auto claim hive", "autoClaimHive")
addStat(cFarm, "Hive", function() local F = RLY.F return (F and F.hiveNote) or "-" end)
addStat(cFarm, "Activity", function()
local F = RLY.F
if not F then return "-" end
return F.act .. ((F.detail ~= "" and F.detail) and (": " .. F.detail) or "")
end)
addStat(cFarm, "Tokens (session)", function() return fmt(cfg.session.tokens or 0) end)
addStat(cFarm, "Kills (session)", function() return fmt(cfg.session.kills or 0) end)
do
local cAcc = card(pMain, "Accounts")
local accRows = {}
for i = 1, 8 do
local r = row(cAcc, 46)
r.Visible = false
local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 0, 0, 9), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = C.faint, BorderSizePixel = 0 }, r)
U.round(dot, 4)
local nm = U.lbl(r, { Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(0.5, -16, 0, 22), Text = "", Font = Enum.Font.GothamMedium, TextTruncate = Enum.TextTruncate.AtEnd })
local st = U.lbl(r, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 2), Size = UDim2.new(0.5, 0, 0, 22), Text = "", TextSize = 13, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
local act = U.lbl(r, { Position = UDim2.new(0, 16, 0, 24), Size = UDim2.new(1, -16, 0, 18), Text = "", TextSize = 11, TextColor3 = C.faint, TextTruncate = Enum.TextTruncate.AtEnd })
accRows[i] = { row = r, dot = dot, nm = nm, st = st, act = act }
end
addStat(cAcc, "Relay", function() return RLY.netText() end)
addStat(cAcc, "Room", function() return tostring(RLY.room() or "-") end)
addStat(cAcc, "Main-alt joins", function() return tostring(tonumber(cfg.stats.altJoins) or 0) end)
local function ago(sec)
if not sec then return "never" end
if sec < 90 then return math.floor(sec) .. "s ago" end
return math.floor(sec / 60) .. "m ago"
end
live[#live + 1] = function()
local sn = RLY.srvNow and RLY.srvNow()
local list = {}
list[#list + 1] = { name = lp.Name .. " (this account)", st = cfg.enabled and "Running" or "Stopped", act = statusText, on = cfg.enabled }
local names = {}
if cfg.roleMain or cfg.roleAlt then
for low in pairs(RLY.members) do names[#names + 1] = low end
table.sort(names)
end
for _, low in ipairs(names) do
local m = RLY.members[low]
local fresh = sn and (sn - m.t) <= RLY.onlineFor()
local row_ = { name = m.name .. (m.role == "main" and " (main)" or " (alt)"), on = fresh and true or false }
if fresh then
local extra = RLY.states and RLY.states[low]
row_.st = (extra and extra.text) or (m.state ~= "" and m.state or "Online")
row_.act = (m.act ~= "" and m.act or "") .. "  (seen " .. ago(sn - m.t) .. ")"
else
row_.st = "Offline"
row_.act = sn and ("last seen " .. ago(sn - m.t)) or "never seen"
end
list[#list + 1] = row_
end
if (cfg.roleMain or cfg.roleAlt) and #names == 0 then
list[#list + 1] = { name = "Waiting for other accounts in this room", st = RLY.ready() and "Searching" or "Relay not set up", act = RLY.netText(), on = false }
end
for i, r in ipairs(accRows) do
local e = list[i]
r.row.Visible = e ~= nil
if e then
r.nm.Text = e.name
r.st.Text = e.st
r.act.Text = e.act or ""
r.dot.BackgroundColor3 = e.on and C.acc or C.faint
end
end
end
end
local function buildAltCard(page)
local cAlt = card(page, "Main + alts")
addStat(cAlt, "Role", function() return cfg.roleMain and "Main" or (cfg.roleAlt and "Alt" or "Solo") end)
addStat(cAlt, "Linked accounts", function()
if cfg.roleMain then return RLY.onlineCount() .. " / " .. #RLY.alts() .. " alts online" end
if cfg.roleAlt then return RLY.mainSeen() and "main online" or "main offline" end
return "-"
end)
addStat(cAlt, "Relay", function() return RLY.netText() end)
addStat(cAlt, "Relay detail", function() return tostring(RLY.net.text or "-") end)
addStat(cAlt, "Lean alt mode", function()
if LEAN then return "On (no farm / boss / planter code)" end
return cfg.roleAlt and "Starts after the next server" or "Off"
end)
addStat(cAlt, "Room", function() return tostring(RLY.room() or "-") end)
addStat(cAlt, "Main-alt joins", function() return tostring(tonumber(cfg.stats.altJoins) or 0) end)
local keyNote
local keyBox
local lastGood = cfg.roomKey
local genRow = row(cAlt, 36)
local function keyBtn(text, pos, size)
local b = new("TextButton", {
Position = pos, Size = size, BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = text,
Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = C.text, AutoButtonColor = false,
}, genRow)
U.round(b, 10)
local st = U.stroke(b, C.line, 1, 0.2)
U.hoverFx(b, C.btn, st)
U.pressFx(b)
return b
end
local autoBtn = keyBtn("Use auto", UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 1, 0))
autoBtn.MouseButton1Click:Connect(function()
cfg.roomKey = ""
lastGood = ""
keyBox.Text = ""
saveCfg()
keyNote.Text = "Automatic pairing on (room " .. tostring(RLY.room()) .. "). Do the same on every account."
end)
keyBox = addTextBox(cAlt, "Paste key", "roomKey", "room key", function(text)
local k = RLY.cleanKey(text)
if string.gsub(text, "%s", "") == "" then
cfg.roomKey = ""
lastGood = ""
keyNote.Text = "No key needed: accounts on the same PC pair automatically."
elseif RLY.keyOk(k) then
cfg.roomKey = k
lastGood = k
keyBox.Text = k
keyNote.Text = "Linked with key " .. k .. "."
else
cfg.roomKey = lastGood
keyBox.Text = lastGood
keyNote.Text = "A key is 6-32 letters or numbers."
end
saveCfg()
end)
keyNote = addNote(cAlt, "Accounts on the same PC pair automatically. If your accounts run on different PCs or networks, copy the main's key from Settings (Room key) and paste it into the Paste key box on each alt.", 64)
local applyRole
local refMain, refAlt
refMain = addToggle(cAlt, "Main account", "roleMain", function(v)
if v and cfg.roleAlt then cfg.roleAlt = false saveCfg() refAlt(true) end
if keyNote and v and LEAN then keyNote.Text = "Full mode loads after the next server hop." end
if applyRole then applyRole() end
end)
refAlt = addToggle(cAlt, "Alt account (search only)", "roleAlt", function(v)
if v and cfg.roleMain then cfg.roleMain = false saveCfg() refMain(true) end
if keyNote and v ~= LEAN then keyNote.Text = v and "Lean alt mode (no farming / boss / planter code) loads after the next server hop." or "Full mode loads after the next server hop." end
if applyRole then applyRole() end
end)
addToggle(cAlt, "Save finds and keep hopping", "altKeepHopping")
local keepRow = cAlt:GetChildren()[#cAlt:GetChildren()]
local mainGroup = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = U.nextOrder(cAlt) }, cAlt)
U.listLayout(mainGroup, 4)
local mainFlash
local mainStatus
do
local mr = row(mainGroup, 36)
U.lbl(mr, { Size = UDim2.new(0, 96, 1, 0), Text = "Main username", TextColor3 = C.dim })
local mbox = new("TextBox", {
AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 100, 0.5, 0), Size = UDim2.new(1, -198, 0, 30),
BackgroundColor3 = C.deep, BorderSizePixel = 0, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = C.text,
PlaceholderText = "Main username", PlaceholderColor3 = C.faint, Text = cfg.mainName, ClearTextOnFocus = false,
TextXAlignment = Enum.TextXAlignment.Left,
}, mr)
U.round(mbox, 10)
U.pad(mbox, 0, 8, 0, 8)
local mst = U.stroke(mbox, C.line, 1, 0.1)
mbox.Focused:Connect(function() U.tween(mst, { Color = C.acc }) end)
mbox.FocusLost:Connect(function()
U.tween(mst, { Color = C.line })
local t = RLY.trim(mbox.Text)
local res = RLY.checkOne(t, {})
if res == "ok" or res == "empty" then
cfg.mainName = t
mbox.Text = t
else
mbox.Text = cfg.mainName
mainFlash = { text = res == "self" and "This account" or "Invalid name", untilT = os.clock() + 3 }
end
saveCfg()
end)
mainStatus = U.lbl(mr, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 92, 0, 30),
Text = "", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
})
end
local altGroup = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = U.nextOrder(cAlt) }, cAlt)
U.listLayout(altGroup, 4)
applyRole = function()
mainGroup.Visible = false 
altGroup.Visible = false
keepRow.Visible = cfg.roleAlt
genRow.Visible = cfg.roleMain
end
applyRole()
do
local WARN = Color3.fromRGB(255, 150, 120)
local head = row(altGroup, 34)
local headLbl = U.lbl(head, { Size = UDim2.new(1, -44, 1, 0), Text = "Alt usernames", TextColor3 = C.dim })
local plus = new("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 36, 0, 30),
BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = "+", Font = Enum.Font.GothamBold, TextSize = 20,
TextColor3 = C.acc, AutoButtonColor = false,
}, head)
U.round(plus, 10)
local plusStroke = U.stroke(plus, C.line, 1, 0.2)
U.hoverFx(plus, C.btn, plusStroke)
U.pressFx(plus)
local listF = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = U.nextOrder(altGroup) }, altGroup)
U.listLayout(listF, 4)
local rowsT = {}
local function syncCfg()
local list = {}
for i, r in ipairs(rowsT) do list[i] = r.committed end
cfg.altNames = list
end
local function relayout()
for i, r in ipairs(rowsT) do
r.frame.LayoutOrder = i
r.minus.Visible = #rowsT > 1
end
plus.Visible = #rowsT < RLY.ALT_MAX
headLbl.Text = "Alt usernames (" .. #rowsT .. "/" .. RLY.ALT_MAX .. ")"
end
local function commit(r)
local t = RLY.trim(r.box.Text)
local others = {}
for _, o in ipairs(rowsT) do
if o ~= r then others[#others + 1] = o.committed end
end
local res = RLY.checkOne(t, others)
if res == "ok" or res == "empty" then
r.committed = t
r.box.Text = t
else
r.box.Text = r.committed
r.flash = { text = (res == "dup" and "Duplicate") or (res == "self" and "This account") or "Invalid name", untilT = os.clock() + 3 }
end
syncCfg()
saveCfg()
end
local function addAltRow(text)
local r = { committed = text or "" }
r.frame = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, listF)
r.box = new("TextBox", {
AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, -146, 0, 30),
BackgroundColor3 = C.deep, BorderSizePixel = 0, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = C.text,
PlaceholderText = "Alt username", PlaceholderColor3 = C.faint, Text = text or "", ClearTextOnFocus = false,
TextXAlignment = Enum.TextXAlignment.Left,
}, r.frame)
U.round(r.box, 10)
U.pad(r.box, 0, 8, 0, 8)
local st = U.stroke(r.box, C.line, 1, 0.1)
r.box.Focused:Connect(function() U.tween(st, { Color = C.acc }) end)
r.box.FocusLost:Connect(function()
U.tween(st, { Color = C.line })
commit(r)
end)
r.status = U.lbl(r.frame, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -38, 0.5, 0), Size = UDim2.new(0, 104, 0, 30),
Text = "", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
})
r.minus = new("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 32, 0, 30),
BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = "-", Font = Enum.Font.GothamBold, TextSize = 18,
TextColor3 = C.text, AutoButtonColor = false,
}, r.frame)
U.round(r.minus, 10)
local mst = U.stroke(r.minus, C.line, 1, 0.2)
U.hoverFx(r.minus, C.btn, mst)
U.pressFx(r.minus)
r.minus.MouseButton1Click:Connect(function()
if #rowsT <= 1 then return end
for i, o in ipairs(rowsT) do
if o == r then table.remove(rowsT, i) break end
end
r.frame:Destroy()
syncCfg()
relayout()
saveCfg()
end)
rowsT[#rowsT + 1] = r
return r
end
plus.MouseButton1Click:Connect(function()
if #rowsT >= RLY.ALT_MAX then return end
addAltRow("")
syncCfg()
relayout()
saveCfg()
end)
for _, n in ipairs(cfg.altNames) do addAltRow(n) end
if #rowsT == 0 then addAltRow("") end
syncCfg()
relayout()
live[#live + 1] = function()
do
local t = RLY.trim(cfg.mainName)
local v = RLY.checkOne(t, {})
local text, color = "", C.dim
if mainFlash and os.clock() < mainFlash.untilT then text, color = mainFlash.text, WARN
elseif v == "empty" then text = "Not set"
elseif v ~= "ok" then text, color = (v == "self" and "This account" or "Invalid name"), WARN
elseif not cfg.roleAlt then text = "Alt is off"
elseif not RLY.room() then text = "No room key"
elseif not RLY.base() then text = "No relay URL"
elseif RLY.mainSeen() then text, color = "Main online", C.acc
else text = "Main offline" end
mainStatus.Text = text
mainStatus.TextColor3 = color
end
local names = {}
for i, r in ipairs(rowsT) do names[i] = r.committed end
local val = RLY.validate(names)
for i, r in ipairs(rowsT) do
local text, color = "", C.dim
local v = val[i]
if r.flash and os.clock() < r.flash.untilT then
text, color = r.flash.text, WARN
elseif v == "empty" then text = "Not set"
elseif v == "invalid" then text, color = "Invalid name", WARN
elseif v == "self" then text, color = "This account", WARN
elseif v == "dup" then text, color = "Duplicate", WARN
elseif not cfg.roleMain then text = "Main is off"
elseif not RLY.room() then text = "No room key"
elseif not RLY.base() then text = "No relay URL"
elseif not RLY.ready() then text = "Not ready"
else
local st = RLY.states[string.lower(RLY.trim(r.committed))]
text = st and st.text or "Offline"
color = (st and st.online) and C.acc or C.dim
if st and string.sub(st.text or "", 1, 6) == "Found " then color = C.text end
end
r.status.Text = text
r.status.TextColor3 = color
end
end
end
end
buildAltCard(pMain)
footer(pMain)
end
do
addStatusCard(pVic)
local cVicStats = card(pVic)
addStat(cVicStats, "Session vics seen", function() return fmt(cfg.session.vics) end)
addStat(cVicStats, "Session kills (all targets)", function() return fmt(cfg.session.kills or 0) end)
addStat(cVicStats, "Gifted vics (session)", function() return fmt(cfg.session.gifted) end)
addStat(cVicStats, "All time vics", function() return fmt(cfg.stats.vics) end)
addStat(cVicStats, "All time Vicious kills", function() return fmt(cfg.stats.vicKills or 0) end)
addStat(cVicStats, "Session time", function() return U.fmtTime(cfg.session.secs) end)
local rb = addButton(cVicStats, "Reset session", function() resetSession() end)
rb.Size = UDim2.new(1, 0, 0, 32)
local cVicSet = card(pVic)
addToggle(cVicSet, "Hop for Vicious Bee", "hopVic")
addToggle(cVicSet, "Only gifted", "onlyGifted")
addSlider(cVicSet, "Min level", "minLvl", 1, 12, "maxLvl", true)
addSlider(cVicSet, "Max level", "maxLvl", 1, 12, "minLvl", false)
addToggle(cVicSet, "Skip vic about to despawn", "skipOldVic")
local vicResult = addNote(cVicSet, "Press the button while a vic is alive to see if it is detected.", 110)
local vtb = addButton(cVicSet, "Test vic detection", function()
vicResult.Text = "checking..."
task.spawn(function()
local n, text = FHK.monsterReport("vicious", FHK.vicCheck)
vicResult.Text = n .. " would count\n" .. text
end)
end)
vtb.Size = UDim2.new(1, 0, 0, 32)
footer(pVic)
end
do
addStatusCard(pSpr)
local cSprStats = card(pSpr)
addStat(cSprStats, "Session sprouts", function() return fmt(cfg.session.sprouts) end)
addStat(cSprStats, "All time sprouts", function() return fmt(cfg.stats.sprouts) end)
addStat(cSprStats, "All time sprout kills", function() return fmt(cfg.stats.sproutKills or 0) end)
local cSprSet = card(pSpr)
addToggle(cSprSet, "Hop for sprouts", "hopSprouts")
addToggle(cSprSet, "Auto place sprinklers", "sproutSprinklers")
addStepper(cSprSet, "Sprinkler tier (0 = auto)", "sprinklerTier", 0, 5, 1)
addNote(cSprSet, "1 Basic = 1 sprinkler, 2 Silver Soakers = 2, 3 Golden Gushers = 3, 4 Diamond Drenchers = 4, 5 Supreme Saturator = 1. It always places the max for the tier. 0 tries to detect yours.", 56)
addTextBox(cSprSet, "Sprinkler active name", "sprinklerName", "Sprinkler Builder")
addToggle(cSprSet, "Auto swing tool", "sproutSwing")
addToggle(cSprSet, "Skip Sticker sprouts", "skipSticker")
addToggle(cSprSet, "Basic sprouts", "spBasic")
addToggle(cSprSet, "Rare sprouts", "spRare")
addToggle(cSprSet, "Epic sprouts", "spEpic")
addToggle(cSprSet, "Legendary sprouts", "spLegendary")
addToggle(cSprSet, "Gummy sprouts", "spGummy")
addToggle(cSprSet, "Moon sprouts", "spMoon")
addToggle(cSprSet, "Supreme sprouts", "spSupreme")
addTextBox(cSprSet, "Name match", "sproutPattern", "sprout", function() task.spawn(rescanSprouts) end)
local sprResult = addNote(cSprSet, "Press the button to see what counts as a sprout in this server.", 36)
local tb = addButton(cSprSet, "Test sprout detection", function()
rescanSprouts()
local counted, ignored = sproutReport()
local msg = #counted .. " counted"
if #counted > 0 then
local shown = {}
for i = 1, math.min(#counted, 2) do shown[#shown + 1] = counted[i] end
msg = msg .. ": " .. table.concat(shown, ", ")
end
if #ignored > 0 then msg = msg .. "  |  " .. #ignored .. " ignored" end
sprResult.Text = msg
end)
tb.Size = UDim2.new(1, 0, 0, 32)
footer(pSpr)
end
do
addStatusCard(pWin)
local cWinStats = card(pWin)
addStat(cWinStats, "Session Windy seen", function() return fmt(cfg.session.windy) end)
addStat(cWinStats, "All time Windy seen", function() return fmt(cfg.stats.windy) end)
addStat(cWinStats, "Session Windy kills", function() return fmt(cfg.session.windyKills or 0) end)
addStat(cWinStats, "Session tokens", function() return fmt(cfg.session.tokens or 0) end)
addStat(cWinStats, "All time Windy kills", function() return fmt(cfg.stats.windyKills or 0) end)
local cWinSet = card(pWin)
addToggle(cWinSet, "Hop for Windy Bee", "hopWindy")
addSlider(cWinSet, "Min level", "windyMin", 1, 25, "windyMax", true)
addSlider(cWinSet, "Max level", "windyMax", 1, 25, "windyMin", false)
addStepper(cWinSet, "Loot wait at max (s)", "windyWait", 0, 120, 1)
addStepper(cWinSet, "Wait for next level (s)", "windyRespawn", 0, 600, 5)
local winResult = addNote(cWinSet, "Press the button while Windy Bee is alive to see if it is detected.", 110)
local wtb = addButton(cWinSet, "Test Windy detection", function()
winResult.Text = "checking..."
task.spawn(function()
local n, text = FHK.monsterReport("windy", FHK.windyCheck)
winResult.Text = n .. " would count\n" .. text
end)
end)
wtb.Size = UDim2.new(1, 0, 0, 32)
footer(pWin)
end
if not LEAN then 
addStatusCard(pBoss)
local cBossStats = card(pBoss)
addStat(cBossStats, "Mondo Chick window", function()
if not cfg.hopMondo then return "Off" end
return BOSS.untilText()
end)
for _, b in ipairs(BOSS.LIST) do
addStat(cBossStats, b.label, function() return BOSS.statusText(b) end)
end
addStat(cBossStats, "Mondo seen (session)", function() return fmt(cfg.session.mondo) end)
addStat(cBossStats, "Mondo seen (all time)", function() return fmt(cfg.stats.mondo) end)
local cBossSet = card(pBoss)
addToggle(cBossSet, "Enable Mondo hop", "hopMondo")
addToggle(cBossSet, "Auto kill King Beetle", "killKing")
addToggle(cBossSet, "Auto kill Tunnel Bear", "killTunnel")
addStepper(cBossSet, "Bee gather wait (s)", "gatherWait", 0, 60, 1)
addToggle(cBossSet, "Baby Love token", "babyLove")
addTextBox(cBossSet, "Baby Love texture ID", "babyLoveId", "optional")
local bossResult = addNote(cBossSet, "Press the button while Mondo Chick is alive to see if it is detected.", 80)
local btb = addButton(cBossSet, "Test Mondo detection", function()
bossResult.Text = "checking..."
task.spawn(function()
local n, text = FHK.monsterReport("mondo", BOSS.check)
bossResult.Text = n .. " would count\n" .. text
end)
end)
btb.Size = UDim2.new(1, 0, 0, 32)
local cBoss2 = card(pBoss)
addToggle(cBoss2, "Hop for Tunnel / King", "hopBosses")
addToggle(cBoss2, "Tunnel Bear", "hopTunnel")
addToggle(cBoss2, "King Beetle", "hopKing")
local boss2Result = addNote(cBoss2, "Press the button to see what timer each boss shows.", 80)
local b2tb = addButton(cBoss2, "Test boss timers", function()
boss2Result.Text = BOSS.report()
end)
b2tb.Size = UDim2.new(1, 0, 0, 32)
footer(pBoss)
end
if not LEAN then 
addStatusCard(pPlant)

local function collapsible(page, title, startOpen)
local f = new("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.card,
BorderSizePixel = 0, LayoutOrder = U.nextOrder(page),
}, page)
U.round(f, 14)
U.stroke(f, C.line, 1, 0.35)
U.pad(f, 4, 14, 4, 14)
U.listLayout(f, 0)
local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = U.nextOrder(f) }, f)
U.lbl(head, { Size = UDim2.new(1, -30, 1, 0), Text = title, Font = Enum.Font.GothamBold, TextSize = 14 })
local arrow = U.lbl(head, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 24, 1, 0),
Text = startOpen and "▼" or "◀", TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = C.dim, Font = Enum.Font.GothamBold,
})
local body = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = U.nextOrder(f), Visible = startOpen }, f)
U.listLayout(body, 0)
head.MouseButton1Click:Connect(function()
body.Visible = not body.Visible
arrow.Text = body.Visible and "▼" or "◀"
end)
return body
end

local function dropdown(c, getLabel, options, onPick)
local box = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = U.nextOrder(c) }, c)
U.listLayout(box, 4)
local head = new("TextButton", {
Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = 1,
}, box)
U.round(head, 10)
local st = U.stroke(head, C.line, 1, 0.2)
U.hoverFx(head, C.btn, st)
U.pressFx(head)
local txt = U.lbl(head, { Position = UDim2.new(0, 12, 0, 0), Size = UDim2.new(1, -40, 1, 0), Text = getLabel(), Font = Enum.Font.GothamBold, TextSize = 14 })
local arrow = U.lbl(head, {
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0, 20, 1, 0),
Text = "▼", TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamBold,
})
local list = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.deep, BorderSizePixel = 0, Visible = false, LayoutOrder = 2 }, box)
U.round(list, 10)
U.pad(list, 4, 6, 4, 6)
U.listLayout(list, 2)
local function refresh() txt.Text = getLabel() end
for i, opt in ipairs(options) do
local b = new("TextButton", {
Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "  " .. opt, Font = Enum.Font.GothamBold, TextSize = 14,
TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, LayoutOrder = i,
}, list)
b.MouseButton1Click:Connect(function()
list.Visible = false
arrow.Text = "▼"
onPick(opt)
refresh()
end)
end
head.MouseButton1Click:Connect(function()
list.Visible = not list.Visible
arrow.Text = list.Visible and "▲" or "▼"
end)
return refresh, list
end


local cMain = collapsible(pPlant, "Planters", true)
addToggle(cMain, "Auto Planters", "autoPlanters")
dropdown(cMain, function() return "Method: " .. tostring(cfg.planterMethod) end, PLT.METHODS, function(m)
cfg.planterMethod = m
saveCfg()
end)


local cTim = collapsible(pPlant, "Planter Timers", true)
for i = 1, 3 do
local r = row(cTim, 26)
local l = U.lbl(r, { Size = UDim2.new(1, 0, 1, 0), Text = "", TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd })
live[#live + 1] = function()
local e = PLT.entries()[i]
if e then
local nm = e.name
if not string.find(string.lower(nm), "planter", 1, true) then nm = nm .. " Planter" end
l.Text = string.format("%s: %s%s", nm, e.unknownPct and "?%" or string.format("%.1f%%", e.pct), e.field and (" (" .. e.field .. ")") or "")
elseif i == 1 then
l.Text = (PLT.mode == "models" or PLT.table()) and "No planters placed" or "Planter data not found (see Planter debug)"
else
l.Text = ""
end
end
end


local cNec = collapsible(pPlant, "Nectar", false)
local allowRefresh = {}
local presetRefresh
local function customNow()
if cfg.planterPreset ~= "Custom" then
cfg.planterPreset = "Custom"
saveCfg()
if presetRefresh then presetRefresh() end
end
end
presetRefresh = dropdown(cNec, function() return "Preset: " .. tostring(cfg.planterPreset) end, PLT.PRESETS, function(name)
PLT.applyPreset(name)
for _, rf in ipairs(allowRefresh) do rf(true) end
end)
do
local _, list = dropdown(cNec, function() return "Allowed Planters" end, { }, function() end)
for _, P in ipairs(PLT.PLANTERS) do
allowRefresh[#allowRefresh + 1] = addToggle(list, P.name .. (P.once and " (one-time)" or ""), PLT.plKey(P.name), customNow)
end
local _, list2 = dropdown(cNec, function() return "Allowed Fields" end, { }, function() end)
for _, f in ipairs(PLT.FIELDS) do
allowRefresh[#allowRefresh + 1] = addToggle(list2, f.name, PLT.fldKey(f.name), customNow)
end
end
addToggle(cNec, "Harvest At Percentage", "harvestAtPct")
addSlider(cNec, "Harvest At", "harvestAt", 1, 100)
addToggle(cNec, "Harvest After Time", "harvestAfterTime")
addSlider(cNec, "Time To Harvest (hours)", "harvestHours", 1, 24)
for _, N in ipairs(PLT.NECTARS) do
addToggle(cNec, "Farm " .. N .. " Nectar", "nectar" .. N)
addSlider(cNec, "Priority", "nectar" .. N .. "Pri", 1, 5)
addSlider(cNec, "Minimum (hours)", "nectar" .. N .. "Min", 1, 24)
end
addNote(cNec, "Priority 1 is more important", 24)
addToggle(cNec, "Skip deteriorated fields", "skipDeterior")
addSlider(cNec, "Field recovers after (hours)", "deterRecoverH", 1, 72)
addNote(cNec, "A field gets worse after a planter was placed in it (less nectar, slower growth). Those fields are skipped until they recover.", 44)

local cSt = card(pPlant, "Status")
addStat(cSt, "Planters harvested", function() return fmt(cfg.session.planters or 0) end)
addStat(cSt, "Last action", function() local F = RLY.F return (F and F.planterNote ~= "") and F.planterNote or "-" end)
local dbgNote = addNote(cSt, "Press the button to see what the script reads from your planters.", 150)
dbgNote.TextXAlignment = Enum.TextXAlignment.Left
dbgNote.TextYAlignment = Enum.TextYAlignment.Top
local dbgBtn = addButton(cSt, "Planter debug", function() dbgNote.Text = PLT.debugReport() end)
dbgBtn.Size = UDim2.new(1, 0, 0, 32)
footer(pPlant)
end
;(function()
section("OPTIONS")
local pSet = addTab("Settings", "Settings", LEAN and "Server limits, panel and FPS booster" or "Movement, panel, server limits and FPS booster")

local cServer = card(pSet, "Server")
addStepper(cServer, "Max players", "maxPlayers", 1, 6, 1)
addSlider(cServer, "Max ping (0 = off)", "maxPing", 0, 150, nil, nil, "ms")
local cAuto = card(pSet, "Auto load")
addToggle(cAuto, "Auto load script after teleport", "autoLoad", function()
local on = cfg.autoLoad ~= false
FHK.setAutoLoadFlag(on)
FHK.cfgRef = cfg
if on then FHK.queueAuto() end
saveCfg()
end)
addNote(cAuto, "Off stops the script from loading itself again after a server hop.", 40)
local cKey = card(pSet, "Room key")
local keyShow = addNote(cKey, "Your key: " .. tostring(cfg.myKey), 24)
addNote(cKey, "Set once on first run and kept. Use New key to change it; the new key is copied to your clipboard. Paste it into the Paste key box on your alts.", 56)
addButton(cKey, "New key (copy to clipboard)", function()
local k = RLY.randomKey()
cfg.myKey = k
cfg.roomKey = k
saveCfg()
RLY.pending, RLY.myFind, RLY.sentFind, RLY.mainJob, RLY.mainTs = {}, nil, nil, nil, 0
local copied = setclipboard and pcall(setclipboard, k)
keyShow.Text = "Your key: " .. k .. (copied and " (copied)" or "")
end)
local Lighting = game:GetService("Lighting")
local alive = true
local claims = setmetatable({}, { __mode = "k" })
local forced = setmetatable({}, { __mode = "k" })

local function claim(obj, prop, value, key)
pcall(function()
local props = claims[obj]
if not props then props = {} claims[obj] = props end
local c = props[prop]
if not c then c = { old = obj[prop], keys = {} } props[prop] = c end
c.keys[key] = true
obj[prop] = value
if prop == "LocalTransparencyModifier" or prop == "Transparency" or prop == "Enabled" then forced[obj] = true end
end)
end

local function release(key)
for obj, props in pairs(claims) do
for prop, c in pairs(props) do
if c.keys[key] then
c.keys[key] = nil
if next(c.keys) == nil then
pcall(function() obj[prop] = c.old end)
props[prop] = nil
end
end
end
end
end

local function isEffect(d)
return d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles")
end

local function hide(d, key)
local me = lp.Character
if (me and (d == me or d:IsDescendantOf(me))) or d:FindFirstAncestor(lp.Name) then return end
if d:IsA("BasePart") then
claim(d, "LocalTransparencyModifier", 1, key)
elseif d:IsA("Decal") then
claim(d, "Transparency", 1, key)
elseif isEffect(d) or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("Highlight") then
claim(d, "Enabled", false, key)
elseif d:IsA("Humanoid") then
claim(d, "DisplayDistanceType", Enum.HumanoidDisplayDistanceType.None, key)
end
end

local function inFolder(d, parent, name)
local f = parent and parent:FindFirstChild(name)
return f ~= nil and (d == f or d:IsDescendantOf(f))
end

local function isToken(d)
return inFolder(d, workspace, "Collectibles") or inFolder(d, workspace.CurrentCamera, "DupedTokens")
end

local function isMark(d)
local root = workspace:FindFirstChild("Particles")
if not (root and d:IsDescendantOf(root)) then return false end
while d and d ~= root do
local n = string.lower(d.Name)
if string.find(n, "mark", 1, true) or string.find(n, "crosshair", 1, true) then return true end
d = d.Parent
end
return false
end

local function isOtherPlayer(d)
local me = lp.Character
if me and (d == me or d:IsDescendantOf(me)) then return false end
for _, p in ipairs(Players:GetPlayers()) do
local ch = p ~= lp and p.Character
if ch and (d == ch or d:IsDescendantOf(ch)) then return true end
end
return false
end

local F2_decor
local decorZoneList, decorZoneAt = nil, 0
local function decorZones()
local now = os.clock()
if not decorZoneList or now - decorZoneAt > 5 then
decorZoneAt = now
decorZoneList = {}
local fz = workspace:FindFirstChild("FlowerZones")
if fz then
for _, z in ipairs(fz:GetChildren()) do
if z:IsA("BasePart") then decorZoneList[#decorZoneList + 1] = z end
end
end
end
return decorZoneList
end
local STRONG_WALK = { "stump", "platform", "ground", "floor", "island", "ramp", "stair", "bridge", "step", "ledge" }
local WEAK_WALK = { "rock", "hill", "path" }
local KILL_WORDS = { "dandelion", "sunflower", "pepper", "pine", "tree", "flower", "petal", "stem", "leaf", "leaves", "bush",
"mushroom", "cactus", "pumpkin", "bamboo", "clover", "rose", "strawberry", "blueberry", "spider", "coconut", "palm", "vine",
"grass", "log", "branch", "root", "berry", "seed", "plant", "weed", "web", "sign", "lamp", "banner", "cloud" }
local function nameHas(x, words)
local p, n = x, 0
while p and p ~= workspace and n < 6 do
local nm = string.lower(p.Name)
for _, w in ipairs(words) do
if string.find(nm, w, 1, true) then return true end
end
p, n = p.Parent, n + 1
end
return false
end

local function keepDecor(x)
if not (x:IsA("BasePart") and x.CanCollide) then return false end
local pos, sz = x.Position, x.Size
local zone
for _, z in ipairs(decorZones()) do
local rel = z.CFrame:PointToObjectSpace(pos)
if math.abs(rel.X) <= z.Size.X / 2 + 8 and math.abs(rel.Z) <= z.Size.Z / 2 + 8 then zone = z break end
end
if not zone then return false end
if nameHas(x, STRONG_WALK) then return true end
if nameHas(x, KILL_WORDS) then return false end
if nameHas(x, WEAK_WALK) then return true end
return sz.X >= 3 and sz.Z >= 3 and pos.Y + sz.Y / 2 <= zone.Position.Y + zone.Size.Y / 2 + 4
end
F2_decor = function(d)
if d:IsA("BasePart") then
if not keepDecor(d) then d:Destroy() end
elseif d:IsA("Model") or d:IsA("Folder") or d:IsA("Attachment") then
return
elseif isEffect(d) or d:IsA("Light") or d:IsA("Decal") or d:IsA("Texture") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("SurfaceAppearance") then
local par = d.Parent
if par and par:IsA("BasePart") and keepDecor(par) then
if isEffect(d) or d:IsA("Light") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") then claim(d, "Enabled", false, "fpsDestroyDecor") end
else
d:Destroy()
end
end
end
local handlers = {
fpsHideBees = function(d)
if inFolder(d, workspace, "Bees") then hide(d, "fpsHideBees") end
end,
fpsHideTokens = function(d)
if isToken(d) then hide(d, "fpsHideTokens") end
end,
fpsHideMarks = function(d)
if isMark(d) then hide(d, "fpsHideMarks") end
end,
fpsHidePlayers = function(d)
if isOtherPlayer(d) then hide(d, "fpsHidePlayers") end
end,
fpsDestroyDecor = function(d) F2_decor(d) end,
fpsDestroyTextures = function(d)
if isToken(d) or (lp.Character and d:IsDescendantOf(lp.Character)) then return end
if d:IsA("Decal") or d:IsA("Texture") or d:IsA("SurfaceAppearance") then
d:Destroy()
elseif d:IsA("MeshPart") then
if d.TextureID ~= "" then d.TextureID = "" end
elseif d:IsA("SpecialMesh") then
if d.TextureId ~= "" then d.TextureId = "" end
elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
if inFolder(d, workspace, "Flowers") or inFolder(d, workspace, "FlowerZones") then d:Destroy() end
end
end,
fpsBoost = function(d)
if isEffect(d) or d:IsA("PostEffect") or d:IsA("Light") or d:IsA("Highlight") or d:IsA("Clouds") then
claim(d, "Enabled", false, "fpsBoost")
elseif d:IsA("Atmosphere") then
claim(d, "Density", 0, "fpsBoost")
claim(d, "Haze", 0, "fpsBoost")
elseif d:IsA("BasePart") and not d:IsA("Terrain") then
claim(d, "CastShadow", false, "fpsBoost")
claim(d, "Reflectance", 0, "fpsBoost")
claim(d, "Material", Enum.Material.SmoothPlastic, "fpsBoost")
if d:IsA("MeshPart") then claim(d, "RenderFidelity", Enum.RenderFidelity.Performance, "fpsBoost") end
end
end,
}

local function handle(d, key)
local me = lp.Character
if me and (d == me or d:IsDescendantOf(me)) then return end
if alive and cfg[key] and d.Parent then pcall(handlers[key], d) end
end

local function topOf(d)
local p, par = d, d.Parent
while par and par ~= workspace do p, par = par, par.Parent end
if par == workspace then return p end
return nil
end
local function want(k, only) return cfg[k] and (not only or only[k]) end
local function boostEffectOnly(d)
if isEffect(d) or d:IsA("Light") or d:IsA("Highlight") then claim(d, "Enabled", false, "fpsBoost") end
end
local fxSet = setmetatable({}, { __mode = "k" })
local function hideFx(d)
claim(d, "Enabled", false, "fpsHideEffects")
fxSet[d] = true
end
local function dispatch(d, only)
if not alive or not d.Parent then return end
local top = topOf(d)
if not top then
if want("fpsBoost", only) and d:IsDescendantOf(Lighting) then pcall(handlers.fpsBoost, d) end
return
end
local me = lp.Character
if me and top == me then return end
if want("fpsHideEffects", only) and isEffect(d) then pcall(hideFx, d) end
local tn = top.Name
if tn == "Decorations" then
if want("fpsDestroyDecor", only) then pcall(F2_decor, d) end
return
elseif tn == "Bees" then
if want("fpsHideBees", only) then pcall(hide, d, "fpsHideBees") end
if want("fpsBoost", only) then pcall(boostEffectOnly, d) end
return
elseif tn == "Collectibles" then
if want("fpsHideTokens", only) then pcall(hide, d, "fpsHideTokens") end
if want("fpsBoost", only) then pcall(boostEffectOnly, d) end
return
elseif tn == "Particles" then
if want("fpsHideMarks", only) and isMark(d) then pcall(hide, d, "fpsHideMarks") end
if want("fpsBoost", only) then pcall(boostEffectOnly, d) end
return
elseif tn == "Camera" then
if want("fpsHideTokens", only) and isToken(d) then pcall(hide, d, "fpsHideTokens") end
if want("fpsBoost", only) then pcall(boostEffectOnly, d) end
return
end
if top:IsA("Model") then
local pl = Players:GetPlayerFromCharacter(top)
if pl and pl ~= lp then
if want("fpsHidePlayers", only) then pcall(hide, d, "fpsHidePlayers") return end
end
end
if want("fpsDestroyTextures", only) then pcall(handlers.fpsDestroyTextures, d) end
if want("fpsBoost", only) then pcall(handlers.fpsBoost, d) end
end

local function boostWorld()
claim(Lighting, "GlobalShadows", false, "fpsBoost")
claim(Lighting, "FogEnd", 1000000, "fpsBoost")
claim(Lighting, "ShadowSoftness", 0, "fpsBoost")
claim(Lighting, "EnvironmentDiffuseScale", 0, "fpsBoost")
claim(Lighting, "EnvironmentSpecularScale", 0, "fpsBoost")
for _, d in ipairs(Lighting:GetDescendants()) do handle(d, "fpsBoost") end
local terrain = workspace:FindFirstChildOfClass("Terrain")
if terrain then
for _, prop in ipairs({ "WaterWaveSize", "WaterWaveSpeed", "WaterReflectance" }) do
claim(terrain, prop, 0, "fpsBoost")
end
end
-- same settings change as before, but applied once the character has stood still for about a second,
-- so the mesh/quality reload does not hitch movement. Still applied after 20 s at most.
task.spawn(function()
local stillFor, waited = 0, 0
while cfg.fpsBoost and not shuttingDown and waited < 20 do
local c = lp.Character
local hum = c and c:FindFirstChildOfClass("Humanoid")
if hum and hum.MoveDirection.Magnitude < 0.1 then stillFor = stillFor + 0.25 else stillFor = 0 end
if stillFor >= 1 then break end
waited = waited + 0.25
task.wait(0.25)
end
if not cfg.fpsBoost or shuttingDown then return end
pcall(function() claim(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01, "fpsBoost") end)
pcall(function() claim(settings().Rendering, "MeshPartDetailLevel", Enum.MeshPartDetailLevel.Level04, "fpsBoost") end)
pcall(function() claim(UserSettings():GetService("UserGameSettings"), "SavedQualityLevel", Enum.SavedQualitySetting.QualityLevel1, "fpsBoost") end)
end)
if terrain then
pcall(function() claim(terrain, "Decoration", false, "fpsBoost") end)
pcall(function() if sethiddenproperty then sethiddenproperty(terrain, "Decoration", false) end end)
end
end

local running = {}
local function applyKeys(keys)
local jobs, only = {}, {}
for k in pairs(keys) do
running[k] = (running[k] or 0) + 1
jobs[k], only[k] = running[k], true
end
task.spawn(function()
if only.fpsBoost then boostWorld() end
local t0 = os.clock()
local scoped = { fpsHideMarks = "Particles", fpsHideBees = "Bees", fpsHideTokens = "Collectibles" }
local roots, allScoped = {}, true
for k in pairs(only) do
if scoped[k] then
local f = workspace:FindFirstChild(scoped[k])
if f then roots[#roots + 1] = f end
else
allScoped = false
end
end
if allScoped and #roots > 0 then else roots = { workspace } end
local budget = 0.012
local list = {}
for _, root in ipairs(roots) do
for _, d in ipairs(root:GetDescendants()) do list[#list + 1] = d end
end
for _, d in ipairs(list) do
dispatch(d, only)
if os.clock() - t0 > budget then
task.wait()
t0 = os.clock()
if not alive then return end
for k, j in pairs(jobs) do
if not cfg[k] or running[k] ~= j then only[k], jobs[k] = nil, nil end
end
if next(only) == nil then return end
end
end
end)
end
local function apply(key) applyKeys({ [key] = true }) end

if not LEAN then
local cMove = card(pSet, "Movement")
addToggle(cMove, "Custom walk speed", "walkSpeedOn")
addSlider(cMove, "Walk speed", "walkSpeed", 16, 90, nil, nil, " st/s")
addToggle(cMove, "Dodge mobs (walk out + jump)", "mobDodge")
local tokNote = addNote(cMove, "Press the button to see which tokens are around you and how they are classified.", 44)
local ttb = addButton(cMove, "Test token detection", function()
tokNote.Text = RLY.F and RLY.F.tokenReport() or "farm module not ready"
end)
ttb.Size = UDim2.new(1, 0, 0, 32)
RLY.F.lmNote = addNote(cMove, "Press to look for the boss landmarks (lair entrance, Tunnel Bear entrance, Instant Converter, Spirit Bear, fields) in this server.", 44)
local markNote = addNote(cMove, "If a rare token is not picked up: stand next to it (turn farming off) and press Mark nearest as rare.", 44)
addButton(cMove, "Mark nearest token as rare", function() markNote.Text = RLY.F.markNearestRare() end).Size = UDim2.new(1, 0, 0, 32)
addButton(cMove, "Clear marked rares", function() markNote.Text = RLY.F.clearMarks() end).Size = UDim2.new(1, 0, 0, 32)
addButton(cMove, "Test boss landmarks", function()
RLY.F.lmNote.Text = "scanning..."
task.spawn(function() RLY.F.lmNote.Text = RLY.F.landmarkReport() end)
end).Size = UDim2.new(1, 0, 0, 32)
RLY.F.cRare = card(pSet, "Rare Drops")
addToggle(RLY.F.cRare, "Collect rare drops", "rareOn")
addToggle(RLY.F.cRare, "Collect attack tokens in fights", "damageTokens")
RLY.F.buildRare = function()
local head = new("TextButton", {
Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.btn, BorderSizePixel = 0, Text = "",
AutoButtonColor = false, LayoutOrder = U.nextOrder(RLY.F.cRare),
}, RLY.F.cRare)
U.round(head, 10)
local hst = U.stroke(head, C.line, 1, 0.2)
U.hoverFx(head, C.btn, hst)
U.pressFx(head)
local htxt = U.lbl(head, { Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 12, 0, 0), Text = "Rare drops to fast tween to", Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = C.text })
local arrow = U.lbl(head, { Size = UDim2.new(0, 24, 1, 0), Position = UDim2.new(1, -30, 0, 0), Text = "v", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Center })
local body = new("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
BorderSizePixel = 0, LayoutOrder = U.nextOrder(RLY.F.cRare), Visible = cfg.rareOpen == true,
}, RLY.F.cRare)
U.listLayout(body, 0)
local refreshers = {}
for _, it in ipairs(RLY.F.RARE_ITEMS) do refreshers[#refreshers + 1] = addToggle(body, it[1], it[2]) end
local function setAll(v)
for _, it in ipairs(RLY.F.RARE_ITEMS) do cfg[it[2]] = v end
for _, r in ipairs(refreshers) do r(true) end
saveCfg()
end
addButton(body, "Enable all rares", function() setAll(true) end)
addButton(body, "Disable all rares", function() setAll(false) end)
local function paintArrow() arrow.Text = body.Visible and "^" or "v" end
paintArrow()
head.MouseButton1Click:Connect(function()
body.Visible = not body.Visible
cfg.rareOpen = body.Visible
paintArrow()
saveCfg()
end)
end
RLY.F.buildRare()
addNote(RLY.F.cRare, "Tokens are matched by their name / string attributes. Use Test token detection to see what your tokens are called.", 44)
end
local cPanel = card(pSet, "Panel")
if not LEAN then addToggle(cPanel, "Pop-ups for kills", "popups") end
addTextBox(cPanel, "Hide key", "hideKey", "RightShift")
if not LEAN then
RLY.F.popup = function(text)
local f = new("TextLabel", {
AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -44), Size = UDim2.fromOffset(260, 34),
BackgroundColor3 = C.card, BorderSizePixel = 0, Text = text, Font = Enum.Font.GothamMedium, TextSize = 14,
TextColor3 = C.text, ZIndex = 60,
}, gui)
U.round(f, 12)
U.stroke(f, C.acc, 1, 0.2)
U.tween(f, { Position = UDim2.new(0.5, 0, 0, 14) }, U.TI_SLOW)
task.delay(3, function()
U.tween(f, { Position = UDim2.new(0.5, 0, 0, -44) }, U.TI_SLOW)
task.wait(0.5)
f:Destroy()
end)
end
end
saveCfg()
local cFps = card(pSet, "FPS booster")
local list = {
{ "Hide bees", "fpsHideBees" },
{ "Destroy textures", "fpsDestroyTextures" },
{ "Destroy decorations", "fpsDestroyDecor" },
{ "Boost FPS", "fpsBoost" },
{ "Hide players", "fpsHidePlayers" },
{ "Hide tokens", "fpsHideTokens" },
{ "Hide marks", "fpsHideMarks" },
{ "Anti lag (hides in-game particles)", "fpsHideEffects" },
}
for _, item in ipairs(list) do
local key = item[2]
addToggle(cFps, item[1], key, function(on)
if on then
apply(key)
else
running[key] = (running[key] or 0) + 1
release(key)
end
end)
end
footer(pSet)

local queue, queued = {}, false
local function drain()
local batch = queue
queue, queued = {}, false
local t0 = os.clock()
for _, d in ipairs(batch) do
dispatch(d)
if os.clock() - t0 > 0.002 then
task.wait()
t0 = os.clock()
end
end
end
local function onAdded(d)
queue[#queue + 1] = d
if not queued then
queued = true
task.defer(drain)
end
end
conns[#conns + 1] = workspace.DescendantAdded:Connect(onAdded)
conns[#conns + 1] = Lighting.DescendantAdded:Connect(function(d) handle(d, "fpsBoost") end)
task.spawn(function()
while alive and not shuttingDown do
task.wait(0.5)
if cfg.fpsHideEffects then
for fx in pairs(fxSet) do
if fx.Parent == nil then
fxSet[fx] = nil
elseif fx.Enabled then
pcall(function() fx.Enabled = false end)
end
end
end
end
end)
conns[#conns + 1] = { Disconnect = function()
alive = false
for key in pairs(handlers) do release(key) end
end }

do
local startKeys, anyKey = {}, false
for _, item in ipairs(list) do
if cfg[item[2]] then startKeys[item[2]], anyKey = true, true end
end
if anyKey then applyKeys(startKeys) end
end

task.spawn(function()
local function isGone(o) return o.Parent == nil end
local function force(o, prop, val) if o[prop] ~= val then o[prop] = val end end
local lastPlayerSweep, lastMeSweep, lastFlowerSweep = 0, 0, 0
while alive and not shuttingDown do
task.wait(2)
local nowH = os.clock()
if cfg.fpsHidePlayers and nowH - lastPlayerSweep > 6 then
lastPlayerSweep = nowH
for _, p in ipairs(Players:GetPlayers()) do
if p ~= lp and p.Character then
for _, d in ipairs(p.Character:GetDescendants()) do
if not claims[d] then pcall(hide, d, "fpsHidePlayers") end
end
end
end
end
for obj in pairs(forced) do
local props = claims[obj]
local ok, gone = pcall(isGone, obj)
if not props then
forced[obj] = nil
elseif ok and gone then
for prop, c in pairs(props) do pcall(function() obj[prop] = c.old end) end
claims[obj] = nil
forced[obj] = nil
else
for prop in pairs(props) do
if prop == "LocalTransparencyModifier" or prop == "Transparency" then
pcall(force, obj, prop, 1)
elseif prop == "Enabled" then
pcall(force, obj, prop, false)
end
end
end
end

local me = lp.Character
if me and nowH - lastMeSweep > 10 then
lastMeSweep = nowH
for _, d in ipairs(me:GetDescendants()) do
local props = claims[d]
if props then
for prop, c in pairs(props) do
local other = false
for k in pairs(c.keys) do if k ~= "fpsBoost" then other = true end end
if other then pcall(function() d[prop] = c.old end) props[prop] = nil end
end
if next(props) == nil then claims[d] = nil forced[d] = nil end
end
end
end

if cfg.fpsDestroyTextures and nowH - lastFlowerSweep > 20 then
lastFlowerSweep = nowH
local fl = workspace:FindFirstChild("Flowers")
if fl then
for i, d in ipairs(fl:GetDescendants()) do
if not (alive and cfg.fpsDestroyTextures) then break end
pcall(handlers.fpsDestroyTextures, d)
if i % 1500 == 0 then task.wait() end
end
end
end
end
end)
end)()
local function shutdown()
shuttingDown = true
pcall(function() if RLY.F then RLY.F.cleanup() end end)
recovering = false
stopRun()
for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
pcall(function() gui:Destroy() end)
pcall(saveCfg)
pcall(saveRewards)
if genv.__FROSTHOP and genv.__FROSTHOP.shutdown == shutdown then genv.__FROSTHOP = nil end
end
genv.__FROSTHOP = { shutdown = shutdown }

conns[#conns + 1] = UserInputService.InputBegan:Connect(function(i, processed)
if processed then return end
local ok, kc = pcall(function() return Enum.KeyCode[cfg.hideKey] end)
if ok and kc and i.KeyCode == kc then gui.Enabled = not gui.Enabled end
end)
task.spawn(function()
local tick = 0
local lastSave = os.clock()
while gui.Parent and not shuttingDown do
tick = tick + 1
if not LEAN and tick % 2 == 0 then pollRewards() end
for _, fn in ipairs(live) do pcall(fn) end
if os.clock() - lastSave > 20 then
lastSave = os.clock()
saveRewards()
end
task.wait(1)
end
end)
FHK.setAutoLoadFlag(cfg.autoLoad ~= false)
FHK.cfgRef = cfg
if cfg.autoLoad ~= false then FHK.queueAuto() end
if not pages[cfg.tab] then cfg.tab = "Main" end
selectTab(cfg.tab)
setCollapsed(cfg.collapsed, false)
refreshControls()
if cfg.enabled then
setStatus("Resuming...")
startRun()
else
setStatus("Stopped")
end
