" Core
syntax on
filetype plugin indent on

set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set cinoptions=l1

set relativenumber
set number

set ignorecase
set smartcase
set incsearch

set autochdir

" Terminal escape handling
set esckeys
set ttimeout
set ttimeoutlen=10

" GUI (only when supported)
if exists('+guifont')
    set guifont=Iosevka\ 20
endif

if exists('+guioptions')
    set guioptions-=m
    set guioptions-=T
endif

" TrueColor
set background=dark

let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"

set termguicolors

colorscheme catppuccin

" Filetype configuration
augroup vimrc_filetypes
    autocmd!
    autocmd FileType go setlocal noexpandtab
    autocmd BufNewFile,BufRead *.c3 setfiletype c
augroup END

" Wayland Clipboard
" Requires: wl-clipboard
if executable('wl-copy')

    augroup vimrc_wayland
        autocmd!
        autocmd TextYankPost * if v:event.operator ==# 'y'
                    \ && v:event.regname !=# '_'
                    \ | silent! call system(
                    \   'wl-copy',
                    \   join(v:event.regcontents, "\n")
                    \   . (v:event.regtype ==# 'V' ? "\n" : "")
                    \ )
                    \ | endif
    augroup END

endif


" Pull system clipboard before native p/P.
function! s:WaylandPaste(before) abort

    if executable('wl-paste')
        let l:clipboard = system('wl-paste --no-newline')

        if v:shell_error == 0
            call setreg('"', l:clipboard)
        endif
    endif

    execute 'normal! ' . (a:before ? 'P' : 'p')

endfunction

nnoremap <silent> p :call <SID>WaylandPaste(0)<CR>
nnoremap <silent> P :call <SID>WaylandPaste(1)<CR>

" Custom mappings
" Append UTC timestamp
nnoremap <leader>D A<C-R>=strftime('(%Y%m%d-%H%M%S)', gmtime())<CR><Esc>
