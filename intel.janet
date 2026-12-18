# Pure-Janet JetBrains-style language intelligence for powershell.

(def- powershell-keywords ["function" "param" "begin" "process" "end" "if" "elseif" "else" "switch" "for" "foreach" "while" "do" "try" "catch" "finally" "throw" "return" "class" "enum" "using" "$true" "$false" "$null"])
(def- powershell-stdlib ["Write-Host" "Write-Output" "Get-Item" "Get-ChildItem" "Get-Content" "Set-Content" "Select-Object" "Where-Object" "ForEach-Object" "Test-Path"])
(def- powershell-symbol-rules [["function " "function"] ["class " "class"] ["enum " "enum"]])
(def- powershell-import-prefixes ["using " "Import-Module "])

(lang-intel/define "powershell"
  {:keywords powershell-keywords
    :completions (janet-intel/context-completions "powershell" powershell-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "powershell" buf path text powershell-symbol-rules powershell-import-prefixes))
    :hover (janet-intel/hover-with-ast "powershell")
    :inspections [(janet-intel/todo-inspection "powershell")
                  (janet-intel/trailing-ws-inspection "powershell")]
    :intentions [(janet-intel/flip-eq-intention "powershell")
                 (janet-intel/doc-comment-intention "powershell" "#")]})
