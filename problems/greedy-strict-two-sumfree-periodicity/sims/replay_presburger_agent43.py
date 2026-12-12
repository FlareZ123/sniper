#!/usr/bin/env python3
"""Replay the exact A60 certificate scripts with the correct libisl ABI.

The pinned A60 core declares isl_set_is_equal with one pointer argument,
but the C signature has TWO isl_set pointers. With ctypes, the untyped
second Python integer can be converted as a C int and truncate the pointer.
This wrapper changes only the ctypes signature, not any set, domain, map,
proof check, or witness table. Run one case per Python process.
"""
import ctypes
import runpy
import sys
from pathlib import Path
import block_certificate_core_agent60 as core

SCRIPTS = {
    "periodicity_sectors_agent60.py",
    "remaining_sectors_agent60.py",
    "odd_center_agent60.py",
    "small_seeds_agent60.py",
}
if len(sys.argv) != 2 or sys.argv[1] not in SCRIPTS:
    raise SystemExit("usage: replay_presburger_agent43.py <pinned A60 script>")
name = sys.argv[1]
core.lib.isl_set_is_equal.argtypes = [ctypes.c_void_p, ctypes.c_void_p]
script = Path(__file__).with_name(name)
sys.argv = [str(script)]
runpy.run_path(str(script), run_name="__main__")
