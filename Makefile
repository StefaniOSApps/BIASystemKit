.PHONY: install test lint format devices

DESTINATION ?= platform=iOS Simulator,name=iPhone 18 Pro

install:
	mint bootstrap

test:
	xcodebuild test -scheme BIASystemKit -destination '$(DESTINATION)'

lint:
	mint run swiftlint lint --quiet --strict
	mint run swiftformat --lint .

format:
	mint run swiftlint lint --fix --quiet
	mint run swiftformat .

devices:
	./script/missing-devices.sh
