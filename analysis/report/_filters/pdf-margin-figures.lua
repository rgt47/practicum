-- The printed page has no room for a margin column, so a margin figure ran
-- off the page. In the PDF, set it in the text at a reduced width.

if not quarto.doc.is_format('latex') then
  return {}
end

return {
  {
    Div = function(el)
      if el.classes:includes('column-margin') then
        return el:walk({
          Image = function(img)
            img.attributes['width'] = '30%'
            return img
          end
        }).content
      end
    end
  }
}
