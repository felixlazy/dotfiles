return {
  "folke/sidekick.nvim",
  opts = function(_, opts)
    local mux = {}
    if vim.fn.has("win32") == 0 then
      mux = {
        backend = "tmux",
        enabled = true,
      }
    else
      mux = {
        backend = "tmux",
        enabled = false,
      }
    end
    opts.copilot = {
      status = {
        level = vim.log.levels.OFF,
      },
    }
    opts.cli = {
      prompts = {
        refactor = "Please refactor {this} to be more maintainable",
        security = "Review {file} for security vulnerabilities",
        commit = "Generate commit message with commitizen convention from staged changes",
        translate = "Translate {this} ",
      },
      mux = mux,
      tools = {
        zaly = {
          cmd = { "zaly" },
          env = {
            https_proxy = os.getenv("https_proxy"),
            http_proxy = os.getenv("http_proxy"),
            all_proxy = os.getenv("all_proxy"),
            DEEPSEEK_API_KEY = os.getenv("DEEPSEEK_API_KEY"),
            GEMINI_API_KEY = os.getenv("GEMINI_API_KEY"),
          },
        },
      },
    }
    return opts
  end,
}
