context("Outer Context", function()
  context("Inner Context", function()
    -- Code will go here
  end)

  -- Context with no title
  context(function()
    context("Context with no block")
  end)
end)
