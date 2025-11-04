context("Default Title Tests", function()
  test(function()
    assert(true)
  end)

  test(function()
    assert(false)
  end)

  test(nil, function()
    refute(false)
  end)
end)
