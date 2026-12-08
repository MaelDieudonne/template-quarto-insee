-- Retire League Gothic et Source Sans Pro du HTML après le rendu
local polices = { "league gothic", "source sans pro" }
local retirees = 0

local function nettoyer(css)
  local avant = retirees
  local resultat = css:gsub("@font%-face%s*%b{}", function(bloc)
    local famille = (bloc:match("font%-family%s*:%s*([^;}]+)") or ""):lower()
    for _, p in ipairs(polices) do
      if famille:find(p, 1, true) then
        retirees = retirees + 1
        return ""
      end
    end
    return bloc
  end)
  if retirees > avant then
    -- un @import sans point-virgule annulerait la règle qui le suit
    resultat = resultat:gsub('(@import%s*"[^"\n]*")(%s*[^;%s])', "%1;%2")
  end
  return resultat
end

local function decoder(s)
  return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

local function encoder(s)
  return (s:gsub("[^%w]", function(c) return string.format("%%%02X", c:byte()) end))
end

local function traiter(fichier)
  local f = assert(io.open(fichier, "rb"))
  local html = f:read("a")
  f:close()
  local avant = #html
  retirees = 0

  -- CSS intégré sous forme encodée (data:text/css,...)
  html = html:gsub('(data:text/css,)([^"]*)', function(prefixe, code)
    local css = decoder(code)
    local nouveau = nettoyer(css)
    if nouveau == css then return prefixe .. code end
    return prefixe .. encoder(nouveau)
  end)
  -- CSS intégré en clair (<style>...</style>)
  html = html:gsub("(<style[^>]*>)(.-)(</style>)", function(a, css, b)
    return a .. nettoyer(css) .. b
  end)

  if retirees > 0 then
    f = assert(io.open(fichier, "wb"))
    f:write(html)
    f:close()
  end
  print(string.format("%s : %d blocs retirés, %.2f -> %.2f Mo",
    fichier, retirees, avant / 1e6, #html / 1e6))
end

-- Fichiers : en argument, sinon ceux produits par le projet Quarto
local fichiers = {}
for _, a in ipairs(arg or {}) do fichiers[#fichiers + 1] = a end
if #fichiers == 0 then
  for l in (os.getenv("QUARTO_PROJECT_OUTPUT_FILES") or ""):gmatch("[^\r\n]+") do
    fichiers[#fichiers + 1] = l
  end
end
for _, fichier in ipairs(fichiers) do
  if fichier:match("%.html$") then traiter(fichier) end
end
