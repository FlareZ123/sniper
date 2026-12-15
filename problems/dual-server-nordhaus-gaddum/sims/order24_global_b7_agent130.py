#!/usr/bin/env python3
"""Actual n23/24 b7 global triple-common closure, A130.
Exact canonical reduction and independent finite support checks; no optimizer.
Graph proof: ../im-results/order24-global-b7-agent130.md.
"""
from itertools import combinations
import stratified_frontier_agent1 as B
import intersection_spectrum_agent23 as U
import residual_witness_agent23 as E
from colored_domination_frontier import global_pair_lower,global_degree_lower,global_reference
from scan_order27_agent30 import scan

def global_rows(n,b,A,t):
    s=max(global_pair_lower(n,b,A),t-2)
    rows=[]
    for l in range(s,n-1):
        if B.paircase(n,0,0,l,A):break
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if U.interleave(n,b,(d0,l),A,t) is not None or U.monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            if E.spectrum(n,b,t,A,(d,l)):continue
            rows.append((d,l))
        E.clear()
    return rows

def check_rows():
    for n in (23,24):
        r=global_rows(n,7,9,4)
        assert r==[(5,2),(6,2)]+([(8,3)] if n==24 else []),r
        for t in range(5,8):
            assert B.gb3(n,0,t,7,9) or B.gb3(n-t,t,7-t,7-t,9),(n,t)
        print("PASS actual global rows",n,r,flush=True)
        for d in (5,6):
            assert all(U.cost(n,7,4,(d,2),2,1,0,y)<=6 for y in range(14))
            x=13;trace=[x]
            for s in range(1,7):
                x=U.advance(n-2-s,x,7,2,s,(d,2),4)
                trace.append(x)
            assert trace==[13,9,6,4,2,1,0],(n,d,trace)
        z=scan(n,9,8)
        assert "closed" in z or all("closed" in x for x in z["branches"]),z
        print("PASS excludes b>=9",n,flush=True)

def mask(c):return sum(1<<i for i in c)
T=255
LINES=[mask(c) for c in combinations(range(8),3)]
SPLITS=[mask(c) for c in combinations(range(8),4) if 0 in c]
def mono(a,b,universe=T):return not (a&b) or not (a&(universe^b))
def extend(i,L):
    if len(L)==7:
        yield tuple(L)
        return
    for j in range(i,len(LINES)):
        a=LINES[j]
        if all((a&b).bit_count()==1 for b in L):yield from extend(j+1,L+[a])

def check_support():
    assert len(SPLITS)==35
    assert all(sum(mono(a,b) for b in SPLITS)==5 for a in LINES)
    assert all(sum(mono(a,x) and mono(b,x) for x in SPLITS)==(1 if (a&b).bit_count()==2 else 0)
               for a,b in combinations(LINES,2) if a&b)
    nf=0;ne=0
    for L in extend(0,[]):
        nf+=1;V=0
        for a in L:V|=a
        assert V.bit_count()==7
        assert all(sum(mono(a,b) for a in L)==1 for b in SPLITS)
        for a in LINES:
            if a not in L:assert sum((a&b).bit_count()==2 for b in L)<5
        Ss=[b for b in LINES if b&V==b]
        assert len(Ss)==35
        assert all(sum(mono(a,b,V) for a in L)==1 for b in Ss)
        for e in range(1,256):
            if e.bit_count()<3:continue
            ne+=1
            assert (e&V).bit_count()>=2
            assert any(not mono(e&V,b,V) for b in Ss)
    assert nf==240 and ne==52560
    print("PASS linear seven-line families",nf,"extra traces",ne,flush=True)

if __name__=="__main__":
    check_support()
    check_rows()
