#!/usr/bin/env python3
from itertools import product
from importlib.machinery import SourceFileLoader
from pathlib import Path
count=SourceFileLoader('orbit',str(Path(__file__).with_name('check-orbit-quotient-agent80.py'))).load_module().count

def canon(p,A,B,C):
    return min((tuple(sorted(min((u*x)%p,(-u*x)%p) for x in a)),tuple(sorted(min((u*x)%p,(-u*x)%p) for x in b)),tuple(sorted((sgn*u*x+t)%p for x in C))) for a,b,sgn in [(A,B,1),(B,A,-1)] for u in range(1,p) for t in range(p))

def powerset(s):
    return [tuple(x for i,x in enumerate(s) if (m>>i)&1) for m in range(1<<len(s))]

for p,expected in [(3,(10,4,2,2)),(5,(96,12,9,3)),(7,(1422,48,41,7))]:
    seen=set();raw=small=above=below=0
    for A,B,C in product(powerset(range(1,(p+1)//2)),powerset(range(1,(p+1)//2)),powerset(range(p))):
        L=len(A)+len(B);c=len(C)
        if c==0 or (pow(2,L,p)*(pow(2,c-1,p)-1)-c)%p:continue
        raw+=1;sig=canon(p,A,B,C)
        if sig in seen:continue
        seen.add(sig);A,B,C=sig
        E=sorted({tuple(sorted((i,(i+d)%p))) for i in range(p) for d in A}|{tuple(sorted((p+i,p+(i+d)%p))) for i in range(p) for d in B}|{(i,p+(i+d)%p) for i in range(p) for d in C})
        ct=count(2*p,E);target=2**(len(E)-1)
        assert ct!=target,(p,A,B,C)
        above+=ct>target;below+=ct<target;small+=1
    assert (raw,small,above,below)==expected
    print('p',p,'raw congruence survivors',raw,'canonical',small,'above',above,'below',below)
