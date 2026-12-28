# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- A parse format system allowing text files to be combined without fully overriding them.
- A function for reloading the modding system.
- A sample project.

### Fixed

- Unmodified script files now load properly for embedded filesystems.

### Removed

- `getModVersion()`. You can already get the mod version by using `getMod()`.
- `HeapsModule` class as it was basically pointless.

## [1.0.0] - 2026-11-18

Initial release.