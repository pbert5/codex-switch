#!/usr/bin/env python3
"""Compatibility launcher for the codex-switch CLI."""

from __future__ import annotations

import sys

from codex_switch.cli import main


if __name__ == "__main__":
    sys.exit(main())
