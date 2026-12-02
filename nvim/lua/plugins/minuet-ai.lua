return {
    "milanglacier/minuet-ai.nvim",
    opts = {
        provider = "openai_compatible",

        n_completions = 1,
        context_window = 8000,
        request_timeout = 5,
        throttle = 1500,
        debounce = 500,

        curl_extra_args = {
            "--user-agent", "minuet-nvim/1.0",
            "-H", "x-opencode-session: nvim-" ..
                vim.fn.sha256(tostring(vim.uv.hrtime())),
        },

        virtualtext = {
            show_on_completion_menu = true,
            auto_trigger_ft = {
                "typescript",
                "typescriptreact",
                "javascript",
                "javascriptreact",
                "java",
                "lua",
                "python",
                "html",
                "css",
            },
            keymap = {
                accept = "<A-i>",
                accept_line = "<A-l>",
                accept_word = "<A-w>",
                next = "<A-]>",
                prev = "<A-[>",
                dismiss = "<A-x>",
            },
        },

        provider_options = {
            openai_compatible = {
                api_key = "OPENCODE_API_KEY",
                name = "OpenCode Go",
                end_point = "https://opencode.ai/inference/go/openai/v1/chat/completions",
                model = "deepseek-v4.1-flash",
                optional = {
                    max_tokens = 255,
                    top_p = 0.9,
                    thinking = { type = "disabled" },
                },
            },
        },
    },
}
