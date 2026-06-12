SHELL := /bin/bash

.PHONY: check status

check:
	@./scripts/check.sh

status:
	@git status --short

