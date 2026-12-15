"""Report exact new rate witnesses without confusing a successful replay with proof."""
from fractions import Fraction as F
import sys
from pathlib import Path
from check_selective_agent13 import parse

for path, sign, t, target in zip(sys.argv[1:], (1,-1), (10,11), (80,88)):
    lines=Path(path).read_text().splitlines()
    assert any(line == f"COMPLETE h>={target}" for line in lines), "incomplete run"
    p,d,c=parse(path)
    assert (p["n"],p["t"],p["sign"])==(17,t,sign)
    assert c
    h,r=(max if sign==1 else min)(c,key=lambda x:x[1])
    previous=F(153798,10000) if sign==1 else F(154073,10000)
    improved=sign*(r-previous**t)>0
    print("EXACT_RATE",sign,h,r,"IMPROVES_PREVIOUS",improved)
    print("DIRECT_LENGTHS",min(d),max(d),len(d))
print("REPLAY_COMPLETE_NOT_A_CLOSURE_ASSERTION")
