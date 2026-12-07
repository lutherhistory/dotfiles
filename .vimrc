syntax on
filetype plugin indent on
set tabstop=4
set shiftwidth=4
set expandtab
set guifont=Iosevka\ 20
set guioptions-=m
set guioptions-=T
set noesckeys
set relativenumber
set number
set ignorecase
set smartcase
set incsearch
set cinoptions=l1
set modeline
set autoindent
set autochdir
colorscheme catppuccin

autocmd BufEnter * if &filetype == "go" | setlocal noexpandtab
autocmd BufNewFile,BufRead ?\+.c3 setf c

nnoremap gf :e <cfile><CR>
nnoremap <leader>D :execute 'normal! a' . system('date -u "+(%Y%m%d-%H%M%S)"')<CR>

" Use wl-clipboard for system yank and paste in terminal Vim
if executable('wl-copy') && executable('wl-paste')
  vnoremap <silent> y y:call system('wl-copy', @")<CR>
  nnoremap <silent> yy yy:call system('wl-copy', @")<CR>
  nnoremap <silent> p :let @0 = system('wl-paste --no-newline')<bar>normal! p<CR>
endif

set clipmethod=wayland
set clipboard=unnamedplus 
