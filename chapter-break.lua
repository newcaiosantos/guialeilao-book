function Header(elem)
  if elem.level == 1 then
    -- If it's a level 1 header (chapter), insert a page break before
    return pandoc.RawBlock('latex', '\\cleardoublepage \\chapter{' .. pandoc.utils.stringify(elem) .. '}')
  end
  return elem
end
