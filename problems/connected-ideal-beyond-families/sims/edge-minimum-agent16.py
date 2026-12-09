#!/usr/bin/env python3
from pathlib import Path
from runpy import run_path
verify = run_path(str(Path(__file__).with_name("independent-comparability-agent16.py")))["verify"]
# r=5, exact 10-edge bipartite extremizer
cycle = {tuple(sorted((i, (i+1)%6))) for i in range(6)}
verify(10, cycle | {(0,6),(0,7),(3,8),(3,9)}, 5)
# r=7, Agent68 theta (independent replay)
paths = [(0,2,3,1),(0,4,5,1),(0,6,7,8,9,1),(7,10)]
verify(11, {tuple(sorted(e)) for p in paths for e in zip(p,p[1:])}, 7)
