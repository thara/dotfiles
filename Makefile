SHELL := /bin/bash

DOTFILES_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
DOTFILES := .bashrc .bashrc.d .bashrc.osx .inputrc .gitconfig .vimrc .vim

BINFILES := bookmark.sh clgrep rb
CONFIG_FILES := .bat.conf .ctags .gemrc .ghci .rbrc .ripgreprc .tmux.conf
GIT_FILES := .gitattributes_global .gitignore_global .gitmessage.txt
MACOS_FILES := .hammerspoon .luarocks
XDG_CONFIG_FILES := mise

.PHONY: link
link:
	@$(foreach val, $(DOTFILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val) || exit 1;)
	@ln -sfnv $(DOTFILES_ROOT) $(HOME)/dotfiles
	@mkdir -p $(HOME)/bin
	@$(foreach val, $(BINFILES), ln -sfnv $(abspath bin/$(val)) $(HOME)/bin/$(val) || exit 1;)
	@$(foreach val, $(CONFIG_FILES), ln -sfnv $(abspath config/$(val)) $(HOME)/$(val) || exit 1;)
	@$(foreach val, $(GIT_FILES), ln -sfnv $(abspath git/$(val)) $(HOME)/$(val) || exit 1;)
	@mkdir -p $(HOME)/.config
	@$(foreach val, $(XDG_CONFIG_FILES), ln -sfnv $(abspath .config/$(val)) $(HOME)/$(val) || exit 1;)
ifeq ($(shell uname -s),Darwin)
	@$(foreach val, $(MACOS_FILES), ln -sfnv $(abspath macos/$(val)) $(HOME)/$(val) || exit 1;)
endif

.PHONY: install
install:
	@mise install

.PHONY: fmt
fmt:
	@shfmt -i 2 -w .

.PHONY: lint
lint:
	@shfmt -i 2 -d .
	@shfmt -f=0 . | xargs -0 shellcheck
	@arbitre
	@pinact run --check

.PHONY: fix
fix:
	@pinact run
