# Betterpcall

Betterpcall is a simple utility module that executes pcalls with retry attempts.
By [@hypermato](https://github.com/Hypermato) on GitHub / @.hypermato on Discord

---

## API

### `Betterpcall:Retrypcall(event: () -> any, times: number, delay: number) → (boolean, any)`

Executes a function using `pcall()` with retry attempts.

**Parameters**

| Name | Type | Description |
|---|---|---|
| `event` | `() -> any` | Function you would normally call with `pcall()` |
| `times` | `number` | Number of times the pcall should retry if it fails |
| `delay` | `number` | Time between each retried pcall while pausing the current thread |

**Returns**

| Name | Type | Description |
|---|---|---|
| `Success` | `boolean` | Whether the pcall succeeded |
| `Result` | `any` | Result returned by the function |

**Example**

```lua
local Success, Result = Betterpcall:Retrypcall(function()
    return SomeFunction()
end, 3, 1)
```
