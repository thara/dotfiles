SHELL := /bin/bash

DOTFILES_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
DOTFILES := .bashrc .bashrc.etc .bashrc.osx .inputrc .gitconfig .vimrc .vim
BINFILES := bookmark.sh clgrep rb

.PHONY: list
list:
	@$(foreach val, $(DOTFILES), /bin/ls -dF $(val);)
	@$(foreach val, $(BINFILES), /bin/ls -dF ./bin/$(val);)

.PHONY: link
link:
	@$(foreach val, $(DOTFILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)
	@ln -sfnv $(DOTFILES_ROOT) $(HOME)/dotfiles
	@mkdir -p $(HOME)/bin
	@$(foreach val, $(BINFILES), ln -sfnv $(abspath bin/$(val)) $(HOME)/bin/$(val);)

.PHONY: action_lint
action_lint:
	@actionlint
	@pinact run --verify
	@ghalint run
