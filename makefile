BINARY_NAME=homfince-api
BIN_DIR=./bin

# Phony targets prevent conflicts with files that might have the same name as a target
.PHONY: all build run clean

run:
	

all: build ## Default target: builds the application

build: mkdir -p $(BIN_DIR) ## Build the Go application
	go build -o $(BIN_DIR)/$(BINARY_NAME) main.go

run: build ## Run the built application
	$(BIN_DIR)/$(BINARY_NAME)

clean: ## Clean up generated files and directories
	go clean
	rm -rf $(BIN_DIR)

help: ## Display this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'
