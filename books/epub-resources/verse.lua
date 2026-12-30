-- In EPUB output, turn each line of a line block inside a .verse div into its
-- own paragraph, so that long lines hang when they wrap. Lines that start with
-- spaces get the class "indent", and lines that start with eight or more spaces
-- also get "indent2". Text and Markdown output keep the line block.
if not FORMAT:match("epub") and not FORMAT:match("html") then
  return {}
end

local nbsp = "\u{00a0}"

function Div(div)
  if not div.classes:includes("verse") then
    return nil
  end
  local out = pandoc.List()
  for _, block in ipairs(div.content) do
    if block.t == "LineBlock" then
      for _, line in ipairs(block.content) do
        local first = line[1]
        local indented = first and first.t == "Str" and first.text:sub(1, 4) == nbsp .. nbsp
        if indented then
          local classes = { "indent" }
          if first.text:sub(1, 16) == nbsp:rep(8) then
            classes = { "indent", "indent2" }
          end
          while first.text:sub(1, 2) == nbsp do
            first.text = first.text:sub(3)
          end
          out:insert(pandoc.Div({ pandoc.Para(line) }, pandoc.Attr("", classes)))
        else
          out:insert(pandoc.Para(line))
        end
      end
    else
      out:insert(block)
    end
  end
  div.content = out
  return div
end
