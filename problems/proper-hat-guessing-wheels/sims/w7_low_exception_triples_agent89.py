#!/usr/bin/env python3
"""Orbit-complete next frontier: (0,2,2) and (1,1,2) triple patterns on W7.
Only analytically undecided rotation/hub-label orbits are sent to SAT.
"""
import argparse
import itertools as it
from pathlib import Path
from w7_triple_patterns_agent89 import make, verify
N=7
def bit(x,i): return (x>>(i%N))&1
def independent(x):
    return not any(bit(x,i) and bit(x,i+1) for i in range(N))
def run3(x):
    return any(bit(x,i) and bit(x,i+1) and bit(x,i+2) for i in range(N))
def adjacent(x): return x.bit_count()==2 and not independent(x)
def following(x):
    return next(i for i in range(N) if bit(x,i-1) and bit(x,i-2) and not bit(x,i))
def avoid(p,q,j):
    return not bit(p,j) and (independent(p|q) or
        (adjacent(p|q) and following(p|q)==j and not(bit(p,j-2) and bit(q,j-2))))
def forbidden(p,q,r):
    for a,b,c in ((p,q,r),(q,p,r),(r,p,q)):
        if independent(a|b) and independent(a|c) and not run3(b|c): return True
        if adjacent(b|c):
            j=following(b|c)
            if avoid(b,a,j) and avoid(c,a,j): return True
        if independent(b|c):
            for j in range(N):
                if not bit(b|c,j) and avoid(b,a,j) and avoid(c,a,j): return True
    return False
def sort(t): return tuple(sorted(t,key=lambda x:(x.bit_count(),x)))
def rot(x,r): return ((x<<r)|(x>>(N-r)))&((1<<N)-1)
def canon(t): return min(sort(tuple(rot(x,r) for x in t)) for r in range(N))
def name(t): return '-'.join(f'{x:03d}' for x in t)
def patterns(sizes):
    S=[[x for x in range(1<<N) if x.bit_count()==s] for s in sizes]
    return sorted({canon(t) for t in it.product(*S)})
def cases():
    P=patterns((0,2,2)); Q=patterns((1,1,2))
    assert len(P)==33 and len(Q)==84
    P=[t for t in P if not forbidden(*t)]
    Q=[t for t in Q if not forbidden(*t)]
    assert len(P)==20 and len(Q)==56
    return P+Q
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--list',action='store_true')
    p.add_argument('case',nargs='?')
    p.add_argument('cnf',nargs='?')
    p.add_argument('--verify',nargs=2)
    a=p.parse_args()
    C=cases()
    if a.list:
        for t in C: print(name(t))
        return
    t=next(t for t in C if name(t)==a.case)
    E=tuple({i for i in range(N) if bit(x,i)} for x in t)
    f=make(E)
    if a.cnf: f.write(a.cnf)
    print(a.case,[sorted(e) for e in E],len(f.ids),len(f.clauses))
    if a.verify: verify(f,E,*a.verify)
if __name__=='__main__': main()
