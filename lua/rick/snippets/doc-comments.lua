local ls = require('luasnip')
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

local function DocumentationComment()
    return s("//", {
        t("/** "),
        i(1, "Comment"),
        t(" */")
    })
end

ls.add_snippets('vue', { DocumentationComment() })
ls.add_snippets('javascript', { DocumentationComment() })
ls.add_snippets('typescript', { DocumentationComment() })
