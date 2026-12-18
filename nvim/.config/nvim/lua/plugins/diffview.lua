return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
  keys = {
    { "<leader>gv", "", desc = "+diffview", mode = { "n", "v" } },
    { "<leader>gvo", "<cmd>DiffviewOpen<cr>", desc = "Working tree vs index" },
    { "<leader>gvm", "<cmd>DiffviewOpen origin/main...HEAD<cr>", desc = "Branch vs origin/main" },
    { "<leader>gvf", "<cmd>DiffviewFileHistory %<cr>", desc = "Current file history" },
    { "<leader>gvF", "<cmd>DiffviewFileHistory<cr>", desc = "Branch history" },
    { "<leader>gvl", ":'<,'>DiffviewFileHistory<cr>", mode = "v", desc = "Selected lines history" },
    { "<leader>gvc", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
  },
  opts = {
    enhanced_diff_hl = true,
    view = {
      merge_tool = { layout = "diff3_mixed" },
    },
  },
}
