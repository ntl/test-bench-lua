context("Skipped Tests", function()
  test("This test passes", function()
    assert(true)
  end)

  test("This test is skipped")

  test("Another skipped test")

  test("This test fails", function()
    assert(false)
  end)

  test("One more skip")
end)
