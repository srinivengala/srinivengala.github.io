.PHONY: git-push

# mingw32-make.exe git-push

git-push:
	@had_askpass=$${SSH_ASKPASS+x}; old_askpass=$${SSH_ASKPASS-}; \
	trap 'if [ -n "$$had_askpass" ]; then export SSH_ASKPASS="$$old_askpass"; else unset SSH_ASKPASS; fi' EXIT; \
	export SSH_ASKPASS="$(CURDIR)/getp.exe"; \
	export SSH_ASKPASS_REQUIRE=force; \
	git push -f
