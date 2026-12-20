-- CJK typesetting: spaces between Chinese and Latin text, full-width punctuation
-- next to Chinese. Runs only on :Pangu / :PanguAll (no format-on-save), so the
-- result can be reviewed with git diff before committing.
return {
  "hotoo/pangu.vim",
  ft = { "markdown", "text" },
  cmd = { "Pangu", "PanguAll" },
  init = function()
    -- "今天是 2022年1月21日 星期五": no spaces inside dates
    vim.g.pangu_rule_date = 1
  end,
}
