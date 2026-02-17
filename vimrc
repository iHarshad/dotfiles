" Minimal vimrc to get started

set nocompatible            " disable vi compatibility (emulation of old bugs)

filetype plugin indent on  " Load plugins according to detected filetype
syntax on                  " Enable syntax highlighting
set t_Co=256

set autoindent             " Indent according to previous line
set expandtab              " Use spaces instead of tabs
set softtabstop =4         " Tab key indents by 4 spaces
set shiftwidth  =4         " >> indents by 4 spaces
set shiftround             " >> indents to next multiple of 'shiftwidth'

set backspace   =indent,eol,start  " Make backspace work as you would expect

set number

set incsearch              " Highlight while searching with / or ?
set hlsearch               " Keep matches highlighted

set splitbelow             " Open new windows below the current window
set splitright             " Open new windows right of the current window
