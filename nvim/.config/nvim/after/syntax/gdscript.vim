" Style Godot documentation comments (`##`) separately from regular comments.
syntax match AlgorChalkGDScriptDocComment /^\s*##.*$/ contains=@Spell,gdscriptTodo

" Force a purple tone for Godot doc comments.
highlight AlGorChalkGDScriptDocComment guifg=#7755fd ctermfg=176 gui=italic cterm=italic
