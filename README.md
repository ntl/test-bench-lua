# TestBench

A pure Lua 5.1 testing framework with zero dependencies.

## Features

- Pure Lua 5.1 implementation (no `goto`, no Lua 5.2+ features)
- Compatible with PUC-Rio Lua 5.1 and LuaJIT
- No external dependencies
- Simple, clean DSL for organizing tests
- Context grouping for related tests

## Usage

### Basic Example

```lua
local TestBench = require("testbench")

local context = TestBench.context
local test = TestBench.test
local assert = TestBench.assert

context("Math operations", function()
    test("addition", function()
        assert(2 + 2 == 4)
    end)

    test("subtraction", function()
        assert(5 - 3 == 2)
    end)
end)
```

## Requirements

- Lua 5.1 or LuaJIT

## License

This is part of the Lua-in-Zig project.
