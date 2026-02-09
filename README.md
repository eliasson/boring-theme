# Boring Theme

My personal theme using minimal colouring, focus on high readability and strong contrast.

## Building from Source

This project does not use Gradle. It uses a simple `Makefile` to package the theme resources into a JAR file.

### Prerequisites
- `make`
- `jar` (usually part of JDK/JRE)

### Build Command
Run the following in the project root:

```bash
make
```

This will create `build/BoringTheme.jar`.

### Installation
1. Open your JetBrains IDE (IntelliJ, Rider, WebStorm, etc.).
2. Go to **Settings** -> **Plugins**.
3. Click the **Gear Icon** (⚙️) -> **Install Plugin from Disk...**.
4. Select the generated `build/BoringTheme.jar`.
