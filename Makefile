
install-brew:
	/bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

install-bundle:
	brew bundle --file Brewfile

config:
	mkdir -p ~/.config/fish
	mkdir -p ~/.config/ghostty
	mkdir -p ~/.config/zed
	mkdir -p ~/.claude


	[ -f ~/.config/ghostty/config ] || ln -s $(PWD)/ghostty/ghostty.config ~/.config/ghostty/config
	[ -e ~/.config/zed/settings.json ] || ln -s "$(CURDIR)/zed/settings.json" ~/.config/zed/settings.json
	[ -e ~/.config/zed/keymap.json ] || ln -s "$(CURDIR)/zed/keymap.json" ~/.config/zed/keymap.json
	[ -e ~/.config/zed/tasks.json ] || ln -s "$(CURDIR)/zed/tasks.json" ~/.config/zed/tasks.json
	[ -e ~/.config/fish/config.fish ] || ln -s "$(CURDIR)/fish/config.fish" ~/.config/fish/config.fish
	[ -f ~/.gitconfig ] || ln -s $(PWD)/git/gitconfig ~/.gitconfig

shell:
	echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
	chsh -s /opt/homebrew/bin/fish
