-- LaTeX does not break inline code, so a long path or call runs over the
-- next table column or off the page. This filter allows a break after
-- punctuation inside long inline code and long web addresses. No hyphen is
-- added, because a reader could take it for part of the code.

if not quarto.doc.is_format('latex') then
  return {}
end

local min_table = 10
local min_prose = 18

local escapes = {
  ['\\'] = '\\textbackslash{}', ['{'] = '\\{', ['}'] = '\\}',
  ['$'] = '\\$', ['#'] = '\\#', ['%'] = '\\%', ['&'] = '\\&',
  ['_'] = '\\_', ['~'] = '\\textasciitilde{}',
  ['^'] = '\\textasciicircum{}', ["'"] = '\\textquotesingle{}',
  ['`'] = '\\textasciigrave{}'
}

local function breaks_after(prev, ch, nxt)
  if nxt == '' or nxt == ' ' then return false end
  if ch == '.' or ch == '-' then
    return prev:match('%a') ~= nil and nxt:match('%w') ~= nil
  end
  return ch:match('[_/:,(=@|]') ~= nil and nxt:match('[%w"\'%[<{%%.\\]') ~= nil
end

local function with_breaks(text, penalty)
  local chars = {}
  for _, c in utf8.codes(text) do chars[#chars + 1] = utf8.char(c) end
  local out = {}
  for i, ch in ipairs(chars) do
    out[#out + 1] = escapes[ch] or ch
    if breaks_after(chars[i - 1] or '', ch, chars[i + 1] or '') then
      out[#out + 1] = '\\penalty' .. penalty .. '{}'
    end
  end
  return table.concat(out)
end

local function code_filter(min_length, penalty)
  return function(el)
    if utf8.len(el.text) < min_length or #el.classes > 0
      or el.text:find('  ', 1, true) then
      return nil
    end
    return pandoc.RawInline('latex',
      '\\texttt{' .. with_breaks(el.text, penalty) .. '}')
  end
end

local function address(el)
  if #el.text > min_prose and el.text:find('/', 1, true) then
    return pandoc.RawInline('latex', with_breaks(el.text, 100))
  end
end

return {
  {
    traverse = 'topdown',
    Header = function(el) return el, false end,
    Table = function(el)
      return el:walk({ Code = code_filter(min_table, 0) }), false
    end,
    Link = function(el)
      return el:walk({ Code = code_filter(min_prose, 100), Str = address }),
        false
    end,
    Code = code_filter(min_prose, 100)
  }
}
