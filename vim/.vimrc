" --- Basics ---
set encoding=utf-8
set hidden
set autoread
set backspace=indent,eol,start
set history=1000
set belloff=all
set nrformats-=octal
set display=truncate
set noswapfile
set nobackup
set nowritebackup

" --- Escape timeout (terminal) ---
set ttimeout
set ttimeoutlen=10

" --- UI ---
syntax on
filetype plugin indent on
set ruler
set showcmd
set laststatus=2
set scrolloff=5
set splitbelow splitright
set wildmenu
set wildmode=longest:full,full
set number relativenumber       " hybrid: current line shows its real number
                                " (drop "set number" for pure relative, where it shows 0)

" --- Colors ---
set background=dark
colorscheme habamax
" set termguicolors             " enable if your terminal supports truecolor

" --- Search ---
set incsearch
set hlsearch
set ignorecase
set smartcase

" --- Indentation ---
set autoindent
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4

" --- Keys ---
let mapleader = " "
nnoremap <Space> <Nop>
nnoremap <silent> <leader>/ :nohlsearch<CR>
nnoremap Y y$

" Emacs-style cursor movement on the : line (C-e, C-p, C-n work by default)
cnoremap <C-a> <Home>
cnoremap <C-b> <Left>
cnoremap <C-f> <Right>

" --- Wayland clipboard (this Vim has -clipboard) ---
" Plain yanks (no explicit register) are also sent to the system clipboard
augroup wlclip
  autocmd!
  autocmd TextYankPost *
    \ if v:event.operator ==# 'y' && v:event.regname ==# ''
    \ |   call system('wl-copy', join(v:event.regcontents, "\n")
    \       . (v:event.regtype ==# 'V' ? "\n" : ''))
    \ | endif
augroup END

" Paste from the system clipboard in normal mode
nnoremap <silent> <leader>p :let @" = system('wl-paste -n')<CR>p
nnoremap <silent> <leader>P :let @" = system('wl-paste -n')<CR>P
