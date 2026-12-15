#!/usr/bin/env python3
"""Independent entry point for the exact order-26 Farkas/profile replay."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
required = (
    "order27_high_agent30.py",
    "verify26_final_agent75.py",
    "order26_final_farkas_agent75.b64",
)
for name in required:
    assert (HERE / name).is_file(), f"missing pinned audit dependency: {name}"
runpy.run_path(str(HERE / "verify26_final_agent75.py"), run_name="__main__")
