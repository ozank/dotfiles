"Ozan'in VIM configurasyon dosyası

" Plugins will be downloaded under the specified directory.
" https://github.com/junegunn/vim-plug/wiki/tutorial
call plug#begin('~/.vim/plugged')
Plug 'tpope/vim-sensible'       "Sane defaults (statusline, wildmenu, autoread...)
Plug 'airblade/vim-gitgutter'   "Git +/- marks in the margin

"Markdown
Plug 'preservim/vim-markdown'   "Folding by heading, :Toc, better highlighting
Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
                                "Live browser preview: :MarkdownPreview / :MarkdownPreviewStop
call plug#end()
" plug#end() also turns on syntax highlighting and filetype indent

"Open the markdown preview automatically when a .md file is opened
let g:mkdp_auto_start = 1

"Open files with all folds open (zM closes them, zR opens again)
set foldlevelstart=99

set number      "show line numbers
set showmatch   "Highlights matching brackets
set nobackup    "no back-up file
set vb          "No beep sound

colorscheme desert
set background=dark

"Font Size (GVim/MacVim only, terminal Vim uses the terminal's font)
if has('mac')
  set guifont=Menlo:h16
else
  set guifont=Monospace\ 16
endif

"Search komutlari
set hlsearch    "Highlight searches
set ignorecase  "Case insensitive search

"clear search highlight when pressed ,/
nnoremap <silent> ,/ :nohlsearch<CR>

"Spelling
set spell
setglobal spell spelllang=en_gb

"Word wrap
set wrap
set linebreak

"j/k move by screen line in wrapped text
"http://blog.sanctum.geek.nz/vim-annoyances/
nnoremap j gj
nnoremap k gk

"Insert space in normal mode
nnoremap <Space> i<Space><Esc>

"Swap file directory
set backupdir=/tmp//
set directory=/tmp//

"System clipboard (unnamed: Mac, unnamedplus: Linux)
set clipboard=unnamed,unnamedplus

"focus kaybolunca autosave yap
augroup autosave
  autocmd!
  autocmd FocusLost * silent! wa
augroup END
