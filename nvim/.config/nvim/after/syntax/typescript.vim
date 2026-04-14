" Reliable fallback highlights when tree-sitter captures are absent.
syntax match AlGorChalkTypeScriptPunctuation /[(){}\[\],.:;]/ containedin=ALLBUT,typescriptString,typescriptComment,String,Comment
syntax match AlGorChalkTypeScriptOperator /[-+*\/%<>=!&|^~?]\+/ containedin=ALLBUT,typescriptString,typescriptComment,String,Comment

highlight default link AlGorChalkTypeScriptPunctuation Delimiter
highlight default link AlGorChalkTypeScriptOperator Operator
