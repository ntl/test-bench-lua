context("Test Function", function()
  context("Passing Tests", function()
    test("Simple passing test", function()
      assert(true)
    end)

    test("Multiple assertions pass", function()
      assert(true)
      refute(false)
      assert(true)
    end)
  end)

  context("Failing Tests", function()
    test("Test that fails assertion", function()
      assert(false)
    end)

    test("Test that fails refutation", function()
      refute(true)
    end)

    test("Multiple assertions with failure", function()
      assert(true)
      assert(false)  -- This should fail
      assert(true)   -- This won't run
    end)
  end)

  test("Skipped test")

  context("Mixed Results", function()
    test("Pass 1", function()
      assert(true)
    end)

    test("Fail 1", function()
      assert(false)
    end)

    test("Pass 2", function()
      refute(false)
    end)

    test("Fail 2", function()
      refute(true)
    end)
  end)
end)
