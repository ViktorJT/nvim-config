return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },

        javascript = { "eslint_d", "prettierd" },
        javascriptreact = { "eslint_d", "prettierd" },
        ["javascript.jsx"] = { "eslint_d", "prettierd" },

        typescript = { "eslint_d", "prettierd" },
        typescriptreact = { "eslint_d", "prettierd" },
        ["typescript.tsx"] = { "eslint_d", "prettierd" },

        css = { "prettierd" },
        html = { "prettierd" },
        json = { "prettierd" },
        graphql = { "prettierd" },

        python = {
          -- To fix auto-fixable lint errors.
          "ruff_fix",
          -- To run the Ruff formatter.
          "ruff_format",
          -- To organize the imports.
          "ruff_organize_imports",
        },
      },

      format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 3000,
        lsp_fallback = false,
        -- async = true, -- TODO: test this?
      },
    },
  },

  {
    "folke/ts-comments.nvim",
    event = "VeryLazy",
  },

  {
    "nvim-pack/nvim-spectre", -- project-wide search & replace
    cmd = "Spectre",
    keys = {
      { "<leader>sr", "<cmd>lua require('spectre').toggle()<CR>", desc = "Search / replace (cwd)" },
    },
    opts = { open_cmd = "noswapfile vnew" },
  },

  {
    "mfussenegger/nvim-lint",
    opts = {
      events = { "BufEnter", "BufWritePost", "BufReadPost", "InsertLeave" },
      linters_by_ft = {
        javascript = {
          "eslint_d",
        },
        javascriptreact = {
          "eslint_d",
        },
        ["javascript.jsx"] = {
          "eslint_d",
        },

        typescript = {
          "eslint_d",
        },
        typescriptreact = {
          "eslint_d",
        },
        ["typescript.tsx"] = {
          "eslint_d",
        },
        vue = {
          "eslint_d",
        },
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    opts = {

      view = {
        adaptive_size = true,
      },
      renderer = {
        icons = {
          glyphs = {
            folder = {
              open = "",
            },
          },
        },
      },
    },
  },

  {
    "windwp/nvim-ts-autotag",
    event = "VeryLazy",
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "pmizio/typescript-tools.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },

    opts = {
      settings = {
        -- tsserver_max_ts_server_memory = 4096,
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        complete_function_calls = true,
        expose_as_code_action = "all",
      },

      on_attach = function(client, bufnr)
        -- disable tsserver formatting; we use eslint_d / prettierd
        client.server_capabilities.documentFormattingProvider = false

        -- Standard NvChad mappings
        require("nvchad.configs.lspconfig").on_attach(client, bufnr)

        if client.server_capabilities.documentSymbolProvider then
          require("nvim-navic").attach(client, bufnr)
        end
      end,
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {

      ensure_installed = {
        "vim",
        "lua",
        "html",
        "css",
        "vue",
        "json5",
        "regex",
        "dockerfile",
        "svelte",
        "javascript",
        -- "javascriptreact",
        "typescript",
        -- "typescriptreact",
        "python",
        "tsx",
        "json",
        "markdown",
        "markdown_inline",
        "vimdoc",
      },
    },
  },

  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- lua stuff
        "lua-language-server",
        "stylua",

        -- web dev stuff
        "css-lsp",
        "html-lsp",
        -- "typescript-language-server",
        "tailwindcss-language-server",
        "tsx",
        -- "prettier",
        "prettierd",
        -- "eslint-lsp",
        "eslint_d",
        "pyright",
        "ruff",
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
        delay = 0,
        ignore_whitespace = false,
        virt_text_priority = 100,
      },
      current_line_blame_formatter = " <author>, <author_time:%R> - <summary>",
    },
  },

  {
    "debugloop/telescope-undo.nvim",
    keys = {
      { "<leader>u", "<cmd>Telescope undo<CR>", desc = "Undo tree (Telescope)" },
    },
    config = function()
      require("telescope").load_extension "undo"
    end,
  },

  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    config = function()
      require("telescope").load_extension "fzf"
    end,
  },

  {
    "nvim-telescope/telescope-frecency.nvim",
    version = "*",
    config = function()
      require("telescope").load_extension "frecency"
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    opts = {
      extensions_list = { "themes", "terms", "fzf" },
      extensions = {
        fzf = {
          fuzzy = true, -- enable fuzzy
          override_generic_sorter = true, -- replace default sorter
          override_file_sorter = true,
          case_mode = "smart_case",
        },
        undo = {
          initial_mode = "normal",
        },
      },
      pickers = {
        oldfiles = {
          cwd_only = true,
        },
      },
    },
  },

  {
    "nvim-neotest/neotest",
    dependencies = {
      "thenbe/neotest-playwright",
      dependencies = "nvim-telescope/telescope.nvim",
      "nvim-neotest/neotest-python",
    },
    keys = {
      {
        "<leader>tt",
        function()
          require("neotest").run.run()
        end,
        desc = "Run nearest test",
      },
      {
        "<leader>tf",
        function()
          require("neotest").run.run(vim.fn.expand "%")
        end,
        desc = "Run file tests",
      },
      {
        "<leader>ts",
        function()
          require("neotest").summary.toggle()
        end,
        desc = "Test summary",
      },
      {
        "<leader>to",
        function()
          require("neotest").output_panel.toggle()
        end,
        desc = "Test output",
      },
    },
    config = function()
      require("neotest").setup {
        adapters = {
          require("neotest-playwright").adapter {
            options = {
              persist_project_selection = true,
              enable_dynamic_test_discovery = true,
            },
          },
          require "neotest-python" {
            dap = { justMyCode = false },
            runner = "pytest",
          },
        },
      }
    end,
  },

  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "mfussenegger/nvim-dap-python",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "Toggle breakpoint",
      },
      {
        "<leader>dc",
        function()
          require("dap").continue()
        end,
        desc = "Continue / start",
      },
      {
        "<leader>di",
        function()
          require("dap").step_into()
        end,
        desc = "Step into",
      },
      {
        "<leader>do",
        function()
          require("dap").step_over()
        end,
        desc = "Step over",
      },
      {
        "<leader>dO",
        function()
          require("dap").step_out()
        end,
        desc = "Step out",
      },
      {
        "<leader>dr",
        function()
          require("dap").repl.open()
        end,
        desc = "Open REPL",
      },
      {
        "<leader>du",
        function()
          require("dapui").toggle()
        end,
        desc = "Toggle DAP UI",
      },
    },
    config = function()
      local dap = require "dap"
      local dapui = require "dapui"

      dapui.setup()

      -- Auto-open/close UI with debug session
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- Use the active virtualenv python, falling back to system python
      local python_path = (vim.g.python3_host_prog ~= nil and vim.g.python3_host_prog)
        or (vim.fn.exepath "python3" ~= "" and vim.fn.exepath "python3")
        or "python"

      require("dap-python").setup(python_path)
    end,
  },

  {
    "linux-cultist/venv-selector.nvim",
    branch = "regexp",
    dependencies = { "neovim/nvim-lspconfig", "nvim-telescope/telescope.nvim" },
    ft = "python",
    keys = {
      { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select Python venv" },
    },
    opts = {
      settings = {
        search = {
          venv_manager_patterns = { ".venv", "venv", ".virtualenvs" },
        },
      },
    },
  },

  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    opts = {
      select = {
        backend = { "builtin" },
        builtin = {
          relative = "cursor",
          border = {
            { " ", "CmpSel" },
            { " ", "CmpSel" },
            { " ", "CmpSel" },
            { " ", "NormalFloat" },
            { " ", "NormalFloat" },
            { " ", "NormalFloat" },
            { " ", "NormalFloat" },
            { " ", "NormalFloat" },
          },
          override = function(conf)
            conf.row = 1 -- 👈 move window 1 row *below* the cursor
            conf.col = 0 -- keep horizontal aligned
            conf.title_pos = "left" -- ✨ left-align the title
            return conf
          end,
        },
      },
    },
  },

  {
    "SmiteshP/nvim-navic",
    event = "LspAttach",
    dependencies = { "neovim/nvim-lspconfig", "nvim-tree/nvim-web-devicons" },
    opts = {
      lsp = { auto_attach = true },
      highlight = true,
      separator = " / ",
      depth_limit = 3,
    },

    config = function(_, opts)
      -- pull Navic’s highlight groups out of the cache ✨
      dofile(vim.g.base46_cache .. "navic")

      require("nvim-navic").setup(opts)
    end,
  },

  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    build = ":Copilot auth",
    event = "BufReadPost",
    opts = {
      suggestion = {
        enabled = not vim.g.ai_cmp,
        auto_trigger = true,
        hide_during_completion = vim.g.ai_cmp,
        keymap = {
          accept = "<M-l>",
          next = "<M-]>",
          prev = "<M-[>",
        },
      },
      panel = { enabled = false },
      filetypes = {
        markdown = true,
        help = true,
      },
    },
  },
}
