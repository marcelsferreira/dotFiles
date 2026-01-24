" --- CONFIGURAÇÕES GERAIS ---

set nu!
set nocompatible    " Desativa o modo de compatibilidade com vi
set title
set mouse=a
set number
set relativenumber
set tabstop=4        " Define o tamanho de um tab para 4 espaços
set shiftwidth=4     " Define o número de espaços para indentação automática
set expandtab        " Converte tabs em espaços
set autoindent
set smartindent
set showcmd
set showmode
set cursorline
set wildmenu
set ignorecase
set smartcase
set encoding=utf-8
set termguicolors
filetype on
filetype plugin on
filetype indent on


" --- PLUGINS ---
call plug#begin('~/.vim/plugged')
" Estética e Tema
Plug 'joshdick/onedark.vim'           " Tema clássico e legível
Plug 'vim-airline/vim-airline'        " Barra de status informativa
Plug 'ghifarit53/tokyonight-vim'

" Essenciais para C/C++
Plug 'neoclide/coc.nvim', {'branch': 'release'} " Autocompletar (LSP)
Plug 'jackguo380/vim-lsp-cxx-highlight'         " Syntax highlighting preciso

" Utilidades
Plug 'jiangmiao/auto-pairs'           " Fecha parênteses e chaves sozinho
Plug 'preservim/nerdtree'             " Explorador de arquivos
Plug 'tpope/vim-commentary'           " Atalho para comentar código
call plug#end()

" --- TEMA ---

colorscheme tokyonight
