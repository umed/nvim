return {
  "saghen/blink.cmp",
  opts = function(_, opts)
    opts.sources = opts.sources or {}
    local transform_items = opts.sources.transform_items

    opts.sources.transform_items = function(ctx, items)
      if transform_items then
        items = transform_items(ctx, items)
      end

      local snippet = vim.lsp.protocol.CompletionItemKind.Snippet
      return vim.tbl_filter(function(item)
        return item.source_id ~= "snippets" and item.kind ~= snippet
      end, items)
    end
  end,
}
