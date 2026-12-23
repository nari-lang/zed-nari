; Fallback identifiers
((identifier) @type
 (#match? @type "^[A-Z][A-Za-z0-9_]*$"))

((identifier) @variable
 (#match? @variable "^[a-z_][A-Za-z0-9_]*$")
 (#not-match? @variable "^(self|this)$"))

((identifier) @type
 (#match? @type "^(self|this)$"))

; Comments
(comment) @comment

; Strings
[
  (string)
  (string_interpolation)
] @string

(string_content) @string

(regex_literal) @string.regexp

(interpolation
  "{" @punctuation.special
  "}" @punctuation.special)

(format_specification) @string.special

(spawn_expression
  "spawn" @keyword)

(import_statement
  "import" @keyword
  "from" @keyword)

(import_specifier
  name: (identifier) @variable
  alias: (identifier) @variable)

; Literals
(number) @number

[
  (boolean)
  (null)
] @constant.builtin

; Definitions
(class_declaration
  "class" @keyword
  name: (identifier) @type)

(class_declaration
  "extends" @keyword
  superclass: (identifier) @type)

(function_declaration
  "func" @keyword
  name: (identifier) @function)

(function_expression
  "func" @keyword)

(class_method
  name: (identifier) @function.method)

(class_field
  name: (identifier) @property)

(parameter
  name: (identifier) @variable.parameter)

(variable_declaration
  name: (identifier) @variable)

(type_declaration
  "type" @keyword
  name: (identifier) @type)

(enum_declaration
  "enum" @keyword
  name: (identifier) @type)

(enum_variant
  name: (identifier) @type.enum.variant)

; Object and type members
(pair
  key: (identifier) @property)

(pair
  key: (string) @property)

(type_field
  name: (identifier) @property)

(member_expression
  property: (identifier) @property)

(new_expression
  "new" @keyword
  class: (identifier) @type)

(type_annotation
  (identifier) @type)

; Calls
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (member_expression
    property: (identifier) @function.method))

; Builtins
((identifier) @function.builtin
 (#match? @function.builtin "^(print|to_string|to_number|to_bool|typeof|range|contains|keys|from_char_code)$"))

; Keywords already represented as identifiers in the current grammar.
((identifier) @keyword
 (#match? @keyword "^(foreach|super)$"))

((identifier) @type
 (#match? @type "^(self|this)$"))

; Explicit keyword tokens
[
  "class"
  "const"
  "export"
  "extends"
  "func"
  "let"
  "global"
  "new"
  "type"
  "enum"
  "if"
  "else"
  "while"
  "for"
  "in"
  "switch"
  "case"
  "default"
  "match"
  "return"
  "break"
  "continue"
  "import"
] @keyword

[
  "public"
  "private"
  "static"
] @keyword

; Operators
[
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "+"
  "-"
  "*"
  "/"
  "%"
  "**"
  "=="
  "!="
  "==="
  "!=="
  "<"
  "<="
  ">"
  ">="
  "&&"
  "||"
  "!"
  "&"
  "|"
  "^"
  "~"
  "<<"
  ">>"
  "@"
  "??"
  "++"
  "--"
  "=>"
  "->"
  "..."
] @operator

; Punctuation
[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

[
  ","
  ":"
  ";"
  "."
  "?."
] @punctuation.delimiter

[
  (question_mark)
  (propagate_mark)
] @punctuation.special

