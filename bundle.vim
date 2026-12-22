" bundle.vim: register and configure plugins
"
" SPDX-FileCopyrightText: © 2012 Sebastián Mancilla <smancill@smancill.dev>
"
" SPDX-License-Identifier: MIT-0

" Prerequisites                             {{{1
let g:vim_config_programs = {
  \ 'has_clangd': executable('clangd'),
  \ 'has_fd': executable('fd'),
  \ 'has_rg': executable('rg'),
  \ 'has_ctags': executable('ctags'),
  \ }

let g:vim_config_options.use_ale = v:true

" vim-addon-local-vimrc                     {{{1
Plug 'https://github.com/MarcWeber/vim-addon-local-vimrc'
" {{{
let g:local_vimrc = {
  \ 'names': ['.project.vim', '.vimrc'],
  \ 'hash_fun': 'LVRHashOfFile',
  \ 'cache_file': $XDG_STATE_HOME . '/vim/local_rc_cache',
  \ }
" }}}

" Buffergator                               {{{1
Plug 'https://github.com/jeetsukumaran/vim-buffergator'
" {{{
nnoremap <silent>   <C-J>           :<C-U>BuffergatorOpen<CR>
augroup filetype_buffergator
  autocmd!
  autocmd FileType buffergator  nnoremap <buffer>   <C-J>   j
  autocmd FileType buffergator  nnoremap <buffer>   <C-K>   k
  autocmd FileType qf           nnoremap <buffer>   <C-J>   j
  autocmd FileType qf           nnoremap <buffer>   <C-K>   k
  autocmd FileType buffergator  nnoremap <buffer>   -       -
  autocmd BufEnter \[\[buffergator-buffers\]\]  unmap ds
  autocmd BufLeave \[\[buffergator-buffers\]\]  nmap  ds  <Plug>Dsurround
augroup END
let g:buffergator_suppress_keymaps = 1
let g:buffergator_viewport_split_policy = 'B'
let g:buffergator_split_size = 12
let g:buffergator_sort_regime = 'mru'
" }}}

