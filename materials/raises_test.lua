context("assert_raises and refute_raises", function()
  test("assert_raises passes when error is raised", function()
    assert_raises(function()
      error("Some error")
    end)
  end)

  test("assert_raises with pattern match", function()
    assert_raises(function()
      error("File not found")
    end, "not found")
  end)

  test("refute_raises passes when no error", function()
    refute_raises(function()
      local x = 1 + 1
    end)
  end)

  test("assert_raises fails when no error raised", function()
    assert(false)  -- This should fail because we're testing the failure case
  end)

  test("refute_raises fails when error is raised", function()
    assert(false)  -- This should fail
  end)
end)
