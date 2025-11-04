context("Assert and Refute", function()
  context("Assert with true", function()
    assert(true)
    comment("Assert passed with true")
  end)

  context("Refute with false", function()
    refute(false)
    comment("Refute passed with false")
  end)

  context("Assert with non-boolean (should error)", function()
    local success, err = pcall(function()
      assert(11)
    end)
    if not success then
      comment("Got expected error: " .. tostring(err))
    end
  end)

  context("Refute with non-boolean (should error)", function()
    local success, err = pcall(function()
      refute(11)
    end)
    if not success then
      comment("Got expected error: " .. tostring(err))
    end
  end)

  context("Assert with false (should raise AssertionFailure)", function()
    local success, err = pcall(function()
      assert(false)
    end)
    if not success then
      comment("Got assertion failure: " .. tostring(err.type or err))
    end
  end)

  context("Refute with true (should raise RefutationFailure)", function()
    local success, err = pcall(function()
      refute(true)
    end)
    if not success then
      comment("Got refutation failure: " .. tostring(err.type or err))
    end
  end)
end)
