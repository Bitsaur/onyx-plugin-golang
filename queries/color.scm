; Function calls

(call_expression
  function: (identifier) @FunctionIdentifier)

(call_expression
  function: (identifier) @BuiltInVariableIdentifier
  (#match? @BuiltInVariableIdentifier "^(append|cap|close|complex|copy|delete|imag|len|make|new|panic|print|println|real|recover)$"))

(call_expression
  function: (selector_expression
    field: (field_identifier) @FunctionIdentifier))

; Function definitions

(function_declaration
  name: (identifier) @FunctionIdentifier)

(method_declaration
  name: (field_identifier) @FunctionIdentifier)

; Identifiers

(type_identifier) @TypeIdentifier
(field_identifier) @LocalVariableIdentifier
(identifier) @LocalVariableIdentifier

; Operators

[
  "--"
  "-"
  "-="
  ":="
  "!"
  "!="
  "..."
  "*"
  "*"
  "*="
  "/"
  "/="
  "&"
  "&&"
  "&="
  "%"
  "%="
  "^"
  "^="
  "+"
  "++"
  "+="
  "<-"
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "|"
  "|="
  "||"
  "~"
] @Operator

; Keywords

[
  "break"
  "case"
  "chan"
  "const"
  "continue"
  "default"
  "defer"
  "else"
  "fallthrough"
  "for"
  "func"
  "go"
  "goto"
  "if"
  "import"
  "interface"
  "map"
  "package"
  "range"
  "return"
  "select"
  "struct"
  "switch"
  "type"
  "var"
] @Keyword

; Literals

[
  (interpreted_string_literal)
  (raw_string_literal)
  (rune_literal)
] @String

(escape_sequence) @EscapeSequence

[
  (int_literal)
  (float_literal)
  (imaginary_literal)
] @Number

[
  (true)
  (false)
  (nil)
  (iota)
] @Keyword

(comment) @Comment
