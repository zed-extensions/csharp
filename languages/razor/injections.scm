; Markup is reparsed with Zed's HTML language, which highlights tags,
; attributes and text, and in turn injects CSS/JS inside <style> and
; <script>. The HTML extension is installed with Zed by default.
;
; Elements are injected one layer each; nested elements are covered by
; their ancestor's HTML parse, and markup inside a Razor control-flow
; block gets its own layer via that block's rule below.
;
; Do NOT add `injection.combined` here. Elements can be matched at several
; nesting levels, and Zed would merge them into one HTML layer with
; overlapping included ranges; tree-sitter rejects those and the whole
; layer is dropped.

(([
  (compilation_unit
    (element) @injection.content)
  (block
    (element) @injection.content)
  (explicit_line_transition
    (element) @injection.content)
  (razor_block
    (element) @injection.content)
  (razor_catch
    (element) @injection.content)
  (razor_compound_using
    (element) @injection.content)
  (razor_do_while
    (element) @injection.content)
  (razor_else
    (element) @injection.content)
  (razor_else_if
    (element) @injection.content)
  (razor_finally
    (element) @injection.content)
  (razor_for
    (element) @injection.content)
  (razor_foreach
    (element) @injection.content)
  (razor_if
    (element) @injection.content)
  (razor_lock
    (element) @injection.content)
  (razor_section
    (element) @injection.content)
  (razor_switch_case
    (element) @injection.content)
  (razor_switch_default
    (element) @injection.content)
  (razor_try
    (element) @injection.content)
  (razor_while
    (element) @injection.content)
]) (#set! injection.language "html"))

; Comments are injected so spell checking and comment-specific tooling work
; the same way they do for C#.
([
  (razor_comment)
  (html_comment)
] @injection.content
  (#set! injection.language "comment"))
