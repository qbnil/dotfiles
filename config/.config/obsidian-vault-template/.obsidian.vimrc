" Move one visible screen line at a time through wrapped paragraphs.
noremap j gj
noremap k gk

" Match the portable parts of the Neovim setup.
nmap U <C-r>
" Neovim-style half-page scrolling and centered search matches.
noremap J <C-d>zz
noremap K <C-u>zz
noremap n nzz
noremap N Nzz

" Obsidian tabs are the closest equivalent to Neovim buffers.
exmap nexttab obcommand workspace:next-tab
exmap prevtab obcommand workspace:previous-tab
nmap L :nexttab<CR>
nmap H :prevtab<CR>
nmap <Space>bn :nexttab<CR>
nmap <Space>bp :prevtab<CR>
nmap <Space><Tab> :nexttab<CR>
nmap <Space><S-Tab> :prevtab<CR>

" Obsidian saves notes automatically; this invokes its save command too.
exmap savenote obcommand editor:save-file
nmap <Space>w :savenote<CR>

" fff-style shortcuts using Obsidian's built-in vault switcher and search.
exmap findfiles obcommand switcher:open
exmap findtext obcommand global-search:open
nmap ff :findfiles<CR>
nmap fw :findtext<CR>
