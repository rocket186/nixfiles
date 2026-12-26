{ configs, pkgs, ... }:
{
  programs.vim = {
    enable = true;
    settings = {
      tabstop=2;
      shiftwidth=2;
    };
    extraConfig = ''
      " Disable auto-comment contintuation for all file types
      autocmd FileType * set formatoptions-=cro
      autocmd BufEnter * let &titlestring = expand ('%:p')
      autocmd BufWritePost * let &titlestring = expand ('%:p')
      let g:python_recommend_style = 0
      let g:markdown_recommend_style = 0
      set ai
      set backspace=indent,eol,start
      set expandtab
      set formatoptions-=cro
      set hlsearch
      set indentexpr= "Stops newline from indenting in Vim
      set laststatus=0
      set linebreak
      set number
      set ruler
      set title
      set titlestring=%f
      set wrap
    '';
  };
}
      
