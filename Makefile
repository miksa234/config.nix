HOSTNAME := $(shell hostname)
USER     := $(shell whoami)

.PHONY: update gc clean hm os os_rollback vm darwin darwin_rollback

update:
	nix flake update

gc:
	sudo nix-collect-garbage --delete-older-than 1d
	nix-collect-garbage --delete-older-than 7d

clean:
	rm -rf ./result
	rm -f *.qcow2

hm:
	home-manager switch -b backup --flake ./#$(USER) --show-trace

os:
	nixos-rebuild switch --flake ./#$(HOSTNAME) --show-trace --sudo

os_rollback:
	nixos-rebuild switch --flake --rollback --sudo

vm:
	nixos-build build-vm --flake .#$(HOST) --show-trace --sudo

darwin:
	darwin-rebuild switch --flake ./#mac --show-trace --sudo

darwin_rollback:
	darwin-rebuild switch --flake --rollback --sudo