" ctrlp                                     {{{1
Plug 'https://github.com/ctrlpvim/ctrlp.vim'
" {{{
nnoremap <silent>   <C-Space>       :<C-U>CtrlPBuffer<CR>
nnoremap <silent>   <C-@>           :<C-U>CtrlPBuffer<CR>
nnoremap <silent>   <C-N>           :<C-U>CtrlPMRU<CR>
nnoremap <silent>   g[              :<C-U>CtrlPBufTag<CR>
let g:ctrlp_working_path_mode = 0
let g:ctrlp_by_filename = 0
let g:ctrlp_match_window = 'results:40'
let g:ctrlp_mruf_max = 50
let g:ctrlp_mruf_exclude = '\v(/private)?/var/folders/.*|\.git/.*|\.stgit-.*|.*_(LOCAL|REMOTE)_.*'
let g:ctrlp_show_hidden = 1
let g:ctrlp_open_new_file = 'r'
let g:ctrlp_custom_ignore = {
  \ 'file': '\v\.?tags$',
  \ 'dir':  '\v\.(git|hg|svn|gradle)$|(_site|build)$'
  \ }
if g:vim_config_programs.has_fd
  let g:ctrlp_user_command = "fd --hidden --exclude .git --type f --base-directory '%s'"
  let g:ctrlp_use_caching = 0
endif
let g:ctrlp_buftag_types = {
  \ 'markdown': '--language-force=markdown --md-types=csSt',
  \ }
" }}}

" netrw                                     {{{1
" {{{
let g:netrw_altfile = 1
let g:netrw_dirhistmax = 0
let g:netrw_home = $XDG_STATE_HOME . '/vim'
" }}}

" NERDTree                                  {{{1
Plug 'https://github.com/scrooloose/nerdtree', {'on': ['NERDTree', 'NERDTreeToggle', 'NERDTreeFind']}
" {{{
nnoremap <silent>   <F3>            :<C-U>NERDTreeToggle<CR>
nnoremap <silent>   <Leader><F3>    :<C-U>NERDTreeFind<CR>
let g:NERDTreeHijackNetrw = 0
let g:NERDTreeCaseSensitiveSort = 1
let g:NERDTreeRespectWildIgnore = 1
let g:NERDTreeIgnore = [
  \ '\.git$[[dir]]',
  \ '\.hg$[[dir]]',
  \ '\.svn$[[dir]]',
  \ '\.\?tags\(\.\w*\)\?$[[file]]',
  \ ]
let g:NERDTreeBookmarksFile = $XDG_DATA_HOME . '/vim/NERDTreeBookmarks'
" }}}

" Dirvish                                   {{{1
Plug 'https://github.com/justinmk/vim-dirvish'
" {{{
let g:dirvish_mode = ':sort | :sort /^.*[/]/'
" }}}

" Ack                                       {{{1
Plug 'https://github.com/mileszs/ack.vim'
" {{{
if g:vim_config_programs.has_rg
  let g:ackprg = 'rg --vimgrep --hidden --glob ''!.git'' --smart-case --sort=path'

  cnoreabbrev <expr> gr       (getcmdtype() ==# ':' && getcmdline() ==# 'gr')       ? 'Ack'  : 'gr'
  cnoreabbrev <expr> grep     (getcmdtype() ==# ':' && getcmdline() ==# 'grep')     ? 'Ack'  : 'grep'
  cnoreabbrev <expr> grepadd  (getcmdtype() ==# ':' && getcmdline() ==# 'grepadd')  ? 'Ack'  : 'grepadd'
  cnoreabbrev <expr> lgr      (getcmdtype() ==# ':' && getcmdline() ==# 'lgr')      ? 'LAck' : 'lgr'
  cnoreabbrev <expr> lgrep    (getcmdtype() ==# ':' && getcmdline() ==# 'lgrep')    ? 'LAck' : 'lgrep'
  cnoreabbrev <expr> lgrepadd (getcmdtype() ==# ':' && getcmdline() ==# 'lgrepadd') ? 'LAck' : 'lgrepadd'
endif
" }}}

" Airline                                   {{{1
Plug 'https://github.com/vim-airline/vim-airline'
Plug 'https://github.com/vim-airline/vim-airline-themes'
" {{{
let g:airline_left_sep = ''
let g:airline_right_sep = ''
let g:airline_symbols = {}
let g:airline_symbols.linenr = ' ≡ '
let g:airline_symbols.maxlinenr = ''
let g:airline_symbols.whitespace = '≡'
let g:airline_symbols.colnr = ':'
let g:airline_theme = 'powerlineish'
let g:airline_highlighting_cache = 1
let g:airline_detect_spell = 0
let g:airline_extensions = [
  \ 'ctrlp',
  \ 'fugitiveline',
  \ 'quickfix',
  \ 'term',
  \ 'whitespace',
  \ ]
let g:airline#extensions#disable_rtp_load = 1
let g:airline#extensions#ctrlp#show_adjacent_modes = 0
let g:airline#extensions#whitespace#mixed_indent_algo = 2

function! s:airline_sections()
  let g:airline_section_a = airline#section#create_left(['mode', 'paste', 'spell'])
endfunction

augroup airline_custom
  autocmd!
  autocmd User AirlineAfterInit call <SID>airline_sections()
augroup END
" }}}

" Surround                                  {{{1
Plug 'https://github.com/tpope/vim-surround'

" Repeat                                    {{{1
Plug 'https://github.com/tpope/vim-repeat'

" Unimpaired (lite)                         {{{1
Plug 'https://github.com/smancill/vim-unimpaired-lite'

" SuperTab                                  {{{1
Plug 'https://github.com/ervandew/supertab'
" {{{
let g:SuperTabMappingForward = '<Plug>(complete_forward)'
let g:SuperTabMappingBackward = '<Plug>(complete_backward)'
let g:SuperTabDefaultCompletionType = 'context'

" Use CTRL+Space
imap     <silent>   <C-@>           <Plug>(complete_forward)
imap     <silent>   <C-Space>       <Plug>(complete_forward)
imap     <silent>   <C-S-@>         <Plug>(complete_backward)
imap     <silent>   <C-S-Space>     <Plug>(complete_backward)
" }}}

" UltiSnips                                 {{{1
if has('python3')
Plug 'https://github.com/SirVer/ultisnips'
Plug 'https://github.com/honza/vim-snippets'
" {{{
let g:UltiSnipsExpandTrigger = '<Plug>(complete_forward)'
let g:UltiSnipsJumpForwardTrigger = '<Tab>'
let g:UltiSnipsJumpBackwardTrigger = '<S-Tab>'
let g:UltiSnipsEditSplit = 'context'
if g:vim_config_options.has_private
  let g:UltiSnipsSnippetStorageDirectoryForUltiSnipsEdit = $VIM_CONFIG_HOME . '/private/UltiSnips'
endif
let b:did_after_plugin_ultisnips_after = 1

" Visual mappings
vmap     <silent>   <C-@>           <Plug>(complete_forward)
vmap     <silent>   <C-Space>       <Plug>(complete_forward)
" }}}
endif

" Fugitive                                  {{{1
Plug 'https://github.com/tpope/vim-fugitive'
Plug 'https://github.com/tpope/vim-rhubarb'
Plug 'https://github.com/shumphrey/fugitive-gitlab.vim'
" {{{
nnoremap <silent>   <Leader>gs      :<C-U>Git<CR>
nnoremap <silent>   <Leader>gc      :<C-U>Git commit<CR>
nnoremap <silent>   <Leader>gl      :<C-U>terminal ++close tig -- %<CR>
nnoremap <silent>   <Leader>ge      :<C-U>Gedit<CR>
nnoremap <silent>   <Leader>gd      :<C-U>Gdiffsplit!<CR>
nnoremap <silent>   <Leader>gu      :<C-U>Gedit :%<Bar>Gdiffsplit! @<CR>
nnoremap <silent>   <Leader>gb      :<C-U>terminal ++close tig blame +<C-R>=line('.')<CR> -- %<CR>
nnoremap <silent>   <Leader>go      :<C-U>GBrowse<CR>
" }}}

" ALE                                       {{{1
if g:vim_config_options.use_ale
Plug 'https://github.com/dense-analysis/ale'
" {{{
let g:ale_lint_on_enter = 1
let g:ale_lint_on_insert_leave = 0
let g:ale_lint_on_text_changed = 'never'
let g:ale_open_list = 0
let g:ale_set_quickfix = 0
let g:ale_set_loclist = 0
let g:ale_lsp_suggestions = 1
let g:ale_linters = {
  \ 'c': [g:vim_config_programs.has_clangd ? 'clangd' : 'cc'],
  \ 'cpp': [g:vim_config_programs.has_clangd ? 'clangd' : 'cc'],
  \ 'java': [],
  \ 'python': ['mypy', 'pylsp', 'pyright', 'ruff'],
  \ }
let g:ale_pattern_options = {}
let g:ale_c_parse_compile_commands = 1
let g:ale_hover_to_floating_preview = 1
let g:ale_virtualtext_cursor = 0
let g:ale_warn_about_trailing_whitespace = 0

let g:airline_extensions += ['ale']

nmap      <silent>  [w              <Plug>(ale_previous_wrap)
nmap      <silent>  ]w              <Plug>(ale_next_wrap)
nmap      <silent>  [W              <Plug>(ale_first)
nmap      <silent>  ]W              <Plug>(ale_last)

nmap      <silent>  <Leader>cd      <Plug>(ale_go_to_definition)
nmap      <silent>  <Leader>cT      <Plug>(ale_go_to_type_definition)
nmap      <silent>  <Leader>cI      <Plug>(ale_go_to_implementation)
noremap   <silent>  <Leader>cx      :<C-U>ALEFindReferences -quickfix -relative<CR>

nnoremap  <silent>  <Leader>ca      :<C-U>ALECodeAction<CR>
nnoremap  <silent>  <Leader>cr      :<C-U>ALERename<CR>
nmap      <silent>  <Leader>cm      <Plug>(ale_detail)

nnoremap  <silent>  <Leader>cs      :<C-U>ALESymbolSearch<CR>

function! ALEFileTypeConfig()
  setlocal omnifunc=ale#completion#OmniFunc

  nmap <buffer> <silent>  K       <Plug>(ale_hover)
  nmap <buffer> <silent>  gd      <Plug>(ale_go_to_definition)
endfunction
" }}}
endif

" mundo                                     {{{1
Plug 'https://github.com/simnalamburt/vim-mundo', {'on': ['MundoShow', 'MundoToggle']}
" {{{
nnoremap <silent>   <F5>            :<C-U>silent MundoToggle<CR>
let g:mundo_preview_bottom = 1
let g:mundo_verbose_graph = 0
" }}}

" Commentary                                {{{1
Plug 'https://github.com/tpope/vim-commentary'

" matchit                                   {{{1
packadd! matchit

" Tagbar                                    {{{1
Plug 'https://github.com/majutsushi/tagbar', {'on': ['TagbarOpen', 'TagbarToggle']}
" {{{
nnoremap <silent>   <F8>            :<C-U>TagbarToggle<CR>
let g:tagbar_autofocus = 1
let g:tagbar_compact = 1
let g:tagbar_singleclick = 1
" }}}

" Gutentangs                                {{{1
if g:vim_config_programs.has_ctags
Plug 'https://github.com/ludovicchabant/vim-gutentags'
" {{{
let g:gutentags_cache_dir = $XDG_CACHE_HOME . '/vim/tags'
let g:gutentags_ctags_tagfile = 'tags'
let g:gutentags_file_list_command = {
  \ 'markers': {
  \   '.git': 'git ls-files --cached --others --exclude-standard',
  \   },
  \ }
" }}}
endif

" Sideways                                  {{{1
Plug 'https://github.com/AndrewRadev/sideways.vim', {'on': ['SidewaysLeft', 'SidewaysRight']}
" {{{
nnoremap <silent>   <Leader><       :<C-U>SidewaysLeft<CR>
nnoremap <silent>   <Leader>>       :<C-U>SidewaysRight<CR>
" }}}

" EditorConfig                              {{{1
Plug 'https://github.com/editorconfig/editorconfig-vim'
" {{{
let g:EditorConfig_exclude_patterns = ['fugitive://.*', '.git/COMMIT']
" }}}

" indentpython                              {{{1
Plug 'https://github.com/vim-scripts/indentpython.vim'

" python-syntax                             {{{1
Plug 'https://github.com/vim-python/python-syntax'
" {{{
let g:python_highlight_builtins = 1
let g:python_highlight_string_format = 1
let g:python_highlight_doctests = 1
let g:python_highlight_func_calls = 1
let g:python_highlight_class_vars = 1
let g:python_highlight_file_headers_as_comments = 1
" }}}

" darkglass                                 {{{1
Plug 'https://github.com/smancill/darkglass'

" Ledger                                    {{{1
Plug 'https://github.com/ledger/vim-ledger', {'for': 'ledger'}
" {{{
let g:ledger_maxwidth = 80
let g:ledger_detailed_first = 1
let g:ledger_fold_blanks = 1
let g:ledger_decimal_sep = ','
let g:ledger_align_at = 61
let g:ledger_date_format = '%Y-%m-%d'
let g:ledger_extra_options = '--explicit --pedantic --check-payees'
let g:ledger_qf_register_format = '%(format_date(date))  %-36(payee) %-44(account) %15(scrub(amount)) %15(scrub(total))\n'
let g:ledger_qf_reconcile_format = '%(format_date(date))  %-4(code) %-36(payee) %-44(account) %15(scrub(amount))\n'
" }}}

" FixCursorHold                             {{{1
if has('patch-8.2.2070')
Plug 'https://github.com/antoinemadec/FixCursorHold.nvim'
" {{{
let g:cursorhold_updatetime = 200
" }}}
endif

" Distributed                               {{{1
let g:loaded_getscriptPlugin = 1
let g:loaded_logiPat = 1
let g:loaded_spellfile_plugin = 1
let g:loaded_2html_plugin = 1

" }}}1

" vim: foldmethod=marker foldlevel=2
