# Emacs Dotfiles

## Treesitter Integration
In order for Treesitter to work, you have to have the proper grammars on your
system. Currently, I'm getting grammars from: git@github.com:casouri/tree-sitter-module.git

So, here's the process:
1. `mkdir ~/.emacs.d/treesit`
2. `cd treesit`
3. `jj git clone --colocate git@github.com:casouri/tree-sitter-module.git .` (or use normal `git clone`)
4. `./batch.sh`

`init.el` is preconfigured to add the `treesit` directory to the
load-path for grammars, so you should be good to go. All your system
needs is a c/c++ compiler.
