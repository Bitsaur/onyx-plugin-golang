# onyx-plugin-golang

Extension for Onyx tools that adds syntax highlighting for Go.

Uses [tree_sitter_go](https://github.com/tree-sitter/tree-sitter-go).

## Building
1. Compile `tree_sitter_go.dll`
2. Copy `config.json`, `src/*.py`, `tree_sitter_go.dll` and `queries` to nitro's plugins/Golang/ folder
