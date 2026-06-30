" ----------------------------------------------------------------------------
" Word wrap control: :wW off | :wW on | :wW <cols>
"
"   :wW off      -> disable wrapping entirely (default state)
"   :wW on       -> soft wrap at the window edge, no hard line breaks
"   :wW <cols>   -> hard wrap: break lines automatically at <cols> columns
" ----------------------------------------------------------------------------
function! s:SetWordWrap(mode)
  if a:mode ==# 'off'
    setlocal nowrap
    setlocal textwidth=0
    setlocal formatoptions-=t
  elseif a:mode ==# 'on'
    setlocal wrap
    setlocal linebreak
    setlocal textwidth=0
    setlocal formatoptions-=t
  elseif a:mode =~# '^\d\+$'
    setlocal wrap
    setlocal linebreak
    let &l:textwidth = str2nr(a:mode)
    setlocal formatoptions+=t
  else
    echohl ErrorMsg
    echom 'wW: expected "off", "on", or a number of columns'
    echohl None
    return
  endif
endfunction

command! -nargs=1 WW call s:SetWordWrap(<f-args>)
cnoreabbrev wW WW

" Default state: word wrap off
autocmd VimEnter,BufNewFile,BufRead * call s:SetWordWrap('off')
