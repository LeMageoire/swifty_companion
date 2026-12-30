# The checks, on my machine and in the CI. A check never changes a file.

GOVULNCHECK := golang.org/x/vuln/cmd/govulncheck@v1.11.0

.PHONY: backend backend-lint backend-test backend-vuln
.PHONY: mobile mobile-deps mobile-lint mobile-test

backend: backend-lint backend-test backend-vuln

# gofmt always exits with 0, so the rule fails when it lists a file.
backend-lint:
	@test -z "$$(gofmt -l backend)" || { gofmt -l backend; echo "not formatted: run gofmt -w backend"; exit 1; }
	cd backend && go vet ./...

backend-test:
	cd backend && go test -race ./...

backend-vuln:
	cd backend && go run $(GOVULNCHECK) ./...

mobile: mobile-deps mobile-lint mobile-test

# Downloads the versions of pubspec.lock, and fails if the lock is out of date.
mobile-deps:
	cd mobile && flutter pub get --enforce-lockfile

mobile-lint:
	cd mobile && dart format --output=none --set-exit-if-changed lib test
	cd mobile && flutter analyze

mobile-test:
	cd mobile && flutter test
