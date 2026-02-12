# Makefile for Boring Theme

VERSION := $(shell cat ../VERSION)
PLUGIN_NAME = BoringTheme-$(VERSION).jar
SOURCE_DIR = src/main/resources
BUILD_DIR = build
STAGING_DIR = $(BUILD_DIR)/staging

.PHONY: all clean build install-hint

all: build

# Build the JAR file
build:
	@mkdir -p $(BUILD_DIR)
	@rm -rf $(STAGING_DIR)
	@mkdir -p $(STAGING_DIR)
	@cp -r $(SOURCE_DIR)/* $(STAGING_DIR)/
	@sed -i 's/__VERSION__/$(VERSION)/g' $(STAGING_DIR)/META-INF/plugin.xml
	@echo "Building $(PLUGIN_NAME)..."
	@cd $(STAGING_DIR) && jar cf ../$(PLUGIN_NAME) .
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
