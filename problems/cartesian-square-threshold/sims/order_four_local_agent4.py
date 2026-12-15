#!/usr/bin/env python3
"""Exhaustive local color checks for normal order-four templates.
Analytic proof in ../im-results/normal-order-four-agent4.md.
No SAT, floating-point, or unverified pruning.
"""
from itertools import product

def good(f, m):
    # All forward lifts of one order-four shift: (1,i), i mod m.
    # Repeated shifts are included, even when group points coincide.
    for a,b in product(range(4),range(m)):
        c = f[a*m+b]
        matches = [i for i in range(m) if f[((a+1)%4)*m+(b+i)%m]==c]
        for i,j in product(matches,repeat=2):
            if f[((a+2)%4)*m+(b+i+j)%m]==c:
                return False
    return True

def check_grid(m):
    count=0
    for mask in range(1<<(4*m)):
        f=[(mask>>i)&1 for i in range(4*m)]
        if not good(f,m): continue
        count+=1
        if m==2:
            for a in range(4):
                assert (f[2*a]^f[2*a+1]) == (f[2*((a+1)%4)]^f[2*((a+1)%4)+1])
        elif m==4:
            for a,b in product(range(4),range(4)):
                assert f[a*4+b]==f[a*4+(b+2)%4]
    print(f"C4 x C{m}: exhaustive {1<<(4*m)} arrays, {count} admissible; local rigidity PASS")
    assert count>0

def check_sharp():
    f=[0,0,1,1]
    for g,s,t in product(range(4),range(1,4),range(1,4)):
        assert len({f[g],f[(g+s)%4],f[(g+t)%4],f[(g+s+t)%4]})>1
    print("C4 complete shift set: 36 rectangles PASS")

if __name__=="__main__":
    check_grid(2)
    check_grid(4)
    check_sharp()
