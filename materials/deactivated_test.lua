context("Deactivated Variants", function()
  test("Active test that passes", function()
    assert(true)
  end)

  _test("Deactivated test (should be yellow)", function()
    assert(false)  -- This block should be ignored
    error("This should not execute!")
  end)

  context("Active context", function()
    test("Inside active context", function()
      refute(false)
    end)
  end)

  _context("Deactivated context (should be yellow)", function()
    test("This should not run", function()
      error("This nested test should not execute!")
    end)
    error("This should not execute!")
  end)

  _test(function()
    error("Deactivated with default title - should not execute!")
  end)

  test("Another active test", function()
    assert(true)
  end)
end)
