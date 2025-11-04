-- Define an example fixture class
local ExampleFixture = {}
ExampleFixture.__index = ExampleFixture

function ExampleFixture.new(name, value)
  local self = setmetatable({}, ExampleFixture)
  self.name = name or "default"
  self.value = value or 0
  self.called = false
  return self
end

function ExampleFixture:call()
  self.called = true

  context("Fixture: " .. self.name, function()
    test("Value is set correctly", function()
      assert(self.value == 42)
    end)

    comment("Fixture was called successfully")
  end)
end

-- Test the fixture function
context("Fixture Function", function()
  test("Instantiates and calls fixture", function()
    local result = fixture(ExampleFixture, "test fixture", 42)

    assert(result.called == true)
  end)

  test("Fixture with different arguments", function()
    local AnotherFixture = {}
    AnotherFixture.__index = AnotherFixture

    function AnotherFixture.new(x, y)
      local self = setmetatable({}, AnotherFixture)
      self.x = x
      self.y = y
      return self
    end

    function AnotherFixture:call()
      test("Sum is correct", function()
        assert((self.x + self.y) == 15)
      end)
    end

    fixture(AnotherFixture, 10, 5)
  end)
end)

-- Test fixture with build method
context("Fixture with build method", function()
  local BuildFixture = {}
  BuildFixture.__index = BuildFixture

  function BuildFixture.build(config)
    local self = setmetatable({}, BuildFixture)
    self.config = config
    return self
  end

  function BuildFixture:call()
    comment("Build method was used: " .. self.config)
  end

  test("Uses build instead of new", function()
    local result = fixture(BuildFixture, "custom config")
    assert(result.config == "custom config")
  end)
end)
