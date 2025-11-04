context("Comment Styles", function()
  comment("This is a normal comment")

  context("Heading Style", function()
    comment("This is a heading", {style = "heading"})
  end)

  context("Block Style", function()
    comment("Line 1\nLine 2\nLine 3", {style = "block"})
  end)

  context("Line Number Style", function()
    comment("First line\nSecond line\nThird line", {style = "line_number"})
  end)

  context("Many Lines", function()
    local many_lines = ""
    for i = 1, 15 do
      many_lines = many_lines .. "Line " .. i .. "\n"
    end
    comment(many_lines, {style = "line_number"})
  end)

  context("Raw Style", function()
    comment("This should not be indented at all", {style = "raw"})
  end)

  context("Detail (alias)", function()
    detail("Detail works the same as comment", {style = "normal"})
  end)
end)
