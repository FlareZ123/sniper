#!/usr/bin/env python3
"""Check all available exact n=20 signed traces. No empirical extrapolation."""
import pathlib
import sys
from fractions import Fraction
from verify_shifted_transport124 import read, transported, envelope

def compare(lo, hi):
    lp,l,lr=lo; up,u,ur=hi
    assert (lp['n'],lp['t'],lp['sign'])==(20,10,1)
    assert (up['n'],up['t'],up['sign'])==(20,11,-1)
    la=transported(lp,l,lr); ua=transported(up,u,ur)
    print("Boards", lp, up, flush=True)
    print("Best certified rates:",max((a[2] for a in la),default=None),
          min((a[2] for a in ua),default=None),flush=True)
    H=max([len(l)-1,len(u)-1]+[a[0] for a in la+ua])
    finite=[]
    for m in range(24,H+1):
        for a in la:
            for b in ua:
                if max(a[0],b[0])<=m and a[2]>=b[2] and a[1]*a[2]**(m-a[0])>b[1]*b[2]**(m-b[0]):
                    ratio=a[1]*a[2]**(m-a[0])/(b[1]*b[2]**(m-b[0]))
                    print("PASS n=20 all m, strict m>=12; prefix m=12..23 by A34, finite",finite,
                          "permanent from",m,"ratio",ratio,"seeds",a,b,flush=True)
                    return True
        x=envelope(m,l,la,1);y=envelope(m,u,ua,-1)
        if x is None or y is None or x<=y:
            print("INCONCLUSIVE finite m",m,"ratio",None if x is None or y is None else float(x/y),flush=True)
            return False
        finite.append((m,x/y))
    print("INCONCLUSIVE: no permanent separation",flush=True)
    return False

def main(directory):
    sides={1:[],-1:[]}
    for path in sorted(pathlib.Path(directory).rglob("*.log")):
        try:
            t=read(path)
            assert t[0]['n']==20 and t[0]['t'] in (10,11)
            sides[t[0]['sign']].append(t)
        except (ValueError,AssertionError,KeyError,IndexError) as e:
            print("Invalid/incomplete trace",path,repr(e),flush=True)
    success=False
    for lo in sides[1]:
        for hi in sides[-1]:
            success=compare(lo,hi) or success
    return 0 if success else 2

if __name__=="__main__":
    raise SystemExit(main(sys.argv[1]))
