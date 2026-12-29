# Flutter Code Editor examples

This directory contains four runnable examples of the flutter_code_editor package.

## Run on Windows

From the repository root, run:
    .\scripts\run-example.ps1

The default launches the full CodeField example in Chrome. Flutter and Google Chrome must be installed.

Choose a different example:
    .\scripts\run-example.ps1 -Example minimal
    .\scripts\run-example.ps1 -Example themes
    .\scripts\run-example.ps1 -Example performance

To run on an attached Android device or emulator instead of Chrome:
    flutter devices
    .\scripts\run-example.ps1 -UseConnectedDevice

## Example entry points

| Example | Entry point | Demonstrates |
| --- | --- | --- |
| Minimal | lib/01.minimal/main.dart | Basic controller and text field |
| Code field | lib/02.code_field/main.dart | Gutter, folding, and autocompletion |
| Themes | lib/03.change_language_theme/main.dart | Dynamic language and theme selection |
| Performance | lib/04.performance/main.dart | Large-document performance |

The package source and automated tests live in the repository root.
