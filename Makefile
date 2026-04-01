# Makefile for building the Alfred workflow

WORKFLOW_NAME = openai.alfredworkflow
WORKFLOW_DIR = Workflow

.PHONY: all build clean

all: build

build:
	@echo "Building $(WORKFLOW_NAME)..."
	@cd $(WORKFLOW_DIR) && zip -r ../$(WORKFLOW_NAME) . -x "*.DS_Store" -x "__MACOSX/*" -x "*.git*"
	@echo "Build complete: $(WORKFLOW_NAME)"

clean:
	@echo "Cleaning build artifacts..."
	@rm -f $(WORKFLOW_NAME)
	@echo "Clean complete"
