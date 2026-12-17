set ignorecase
set smartcase
set hlsearch
set nocompatible
set ruler
set tm=500
set nu
set hidden
set noswapfile 
set showmatch
set modelines=0   
set nomodeline
set nobackup
set nowritebackup

" st supports bracketed paste even when terminfo omits it
if &term =~# '^st\(-\|$\)' && empty(&t_BE)
    let &t_BE = "\e[?2004h"
    let &t_BD = "\e[?2004l"
    execute "set t_PS=\e[200~"
    execute "set t_PE=\e[201~"
endif
set pastetoggle=<F2>

syntax on
