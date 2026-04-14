" Reliable fallback highlights when tree-sitter captures are absent.
syntax match AlGorChalkPythonPunctuation /[(){}\[\],.:;]/ containedin=ALLBUT,pythonString,pythonRawString,pythonComment,String,Comment
syntax match AlGorChalkPythonOperator /[-+*\/%<>=!&|^~]\+/ containedin=ALLBUT,pythonString,pythonRawString,pythonComment,String,Comment

highlight default link AlGorChalkPythonPunctuation Delimiter
highlight default link AlGorChalkPythonOperator Operator
