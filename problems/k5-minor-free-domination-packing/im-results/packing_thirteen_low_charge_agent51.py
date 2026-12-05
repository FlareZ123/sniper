#!/usr/bin/env python3
"""Replay ordinary low-charge exclusions at packing thirteen.
Derive a conservative extension of Agent52's pinned exact face/rotation DP.
Only the leaves-only and S-plus-leaves coordinates are used.
"""
from pathlib import Path
import hashlib

BASE = Path(__file__).with_name("packing_twelve_bad_face_ports_agent52.py")
raw = BASE.read_bytes()
sha = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
assert sha == "7a64b004e4448899f2e45a7bd788a7b3ccf6a2cd", sha
s = raw.decode()

def change(old, new):
    global s
    assert s.count(old) == 1, old
    s = s.replace(old, new)

change("assert (D,h,q) in ((9,9,6),(10,10,7),(10,10,8)) and usefaces",
       "assert 7<=D<=10 and h<=D and usefaces")
change("len(nb[v])<4", "len(nb[v])<5")
change("len(nb[a])<4 and len(nb[b])<4", "len(nb[a])<5 and len(nb[b])<5")
change("max(val if B==2*(q-ch) else val[:3])", "max(val[:2])")
change("if score<=1920:", "if score<=2080:")
ns = {"__name__":"packing_thirteen_derived"}
exec(compile(s, str(BASE), "exec"), ns)

EXPECTED = {
    (8,8,2):(66,2460,0),
    (8,8,3):(525,2150,0),
    (9,8,2):(153,2560,0),
    (9,8,3):(2007,2210,0),
    (9,9,3):(512,2510,0),
    (9,9,4):(3149,2160,0),
    (10,9,3):(1309,2570,0),
    (10,9,4):(11878,2190,0),
    (10,10,4):(2078,2520,0),
    (10,10,5):(10450,2210,0),
}
if __name__ == "__main__":
    import sys
    cases = [tuple(map(int, sys.argv[1:4]))] if len(sys.argv)>1 else list(EXPECTED)
    for case in cases:
        got = ns["run"](*case)
        assert got == EXPECTED[case], (case, got)
    print("PASS: conservative packing-thirteen exclusions")
