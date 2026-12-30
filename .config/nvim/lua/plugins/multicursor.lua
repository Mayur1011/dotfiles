return {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    event = "VeryLazy",
    config = function()
        local mc = require("multicursor-nvim")
        mc.setup()
        local set = vim.keymap.set

        -- <Up>/<Down> are taken by split resize, so use Ctrl variants
        set({ "n", "x" }, "<C-Up>", function() mc.lineAddCursor(-1) end, { desc = "Cursor above" })
        set({ "n", "x" }, "<C-Down>", function() mc.lineAddCursor(1) end, { desc = "Cursor below" })
        set({ "n", "x" }, "<leader>n", function() mc.matchAddCursor(1) end, { desc = "Cursor at next match" })
        set({ "n", "x" }, "<leader>N", function() mc.matchSkipCursor(1) end, { desc = "Skip next match" })
        set({ "n", "x" }, "<leader>A", mc.matchAllAddCursors, { desc = "Cursors at all matches" })
        set("n", "<C-LeftMouse>", mc.handleMouse)

        -- Only active while multiple cursors exist
        mc.addKeymapLayer(function(layerSet)
            layerSet({ "n", "x" }, "<Left>", mc.prevCursor)
            layerSet({ "n", "x" }, "<Right>", mc.nextCursor)
            layerSet({ "n", "x" }, "<leader>X", mc.deleteCursor)
            layerSet("n", "<Esc>", function()
                if not mc.cursorsEnabled() then
                    mc.enableCursors()
                else
                    mc.clearCursors()
                end
            end)
        end)
    end,
}
