-- Quarto's simple callouts put their contents in a LaTeX minipage, which
-- cannot break across pages, so a box longer than the space left ran off
-- the page. This filter removes the minipage and hangs the icon in a wider
-- left margin, which lets the enclosing breakable tcolorbox split.
--
-- A shaded code block inside a box cannot split either. One longer than
-- max_shaded lines is set without shading so that it can.
--
-- It matches the LaTeX that Quarto 1.11 writes. The build stops if that
-- changes, because the fault it repairs gives no warning.

if not quarto.doc.is_format('latex') then
  return {}
end

local max_shaded = 24
local depth = 0

local open_mark = '\\begin{tcolorbox}[enhanced jigsaw'
local close_mark = '\\end{tcolorbox}'
local title_mark = '\\vspace{-3mm}\\textbf{'

local open_pattern = '^(\\begin{tcolorbox}%[enhanced jigsaw.-)left=2mm(.-%])\n'
  .. '\\begin{minipage}%[t%]{5%.5mm}\n(.-)\n\\end{minipage}%%\n'
  .. '\\begin{minipage}%[t%]{\\textwidth %- 5%.5mm}\n*$'

local function has(text, mark)
  return text:find(mark, 1, true) ~= nil
end

local function repair_open(text)
  local before, after, icon = text:match(open_pattern)
  if not before then
    if has(text, 'minipage') then
      error('pdf-callouts.lua: unrecognized callout LaTeX:\n' .. text)
    end
    return text
  end
  return before .. 'left=7.5mm' .. after
    .. '\n\\noindent\\strut\\makebox[0pt][r]{' .. icon
    .. '\\hspace{2mm}}\\par\\nobreak'
    .. '\\vskip-\\baselineskip\\vskip-\\parskip\n'
end

local function repair(el)
  if el.format ~= 'latex' and el.format ~= 'tex' then
    return nil
  end
  if has(el.text, open_mark) then
    depth = depth + 1
    el.text = repair_open(el.text)
    return el
  elseif has(el.text, close_mark) and depth > 0 then
    depth = depth - 1
    el.text = el.text:gsub('\\end{minipage}%%\n', '')
    return el
  elseif depth > 0 and has(el.text, title_mark) then
    -- the negative space only offset the minipage
    el.text = el.text:gsub('^\\vspace{%-3mm}', '')
    return el
  end
end

return {
  {
    traverse = 'topdown',
    RawInline = repair,
    RawBlock = repair,
    CodeBlock = function(el)
      local _, breaks = el.text:gsub('\n', '')
      if depth > 0 and breaks + 1 > max_shaded then
        return {
          pandoc.RawBlock('latex',
            '\\begingroup\\renewenvironment{Shaded}{}{}'),
          el,
          pandoc.RawBlock('latex', '\\endgroup')
        }, false
      end
    end
  }
}
