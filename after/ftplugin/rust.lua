local function map(keys, command, desc)
  vim.keymap.set("n", keys, "<cmd>RustLsp " .. command .. "<CR>", { buffer = true, desc = "Rust: " .. desc })
  vim.b.undo_ftplugin = vim.b.undo_ftplugin .. "|nunmap <buffer> " .. keys
end

map("<leader>rr", "runnables", "Runnables")
map("<leader>rd", "debuggables", "Debuggables")
map("<leader>re", "expandMacro", "Expand Macro")
map("<leader>rc", "openCargo", "Open Cargo.toml")
map("K", "hover actions", "Hover Actions")
