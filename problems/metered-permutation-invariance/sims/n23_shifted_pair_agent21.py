#!/usr/bin/env python3
"""Independent n23 configuration check and exact, informative rate diagnostics."""
from fractions import Fraction as F
import sys
from verify_shifted_adjacent_agent124 import census as backward
from chronocensus124 import census as direct
from verify_shifted_transport124 import read,transported,envelope

def main():
    if sys.argv[1]=="census":
        t,L=map(int,sys.argv[2:])
        assert (t,L) in [(10,12),(11,11)] and 23-L>t
        c=backward(23,t,L,4,2,8,2)
        d=direct(23,t,L,4,2,8,2,0)
        assert c==d,(c,d)
        print("INDEPENDENT CENSUS PASS",t,L,c)
        return
    assert sys.argv[1]=="compare"
    lp,l,lr=read(sys.argv[2]);up,u,ur=read(sys.argv[3])
    assert (lp["n"],up["n"],lp["t"],up["t"],lp["sign"],up["sign"])==(23,23,10,11,1,-1)
    la=transported(lp,l,lr);ua=transported(up,u,ur)
    assert la and ua
    bestl=max(la,key=lambda a:a[2]);bestu=min(ua,key=lambda a:a[2])
    print("best lower:",bestl[2],"seed",bestl[3],"chain",bestl[4])
    print("best upper:",bestu[2],"seed",bestu[3],"chain",bestu[4])
    print("exact rate difference:",bestl[2]-bestu[2])
    limit=max(len(l)-1,len(u)-1,150)
    for m in range(24,limit+1):
        a,b=envelope(m,l,la,1),envelope(m,u,ua,-1)
        if a is None or b is None or a<=b:
            print("first unseparated m:",m,"ratio",None if a is None or b is None else a/b)
            break
    else:
        print("strict finite envelope through",limit)
if __name__=="__main__":main()
