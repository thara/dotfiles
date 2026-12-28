SHELL := /bin/bash

DOTFILES_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
DOTFILES := .bashrc .bashrc.etc .bashrc.osx .inputrc .gitconfig .vimrc .vim

BINFILES := bookmark.sh clgrep rb
CONFIG_FILES := .bat.conf .ctags .gemrc .ghci .rbrc .ripgreprc .starship .tmux.conf
GIT_FILES := .gitattributes_global .gitignore_global .gitmessage.txt
MACOS_FILES := .hammerspoon .luarocks

.PHONY: link
link:
	@$(foreach val, $(DOTFILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)
	@ln -sfnv $(DOTFILES_ROOT) $(HOME)/dotfiles
	@mkdir -p $(HOME)/bin
	@$(foreach val, $(BINFILES), ln -sfnv $(abspath bin/$(val)) $(HOME)/bin/$(val);)
	@$(foreach val, $(CONFIG_FILES), ln -sfnv $(abspath config/$(val)) $(HOME)/$(val);)
	@$(foreach val, $(GIT_FILES), ln -sfnv $(abspath git/$(val)) $(HOME)/$(val);)
ifeq ($(shell uname -s),Darwin)
	@$(foreach val, $(MACOS_FILES), ln -sfnv $(abspath macos/$(val)) $(HOME)/$(val);)
endif

.PHONY: action_lint
action_lint:
	@actionlint
	@pinact run --verify
	@ghalint run
