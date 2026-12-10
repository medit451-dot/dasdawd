# MyVisuals

## Setup

For setup instructions, please see the [Fabric Documentation page](https://docs.fabricmc.net/develop/getting-started/creating-a-project#setting-up) related to the IDE that you are using.

## Building

- **JDK 25 or newer is required to build** (Fabric Loom requires it). The finished mod still runs on Minecraft 1.21.11's Java 21.
- **Windows:** install a JDK 25 (e.g. [Temurin 25](https://adoptium.net/temurin/releases) — pick "version 25" in the list, and tick **Set JAVA_HOME** in the installer), then double-click `buildmod.bat`.
- **Any OS:** run `./gradlew build` (`gradlew.bat build` on Windows). The JAR appears in `build/libs/`.
- A pre-built JAR may be available in the [`dist/`](dist/) folder — no build needed just to use the mod.

## License

This template is available under the CC0 license. Feel free to learn from it and incorporate it in your own projects.
