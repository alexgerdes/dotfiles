-- AstroNvim's default options set 'diffopt' with `vim.list_extend(vim.opt.diffopt:get(), {...})`,
-- which corrupts the option on Neovim >= 0.13 now that 'diffopt' is represented as a map
-- instead of a list. Rebuild it as a proper map merge instead.
---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@param opts AstroCoreOpts
  opts = function(_, opts)
    opts.options = opts.options or {}
    opts.options.opt = opts.options.opt or {}
    opts.options.opt.diffopt =
      vim.tbl_deep_extend("force", vim.opt.diffopt:get(), { algorithm = "histogram", linematch = "60" })
  end,
}
