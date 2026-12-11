#!/usr/bin/env python3
"""Replay the affine least-counterexample terminal cover.
Usage:
 python composite-affine-overlap9.py large
 python composite-affine-overlap9.py finite 323
The finite 323 run intentionally reports the two unresolved cardinality profiles.
"""
import hashlib,sys
from pathlib import Path
mode=sys.argv.pop(1)
if mode=="large":
    name="composite-mixed-terminal37.py"
    sha="f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b"
    old="T=s*D//(17*B)"
    new="T=(4*Q0-17)*s*D//(68*Q0*B)"
    assert len(sys.argv)==1
    sys.argv += ["1000","17","0","42","3"]
elif mode=="finite":
    name="composite-mixed-terminal-finite37.py"
    sha="3ed703225bddbfe0637747ecaacc3f93768cab60"
    old="ceildiv(s*D,17*B)"
    new="(4*D-17)*s//(68*B)+1"
    assert len(sys.argv)==2
else: raise ValueError(mode)
data=Path(__file__).with_name(name).read_bytes()
assert hashlib.sha1(("blob %d\0"%len(data)).encode()+data).hexdigest()==sha
source=data.decode()
assert source.count(old)==1
exec(compile(source.replace(old,new),name,"exec"),{"__name__":"__main__","__file__":__file__})
