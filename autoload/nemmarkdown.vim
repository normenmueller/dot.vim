function! nemmarkdown#fold() abort
  " Vim mistakes a closing YAML frontmatter delimiter for a Setext heading.
  if v:lnum > 1
        \ && getline(1) =~# '^---\s*$'
        \ && getline(v:lnum + 1) =~# '^---\s*$'
        \ && match(getline(2, v:lnum + 1), '^---\s*$') == v:lnum - 1
    return '='
  endif

  return MarkdownFold()
endfunction

function! nemmarkdown#preview() abort
  if &l:filetype !=# 'markdown' || &l:buftype !=# ''
    echoerr 'Markdown preview requires a Markdown editing buffer'
    return
  endif
  if has('gui_running')
    echoerr 'Markdown preview requires terminal Vim'
    return
  endif
  if !executable('glow')
    echoerr 'Markdown preview requires glow on PATH'
    return
  endif

  " Stream the current buffer, including unsaved edits, to the terminal pager.
  execute '%write !glow -p -w ' . &columns . ' -'
  if v:shell_error != 0
    echoerr 'Glow preview failed (exit ' . v:shell_error . ')'
  endif
endfunction
