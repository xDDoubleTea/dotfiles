return {
    {
        "kawre/leetcode.nvim",
        dependencies = {
            "nvim-telescope/telescope.nvim",
            -- "ibhagwan/fzf-lua",
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            lang = "python3",
            injector = {
                ["cpp"] = {
                    imports = function()
                        -- return a different list to omit default imports
                        return { "#include <bits/stdc++.h>", "using namespace std;", "using ll=long long;" }
                    end,
                    after = "int main() { return 0; }",
                },
                ["c"] = {
                    imports = function()
                        return {
                            "#include <stdio.h>",
                            "#include <stdlib.h>",
                            "#include <string.h>",
                            "#include <stdbool.h>",
                            "#include <limits.h>",
                            "#include <stdint.h>",
                            "#include <math.h>",
                            "#include <ctype.h>",
                            "#include <uthash.h>",
                        }
                    end,
                    after = "int main() { return 0; }",
                },
            },
        },
    },
}
