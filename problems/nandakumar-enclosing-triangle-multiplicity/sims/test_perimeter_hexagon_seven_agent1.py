#!/usr/bin/env python3
"""Pin and execute the exact rational-interval construction certificate."""
from pathlib import Path
import subprocess

source = Path("problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_hexagon_seven_agent148.py")
expected = "b71e96c8ef5edbb0731b14918648e7095cef3b44"
actual = subprocess.check_output(["git", "hash-object", str(source)], text=True).strip()
assert actual == expected, f"source blob changed: {actual}"
subprocess.run(["python3", str(source)], check=True)
