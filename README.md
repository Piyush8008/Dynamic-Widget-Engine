# Dynamic Widget Rendering Engine (Flutter)

## Overview

This project is a mini **schema-driven rendering engine** built with Flutter.

The app renders an entire screen from **JSON definitions only**.  
There is no hardcoded layout for the page contents – all components are created at runtime from the JSON schema.

Supported components:

- `banner` – image banner with configurable height, padding, and border radius.
- `carousel` – image carousel with optional autoplay.
- `grid` – image grid with configurable columns, spacing, and padding.
- `video` – video player with autoplay & loop flags.
- `text` – text block with configurable value, size, weight, alignment, and padding.

---

## JSON Format

Top-level structure:

```json
{
  "page": {
    "components": [
      { /* component 1 */ },
      { /* component 2 */ }
    ]
  }
}
