#!/usr/bin/env python3
"""Integer-only replay of radius-six missing-point branch/dual certificate."""
from itertools import product, permutations
from collections import defaultdict, Counter
from pathlib import Path
import sys

def diamond(w,R):
    if w==0:
        yield ();return
    for a in range(-R,R+1):
        for b in diamond(w-1,R-abs(a)):yield (a,)+b

def constraints(N,R,pts):
    starts=range(1-R,R-N+2);mask={};zero=pts.index((0,0,0))
    for i,j in permutations(range(3),2):
        for a,b in product(starts,repeat=2):
            mask[i,j,a,b]=sum(1<<p for p,x in enumerate(pts) if x[i]<a and x[j]>=b+N-1)
    clauses=set()
    for a in product(starts,repeat=3):
        opts=set(mask[i,j,a[i],a[j]] for i,j in permutations(range(3),2))
        if 0 in opts:continue
        opts={s for s in opts if not(s>>zero&1)};assert opts
        opts={s for s in opts if not any(t!=s and t&s==t for t in opts)}
        clauses.add(tuple(sorted(opts)))
    clauses=sorted(clauses,key=lambda c:(len(c),sum(s.bit_count() for s in c),c))
    reduced=[]
    for C in clauses:
        if any(all(any(t&s==t for t in C) for s in D) for D in reduced):continue
        reduced.append(C)
    return reduced

def propagate(cs,F,P):
    while True:
        old=F
        for c in cs:
            if any(s&~F==0 for s in c):continue
            d=[s&~F for s in c if not s&P]
            assert d
            common=d[0]
            for s in d[1:]:common&=s
            F|=common
        assert not F&P
        if old==F:return F

def verify(path):
    R,N,A,K=6,3,-1,138
    pts=list(diamond(3,R));assert pts==sorted(pts) and len(pts)==377
    cs=constraints(N,R,pts);assert len(cs)==286
    F0=sum(1<<i for i,x in enumerate(pts) if x[0]<A and x[1]>=A+N-1)
    P0=1<<pts.index((0,0,0));assert F0.bit_count()==30
    leaves=Path(path).read_text().strip().split('\n\n');assert len(leaves)==2
    stats=Counter()
    for leaf,(F,P) in zip(leaves,[(F0|(1<<34),P0),(F0,P0|(1<<34))]):
        F=propagate(cs,F,P);assert F.bit_count()==31
        total=defaultdict(int);lower=0;seen=set()
        for row in leaf.splitlines():
            k,lam,*ids=map(int,row.split())
            assert 0<=k<len(cs) and k not in seen;seen.add(k);assert lam>0
            d={i if i>=0 else -i-1:2 if i>=0 else 1 for i in ids}
            assert len(d)==len(ids)
            for i,mu in d.items():
                assert 0<=i<len(pts) and not((F|P)>>i&1)
                total[i]+=mu
            admissible=[s for s in cs[k] if not s&P];assert admissible
            for s in admissible:
                assert sum(mu for i,mu in d.items() if s>>i&1)>=lam
                stats['option_tests']+=1
            lower+=lam
        assert all(v<=2 for v in total.values())
        assert 2*F.bit_count()+lower==275>2*(K-1)
        stats['dual_rows']+=len(seen);stats['leaves']+=1
    attained=sum(1-N<=x[0]-x[1]<=N for x in pts)
    assert attained==len(pts)-K==239
    assert stats=={'option_tests':863,'dual_rows':190,'leaves':2}
    print('PASS radius six:',len(pts),'points,',len(cs),'clauses, exact maximum',attained,dict(stats))
if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('near_full_rank_w3_n3_r6_agent8.txt'))
