context("test_v behavior", function()
  test("Normal test with failure continues", function()
    assert(false)
  end)

  comment("This line runs after the failed test")

  context("Now testing test_v", function()
    local success, err = pcall(function()
      test_v("test_v with failure", function()
        assert(false)
      end)
      comment("This should not print because test_v should raise")
    end)

    if not success then
      comment("test_v raised error as expected: " .. tostring(err))
    end
  end)
end)

context("context_v behavior", function()
  test("Setup test", function()
    assert(true)
  end)

  local success, err = pcall(function()
    context_v("context_v with nested failure", function()
      test("Nested test that fails", function()
        assert(false)
      end)
    end)
    comment("This should not print")
  end)

  if not success then
    comment("context_v raised error as expected: " .. tostring(err))
  end
end)
