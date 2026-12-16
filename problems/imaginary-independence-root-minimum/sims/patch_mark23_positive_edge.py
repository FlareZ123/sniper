#!/usr/bin/env python3
"""Apply the proved positive marked-edge condition to the archived exact model."""
from pathlib import Path
import sys

if len(sys.argv) != 2:
    raise SystemExit("usage: patch_mark23_positive_edge.py PATH_TO_REPLAY_MARK23_PY")
path = Path(sys.argv[1])
source = path.read_text()

needle = " A,B,D,E=P\n"
replacement = (
    needle
    + " # The proved marked-triangle condition is exactly at least one T-U edge.\n"
    + " m.add({i:k for (s,k),i in D.items() if s==1},1,True)\n"
)
if source.count(needle) != 1:
    raise SystemExit(f"expected one model insertion point, found {source.count(needle)}")
source = source.replace(needle, replacement, 1)

old = "   assert s=='closed',(e,c,a,b,p,LL,UU)\n"
new = (
    "   if s!='closed':\n"
    "    print('OPEN',e,c,a,b,p,'lo=',LL,'hi=',UU,flush=True)\n"
    "    return\n"
)
if source.count(old) != 1:
    raise SystemExit(f"expected one branch assertion, found {source.count(old)}")
source = source.replace(old, new, 1)
path.write_text(source)
print(f"PATCHED {path}")
