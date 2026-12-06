-- Each module must load and set up on its own: no other outland module set
-- up, and no plugin on 'runtimepath' beyond what its help lists.
local helpers = dofile('tests/helpers.lua')

local eq = helpers.expect.equality
local new_set = MiniTest.new_set

local child = helpers.new_child_neovim()

-- Only this repo on 'runtimepath', unlike 'scripts/minimal_init.lua'
local start_bare = function() child.restart({ '-u', 'NONE', '--cmd', 'set rtp+=.' }) end

local T = new_set({ hooks = { pre_case = start_bare, post_once = child.stop } })

T['sets up alone'] = new_set({
  parametrize = { { 'buffer' }, { 'presentation' }, { 'prs' } },
})

T['sets up alone']['without other plugins'] = function(name)
  child.lua(('require("outland.%s").setup()'):format(name))

  local global = 'Outland' .. name:sub(1, 1):upper() .. name:sub(2)
  eq(child.lua_get(('type(_G.%s)'):format(global)), 'table')
  eq(child.lua_get('package.loaded["huey.projects"] == nil'), true)
  for _, other in ipairs({ 'buffer', 'jj', 'presentation', 'prs', 'visits' }) do
    if other ~= name then
      eq(child.lua_get(('package.loaded["outland.%s"] == nil'):format(other)), true)
    end
  end
end

T['every module loads without setup'] = new_set({
  parametrize = {
    { 'buffer' },
    { 'jj' },
    { 'presentation' },
    { 'prs' },
    { 'visits' },
  },
})

T['every module loads without setup']['without other plugins'] = function(name)
  eq(child.lua_get(('type(require("outland.%s"))'):format(name)), 'table')
end

return T
