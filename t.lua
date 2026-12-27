-- AC-Maps: teleport to the places of the track on our server. Comfy Map sends the name of the clicked place,
-- the position comes only from the track's own extension/comfy_points.ini.
local file = ac.getFolder(ac.FolderID.ContentTracks) .. '/' .. ac.getTrackFullID('/') .. '/extension/comfy_points.ini'
local points = {}

local ok, err = pcall(function ()
  local ini = ac.INIConfig.load(file, ac.INIFormat.Extended)
  for i = 0, 199 do
    local key = 'POINT_' .. i
    local name = ini:get('TELEPORT_DESTINATIONS', key, '')
    if name == '' then break end
    points[name] = { pos = ini:get('TELEPORT_DESTINATIONS', key .. '_POS', vec3()), heading = ini:get('TELEPORT_DESTINATIONS', key .. '_HEADING', 0) }
  end
end)
local count = table.nkeys(points)
ac.log('ACMAPS skript geladen, punkte=' .. count .. ' physik=' .. tostring(physics.allowed()) .. ' ' .. tostring(ok and '' or err))

local function ready() ac.broadcastSharedEvent('acmaps.ready', count) end
ac.onSharedEvent('acmaps.hello', ready, true)
ready()

ac.onSharedEvent('acmaps.go', function (name)
  local p = points[name]
  if not p then return end
  for i = 1, ac.getSim().carsCount - 1 do
    local c = ac.getCar(i)
    if c and c.isConnected and c.position:distance(p.pos) < 7 then
      ac.setSystemMessage('Teleport', name .. ' ist gerade besetzt')
      return
    end
  end
  local from = p.pos + vec3(0, 1.5, 0)
  local d = physics.raycastTrack(from, vec3(0, -1, 0), 6)
  local h = math.rad(p.heading + ac.getCompassAngle(vec3(0, 0, 1)))
  physics.setCarVelocity(0, vec3())
  physics.setCarPosition(0, vec3(from.x, d >= 0 and from.y - d or p.pos.y, from.z), vec3(-math.sin(h), 0, -math.cos(h)))
  ac.log('ACMAPS teleport ' .. name .. ' physik=' .. tostring(physics.allowed()))
end)

-- Own map for players without Comfy Map: small button at the left edge, click on a place = teleport ------------------
local dir = ac.getFolder(ac.FolderID.ContentTracks) .. '/' .. ac.getTrackFullID('/')
local image = dir .. '/map.png'
local P = ac.INIConfig.load(dir .. '/data/map.ini'):mapSection('PARAMETERS', { WIDTH = 1000, HEIGHT = 1000, X_OFFSET = 0, Z_OFFSET = 0, SCALE_FACTOR = 1 })
local open = false
local hint = 20

ui.registerOnlineExtra(ui.Icons.Map, 'Teleport', nil, nil, function () open = not open end)

local function onMap(pos, area)
  return vec2((pos.x + P.X_OFFSET) / P.SCALE_FACTOR / P.WIDTH * area.x, (pos.z + P.Z_OFFSET) / P.SCALE_FACTOR / P.HEIGHT * area.y)
end

-- name positions: right, left, below or above the point, whatever is still free
local labels, labelsFor
local function placeLabels(area)
  labels, labelsFor = {}, area.x
  local boxes, names = {}, {}
  for name, p in pairs(points) do
    names[#names + 1] = name
    local c = onMap(p.pos, area)
    boxes[#boxes + 1] = { c.x - 7, c.y - 7, c.x + 7, c.y + 7, name }
  end
  table.sort(names)
  for _, name in ipairs(names) do
    local c, w = onMap(points[name].pos, area), ui.measureDWriteText(name, 13).x
    local best, bestHits
    for _, o in ipairs({ vec2(11, -9), vec2(-12 - w, -9), vec2(-w / 2, 8), vec2(-w / 2, -26), vec2(9, 5), vec2(9, -23), vec2(-10 - w, 5), vec2(-10 - w, -23) }) do
      local a = c + o
      local hits = (a.x < 2 or a.y < 2 or a.x + w > area.x - 2 or a.y + 18 > area.y - 2) and 9 or 0
      for _, b in ipairs(boxes) do
        if b[5] ~= name and a.x < b[3] and a.x + w > b[1] and a.y < b[4] and a.y + 18 > b[2] then hits = hits + 1 end
      end
      if not best or hits < bestHits then best, bestHits = a, hits end
      if bestHits == 0 then break end
    end
    labels[name] = best
    boxes[#boxes + 1] = { best.x, best.y, best.x + w, best.y + 18, name }
  end
end

local function drawMap(area)
  if labelsFor ~= area.x then placeLabels(area) end
  ui.drawRectFilled(vec2(), area, rgbm(0, 0, 0, 0.55))
  ui.drawImage(image, vec2(), area, rgbm.colors.white)
  local hovered
  for name, p in pairs(points) do
    local c = onMap(p.pos, area)
    ui.setCursor(c - vec2(9, 9))
    ui.invisibleButton('##' .. name, vec2(18, 18))
    local over = ui.itemHovered()
    if over then hovered = name end
    if ui.itemClicked(ui.MouseButton.Left) then
      ac.broadcastSharedEvent('acmaps.go', name)
      open = false
    end
    ui.drawCircleFilled(c, 7, rgbm.colors.black, 16)
    ui.drawCircleFilled(c, 5.5, over and rgbm.colors.white or rgbm.colors.orange, 16)
    local t = labels[name]
    ui.dwriteDrawText(name, 13, t + vec2(1, 1), rgbm.colors.black)
    ui.dwriteDrawText(name, 13, t, over and rgbm.colors.orange or rgbm.colors.white)
  end
  local me = onMap(ac.getCar(0).position, area)
  ui.drawCircleFilled(me, 6, rgbm.colors.white, 16)
  ui.drawCircleFilled(me, 4, rgbm(0.1, 0.5, 1, 1), 16)
  if hovered then ui.setTooltip('Teleport: ' .. hovered) end
end

function script.drawUI()
  if count == 0 then return end
  local screen = ac.getUI().windowSize
  hint = hint - ac.getUI().dt
  ui.toolWindow('acmaps_button', vec2(8, screen.y * 0.42), vec2(hint > 0 and 210 or 92, 40), true, true, function ()
    ui.setCursor(vec2(4, 4))
    if ui.button(open and 'Karte zu' or 'Teleport', vec2(84, 32)) then open = not open end
    if hint > 0 then ui.dwriteDrawText('Orte auf der Karte', 12, vec2(96, 11), rgbm.colors.white) end
  end)
  if open then
    local k = math.min(screen.x * 0.7 / P.WIDTH, screen.y * 0.75 / P.HEIGHT)
    local area = vec2(P.WIDTH * k, P.HEIGHT * k)
    ui.toolWindow('acmaps_map', (screen - area) / 2, area, true, true, function () drawMap(area) end)
  end
end
