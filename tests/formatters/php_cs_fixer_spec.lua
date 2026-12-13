require("plenary.async").tests.add_to_env()

local conform = require("conform")
local runner = require("conform.runner")
local test_util = require("tests.test_util")

describe("formatters/php_cs_fixer", function()
  after_each(function()
    test_util.reset_editor()
  end)

  it("uses a temp file that is not hidden", function()
    -- php-cs-fixer's Finder ignores dot files, so with --path-mode=intersection a
    -- hidden temp file is silently skipped (see #861)
    vim.api.nvim_buf_set_name(0, "/tmp/example/mail.php")
    local config = assert(conform.get_formatter_config("php_cs_fixer"))
    local ctx = runner.build_context(0, config)
    local basename = vim.fs.basename(ctx.filename)
    assert.truthy(basename:match("^conform%.%d+%.mail%.php$"))
  end)
end)
