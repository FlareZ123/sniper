#!/usr/bin/env python3
"""Deterministic optional extension of the rank-recovery adapter."""
from pathlib import Path
import sys
src,dst,mode=sys.argv[1:]
assert mode in ('orbit','full')
s=Path(src).read_text()
needle='    add_rank_rows(S,lin,r,q,e,orb,omega,shape_lam)\n'
assert s.count(needle)==1
module,func=('golden_orbit_exchange_agent93','add_orbit_exchange_rows') if mode=='orbit' else ('golden_joint_exchange_agent93','add_exchange_rows')
s=s.replace(needle,needle+f'    from {module} import {func}\n    {func}(S,lin,r,q,e,orb,omega,shape_lam)\n')
Path(dst).write_text(s)
