-- if true then return {} end

return {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("gruvbox_material_custom", {}),
      pattern = "gruvbox-material",
      callback = function()
        local config = vim.fn["gruvbox_material#get_configuration"]()
        local p = vim.fn["gruvbox_material#get_palette"](config.background, config.foreground, config.colors_override)
        local hl = vim.fn["gruvbox_material#highlight"]

        -- general config
        hl("@constant", p.purple, p.none)
        hl("@constant.builtin", p.purple, p.none)
        hl("@lsp.type.static.rust", p.purple, p.none)
        hl("@operator", p.orange, p.none)
        hl("@type", p.blue, p.none)
        hl("@type.builtin", p.blue, p.none)
        hl("@type.definition", p.blue, p.none)
        hl("@variable.member", p.fg1, p.none)
        hl("@variable", p.fg1, p.none)
        hl("@property", p.fg1, p.none)
        hl("@module", p.fg1, p.none)
        hl("@namespace", p.fg1, p.none)
        hl("@string", p.aqua, p.none)

        -- Rust
        hl("@keyword.operator.rust", p.red, p.none)
        hl("@constant.rust", p.fg1, p.none)
        hl("@constant.builtin.rust", p.fg1, p.none)
        hl("@function.macro.rust", p.yellow, p.none)
        hl("@attribute.rust", p.yellow, p.none)

        -- LSP color config
        hl("@lsp.type.interface.rust", p.yellow, p.none)
        hl("@lsp.type.macro.rust", p.yellow, p.none)
        hl("@lsp.type.derive.rust", p.yellow, p.none)
        hl("@lsp.type.const.rust", p.purple, p.none)
        hl("@lsp.type.lifetime.rust", p.yellow, p.none)
        -- hl("@lsp.typemod.variable.callable.rust", p.green, p.none)
        vim.api.nvim_set_hl(0, "@lsp.type.struct.rust", { link = "@type" })
        vim.api.nvim_set_hl(0, "@lsp.type.enum.rust", { link = "@type" })
        vim.api.nvim_set_hl(0, "@lsp.type.builtinType.rust", { link = "@type" })
        vim.api.nvim_set_hl(0, "@lsp.type.typeParameter", { link = "@type" })
        vim.api.nvim_set_hl(0, "@lsp.type.typeAlias", { link = "@type" })
        hl("@Fg", p.fg1, p.none)
        vim.api.nvim_set_hl(0, "@lsp.type.enumMember.rust", { link = "@Fg" })
        vim.api.nvim_set_hl(0, "@lsp.type.namespace.rust", { link = "@Fg" })
        vim.api.nvim_set_hl(0, "@lsp.type.property.rust", { link = "@Fg" })
        vim.api.nvim_set_hl(0, "@lsp.type.decorator.rust", { link = "@Fg" })
        -- vim.api.nvim_set_hl(0, "@function.macro", { link = "@Fg" })
        vim.api.nvim_set_hl(0, "@punctuation.special.rust", { link = "@Fg" })

        -- -- disable LSP highlighting
        -- for _, group in ipairs(vim.fn.getcompletion("@lsp", "highlight")) do
        --   vim.api.nvim_set_hl(0, group, {})
        -- end

        -- GO
        hl("@constant.builtin.go", p.purple, p.none)
        hl("@lsp.type.namespace.go", p.fg1, p.none)
        hl("@lsp.type.property.go", p.fg1, p.none)
        hl("@lsp.type.type.go", p.blue, p.none)
        hl("@lsp.type.type.go", p.blue, p.none)
        hl("@lsp.mod.interface", p.yellow, p.none)
        hl("@lsp.typemod.variable.interface.go", p.fg1, p.none)
        hl("@lsp.typemod.property.definition.go", p.fg1, p.none)
        hl("@lsp.typemod.parameter.interface.go", p.fg1, p.none)
        hl("@lsp.typemod.property.interface.go", p.fg1, p.none)
        hl("@lsp.parameter.interface.go", p.fg1, p.none)
        hl("@lsp.typemod.variable.readonly.go", p.purple, p.none)
        hl("@lsp.typemod.variable.defaultLibrary.go", p.purple, p.none)

        -- Zig
        hl("@lsp.type.namespace.zig", p.fg1, p.none)
        hl("@lsp.type.type.zig", p.blue, p.none)
        hl("@lsp.type.struct.zig", p.blue, p.none)
        hl("@lsp.type.enumMember", p.yellow, p.none)
        hl("@lsp.type.property.zig", p.yellow, p.none)
        hl("@lsp.mod.static.zig", p.purple, p.none)

        -- C
        hl("@lsp.type.class.c", p.blue, p.none)
        hl("@lsp.type.property.c", p.fg1, p.none)

        -- Flash
        vim.api.nvim_set_hl(0, "FlashLabel", {
          fg = "#282828",
          bg = "#ea6962",
          bold = false,
        })
      end,
    })

    vim.g.gruvbox_material_disable_italic_comment = true
    vim.g.gruvbox_material_enable_italic = false
    vim.g.gruvbox_material_background = "hard"
    vim.g.gruvbox_material_ui_contrast = "low"
    vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
    vim.g.gruvbox_material_diagnostic_line_highlight = true
  end,
}
