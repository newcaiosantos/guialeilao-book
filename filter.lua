-- Trata os titulos de capitulo (# no markdown).
--
-- Todos seguem o padrao "Titulo: Subtitulo". A gente quebra nos dois-pontos e
-- entrega as duas partes pro \capitulo do template, que desenha a abertura:
-- o titulo curto em corpo grande e o subtitulo abaixo do filete. O titulo
-- curto tambem e o que vai pro sumario e pro cabecalho das paginas.

local function escapar(s)
  -- caracteres que o LaTeX levaria a mal se aparecessem num titulo
  return s:gsub('([&%%%$#_{}])', '\\%1')
end

function Header(elem)
  if elem.level ~= 1 then
    return elem
  end

  local texto = pandoc.utils.stringify(elem)
  local titulo, subtitulo = texto:match('^(.-):%s+(.+)$')
  if not titulo then
    titulo, subtitulo = texto, ''
  end

  return pandoc.RawBlock('latex',
    '\\capitulo{' .. escapar(titulo) .. '}{' .. escapar(subtitulo) .. '}')
end
