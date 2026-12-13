#!/usr/bin/env python3
"""Provisional exact census for the b=18 order-two weighted-join candidate.

The candidate transition cells are proposed numerically and then subjected to
the unchanged exact coronal/Schur-complement and convex-cover verifier.
A successful run is required before promotion into the main DATA table.
"""
from pathlib import Path
import runpy

base = Path(__file__).with_name("phase-two-block-agent128.py")
ns = runpy.run_path(str(base), run_name="phase_two_candidate")
ns["DATA"][18] = ([15, 14, 13, 12], [(3072, 3073), (9355, 9356), (24562, 24563)])
ns["Census"](18).run()
