#!/usr/bin/env python3
"""Independent necessary-clause check for the 15 unrestricted repair CNFs."""
from itertools import product,combinations
from pathlib import Path
import sys
from w6_delete_repair_agent112 import W7,W8
def verify(stem):
    info=Path(stem+'.witness').read_text().splitlines(); n,rm,fm,mode=info[0].split()
    n,rm,fm=map(int,(n,rm,fm)); assert mode=='u' and n in (7,8)
    Q=set(range(8)); J=set(range(6)); original=W7 if n==7 else W8
    removed={i for i in range(n) if rm>>i&1}; keep=[i for i in range(n) if i not in removed]
    assert len(keep)==6; free={i for i in J if fm>>i&1}; fixed=J-free
    assert free=={i for i,j in enumerate(keep) if (j-1)%n in removed or (j+1)%n in removed}
    assert len(free)==2 and len(removed)==n-6
    if n==8:assert any((j+1)%n in removed for j in removed)
    for i in fixed:
        row=original[keep[i]];assert len(row)==49
        for a,b in product(range(1,8),repeat=2):assert int(row[7*(a-1)+b-1]) in set(range(1,8))-{a,b}
    def var(h,i,a,b,c):return 1+c+8*b+64*a+512*i+3072*h
    def canon(xs):return tuple(sorted(set(xs)))
    expected=set()
    for h in Q:
        for i in free:
            for a,b in product(Q-{h},repeat=2):
                choices=[var(h,i,a,b,c) for c in Q-{h,a,b}]
                expected.add(canon(choices));expected.update(canon((-x,-y)) for x,y in combinations(choices,2))
    ndomain=len(expected)
    for line in info[1:]:
        h,k,*w=map(int,line.split()); assert h in Q and k in Q and h<k and len(w)==6
        assert all(w[i] in Q-{h,k} and w[i]!=w[(i+1)%6] for i in J)
        for i,t in product(fixed,(h,k)):
            a,b=w[i-1]^t,w[(i+1)%6]^t
            assert int(original[keep[i]][7*(a-1)+b-1])^t !=w[i]
        clause=canon(var(t,i,w[i-1],w[(i+1)%6],w[i]) for i,t in product(free,(h,k)))
        assert len(clause)==4 and clause not in expected;expected.add(clause)
    lines=Path(stem+'.cnf').read_text().splitlines();_,typ,nv,nc=lines[0].split();assert typ=='cnf'
    actual=set()
    for line in lines[1:]:
        *c,z=map(int,line.split());assert z==0 and 0 not in c and c==sorted(set(c));actual.add(tuple(c))
    assert len(actual)==len(lines)-1==int(nc)==len(expected) and actual==expected
    assert int(nv)==max(abs(x) for c in actual for x in c)
    print(stem,ndomain,len(info)-1,len(actual),'verified necessary clauses')
if __name__=='__main__':
    for p in sys.argv[1:]:verify(p)
