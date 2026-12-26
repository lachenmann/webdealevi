-- Versos: cada verso es un bloque propio, con su sangría original y sangría
-- francesa cuando no cabe en la pantalla. Colofón: licencia y regreso a la sección.
local NB = "\u{a0}"
local function lead(inl)
  local n = 0
  while #inl > 0 do
    local e = inl[1]
    if e.t == "Str" then
      local s = e.text
      while s:sub(1, #NB) == NB do s = s:sub(#NB + 1); n = n + 1 end
      if s == "" then inl:remove(1) else inl[1] = pandoc.Str(s); break end
    elseif e.t == "Space" then inl:remove(1); n = n + 1
    else break end
  end
  return n, inl
end
function LineBlock(lb)
  local out = pandoc.List()
  for _, l in ipairs(lb.content) do
    local n, inl = lead(pandoc.Inlines(l))
    if #inl == 0 then
      out:insert(pandoc.Span({}, { class = "v blanco" }))
    else
      -- las líneas largas son prosa dentro del libro (notas, colofones): sin sangría francesa
      local largo = pandoc.text.len(pandoc.utils.stringify(inl)) > 110
      local a = { class = largo and "v largo" or "v" }
      if n > 0 then a.style = "--s:" .. n end
      out:insert(pandoc.Span(inl, a))
    end
    out:insert(pandoc.RawInline("html", "\n"))
  end
  return pandoc.Div({ pandoc.Plain(out) }, { class = "versos" })
end
local volver = {
  ["musical-work"] = { "/musica/", "Música" },
  transcription = { "/musica/", "Música" },
  workshop = { "/talleres/", "Talleres" },
}
for _, t in ipairs { "short-story", "essay", "poem", "poetry-book", "note", "translation" } do
  volver[t] = { "/literatura/", "Literatura" }
end
-- Quarto convierte las licencias Creative Commons en su dirección web
local function licencia(l)
  local c = l:lower():match("by%-nc%-nd") or l:lower():match("by%-nc%-sa") or l:lower():match("cc by 4") and "by" or l:match("licenses/(by)/")
  if not c then return "<p>" .. l .. "</p>" end
  return '<p>© Alevi Peña. Licencia <a rel="license" href="https://creativecommons.org/licenses/' .. c ..
    '/4.0/deed.es">CC ' .. c:upper() .. " 4.0</a></p>"
end
function Pandoc(doc)
  local t = doc.meta.type and pandoc.utils.stringify(doc.meta.type)
  local v = t and volver[t]
  if not v then return end
  local h = '<footer class="colofon"><p><a href="' .. v[1] .. '">Volver a ' .. v[2] .. "</a></p>"
  if doc.meta.license then
    h = h .. licencia(pandoc.utils.stringify(doc.meta.license))
  end
  doc.blocks:insert(pandoc.RawBlock("html", h .. "</footer>"))
  return doc
end
