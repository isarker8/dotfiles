let mapleader = " "

"nnoremap <leader>cd :Lexplore %:p:h<CR>
nnoremap <leader>cd :YaziCwd<CR>

" Yank via OSCYank
nmap <leader>y <Plug>OSCYankOperator
vmap <leader>y <Plug>OSCYankVisual

" Map <leader>v to compile and view the current Typst file
nnoremap <leader>v :silent !typst watch % > /dev/null 2>&1 & zathura %:r.pdf &<CR>

" Tabs
nnoremap <leader>tc :tabnew<CR>
nnoremap <leader>tq :tabclose<CR>
nnoremap <leader>tn :tabnext<CR>
nnoremap <leader>tp :tabprev<CR>
nnoremap <leader>to :tabonly<CR>
