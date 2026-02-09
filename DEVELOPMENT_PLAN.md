# Boring Theme Development Plan

This document outlines the plan to develop a minimalist, "Boring" color theme plugin for JetBrains IDEs (IntelliJ, Rider, WebStorm).

## 1. The Toolchain

*   **IDE:** IntelliJ IDEA (Community or Ultimate, 2023.3+)
*   **Language:** Kotlin (for the build script)
*   **Build System:** Gradle (via IntelliJ Platform Gradle Plugin)
*   **DevKit:** IntelliJ Platform Plugin Template

## 2. The Color Palette Strategy

A "Black-ish" base Light Theme designed for harmony and simplicity.

| Element | Description | Hex Code | Details |
| :--- | :--- | :--- | :--- |
| **Background** | Editor & UI Background | `#FAFAFA` | Off-White |
| **Foreground** | Default Text | `#252525` | Black-ish |
| **Strings** | String Literals | `#8E44AD` | Wisteria Purple |
| **Comments** | Comments & Docs | `#D95F89` | Muted Pink (No Italic) |
| **Current Line** | Caret Row Background | `#ECECEC` | Light Gray |
| **Warnings** | Warning Underlines | `#F39C12` | Orange |
| **Errors** | Error Underlines | `#C0392B` | Red |
| **Bolding** | Function/Types | N/A | `Font-Weight: Bold` |

## 3. Development Plan (TODO List)

### Phase 1: Project Initialization
- [ ] **Create Project**: Initialize a new IDE Plugin project using Gradle.
- [ ] **Configure `gradle.properties`**: Set `pluginVerifierIdeVersions` compatibility.
- [ ] **Configure `plugin.xml`**:
    - [ ] Set `<id>`, `<name>`, and `<vendor>`.
    - [ ] Add `<depends>com.intellij.modules.platform</depends>` for Rider/WebStorm support.
    - [ ] Define `<themeProvider>` extension.

### Phase 2: The UI Theme (The "Shell")
- [ ] **Create `boring.theme.json`**: Controls the IDE chrome (file trees, tabs, toolbars).
- [ ] **Set Minimalist UI**:
    - [ ] `ui.background`: `#FAFAFA`
    - [ ] `ui.foreground`: `#252525`
    - [ ] `ui.borders`: `#E0E0E0`
    - [ ] `ui.selection.background`: `#ECECEC`

### Phase 3: The Editor Scheme (The Code)
- [ ] **Create `boring.xml`**: Defines syntax highlighting.
- [ ] **Define Global Defaults**:
    - [ ] `<option name="TEXT">`: Foreground `#252525`, Background `#FAFAFA`.
    - [ ] `<option name="CARET_ROW_COLOR">`: `#ECECEC`.
    - [ ] `<option name="LINE_NUMBERS_COLOR">`: `#AAAAAA`.
- [ ] **Implement String Rule**:
    - [ ] `DEFAULT_STRING`: Foreground `#8E44AD`.
- [ ] **Implement Comment Rule**:
    - [ ] `DEFAULT_LINE_COMMENT`, `DEFAULT_BLOCK_COMMENT`, `DEFAULT_DOC_COMMENT`: Foreground `#D95F89`.
    - [ ] **Important**: Explicitly set `<option name="FONT_TYPE" value="0" />` (No Italic).
- [ ] **Implement Warning/Error Rule**:
    - [ ] `WARNING_ATTRIBUTES`: Error Stripe `#F39C12`, Effect Color `#F39C12`.
    - [ ] `ERRORS_ATTRIBUTES`: Error Stripe `#C0392B`, Effect Color `#C0392B`.

### Phase 4: The "Bold" & "No Italic" Logic
- [ ] **Enforce No Italics**:
    - [ ] Ensure no `fontType="2"` exists in the XML. Override language defaults where necessary.
- [ ] **Enforce Bold Types**:
    - [ ] `DEFAULT_CLASS_NAME`, `DEFAULT_INTERFACE_NAME`: Set `<option name="FONT_TYPE" value="1" />`.
- [ ] **Enforce Bold Functions**:
    - [ ] `DEFAULT_FUNCTION_DECLARATION`, `DEFAULT_METHOD_DECLARATION`: Set `<option name="FONT_TYPE" value="1" />`.
- [ ] **Verify Language Inheritance**:
    - [ ] Use `DEFAULT_...` keys to ensure cross-IDE compatibility (Java, C#, JS, etc).

### Phase 5: Verification & Build
- [ ] **Run Sandbox**: Execute Gradle `runIde`.
- [ ] **Create Test File**: Verify colors on a file containing classes, functions, strings, and comments.
- [ ] **Build Plugin**: Run Gradle `buildPlugin`.