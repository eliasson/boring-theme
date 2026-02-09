# Makefile for Boring Theme

PLUGIN_NAME = BoringTheme.jar
SOURCE_DIR = src/main/resources
BUILD_DIR = build

.PHONY: all clean build install-hint

all: build

# Build the JAR file
build:
	@mkdir -p $(BUILD_DIR)
	@echo "Building $(PLUGIN_NAME)..."
	@cd $(SOURCE_DIR) && jar cf ../../../$(BUILD_DIR)/$(PLUGIN_NAME) .
	@echo "Build successful! Artifact located at: $(BUILD_DIR)/$(PLUGIN_NAME)"

# Clean build artifacts
clean:
	@echo "Cleaning up..."
	@rm -rf $(BUILD_DIR)

# Help / Installation Hint
install-hint:
	@echo ""
	@echo "To install in IntelliJ/Rider/WebStorm:"
	@echo "1. Go to Settings -> Plugins"
	@echo "2. Click the Gear Icon -> Install Plugin from Disk..."
	@echo "3. Select: $(shell pwd)/$(BUILD_DIR)/$(PLUGIN_NAME)"
