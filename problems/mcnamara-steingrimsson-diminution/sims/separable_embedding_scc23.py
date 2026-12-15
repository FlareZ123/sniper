#!/usr/bin/env python3
"""Exact diagnostic of the mixed-embedding SCC theorem for separable tops.
All embeddings are explicit; the mathematical theorem does not require enumeration.
"""
from itertools import combinations
from collections import defaultdict, Counter
from functools import lru_cache
import argparse, time
from separable_obstruction_dp23 import standard, sep, cuts, down, literal_duplicate_bottoms

def mixed_components(p,t,E,F):
    D=[i for i in range(len(p)) if E[i]!=F[i]]
    h=len(D);R=[1<<i for i in range(h)]
    # forbidden choice E_i, F_j forces bit j => bit i.
    def valid(i,j,x,y):
        return x<y and ((t[x]<t[y])==(p[i]<p[j]))
    for a,b in combinations(range(h),2):
        i,j=D[a],D[b]
        if not valid(i,j,E[i],F[j]):R[b]|=1<<a
        if not valid(i,j,F[i],E[j]):R[a]|=1<<b
    for k in range(h):
        for i in range(h):
            if R[i]>>k&1:R[i]|=R[k]
    rem=(1<<h)-1;out=[]
    # Choose a sink among remaining implication SCCs. Its requirements
    # outside the SCC have already been switched.
    while rem:
        for a in range(h):
            if not rem>>a&1:continue
            C=sum(1<<b for b in range(h) if R[a]>>b&1 and R[b]>>a&1)
            if R[a]&rem==C:
                out.append(tuple(D[b] for b in range(h) if C>>b&1));rem^=C;break
        else:raise AssertionError('no sink SCC')
    return out

def inspect_pair(p,t,E,F):
    X=list(E);hist=Counter();large=False
    for C in mixed_components(p,t,E,F):
        k=len(C);hist[k]+=1
        assert C==tuple(range(C[0],C[0]+k)),(p,t,E,F,C,'not positional interval')
        vals=[p[i] for i in C]
        assert max(vals)-min(vals)+1==k,(p,t,E,F,C,'not value interval')
        O=[X[i] for i in C];N=[F[i] for i in C]
        assert not set(O)&set(N),(p,t,E,F,C,'copies overlap')
        U=sorted(set(X)|set(N))
        P=standard(tuple(t[i] for i in U))
        inds=[i for i,u in enumerate(U) if u in set(O+N)]
        assert inds==list(range(inds[0],inds[0]+2*k)),(p,t,E,F,C,'copies not adjacent')
        V=P[inds[0]:inds[0]+2*k]
        assert max(V)-min(V)+1==2*k,(p,t,E,F,C,'copies not value interval')
        A,B=V[:k],V[k:];pi=standard(A)
        assert pi==standard(B)==standard(tuple(p[i] for i in C)),(p,t,E,F,C,'copy shape')
        sign=1 if max(A)<min(B) else -1 if max(B)<min(A) else 0
        assert sign and len(cuts(pi,sign))==2,(p,t,E,F,C,'copy decomposable')
        if k>=3:
            large=True
            assert p in literal_duplicate_bottoms(P),(p,t,E,F,C,'missing witness')
        for i in C:X[i]=F[i]
        assert all(X[i]<X[i+1] for i in range(len(X)-1)) and standard(tuple(t[i] for i in X))==p,(p,t,E,F,C,'bad mixed embedding')
    assert tuple(X)==F
    return large,hist

@lru_cache(None)
def bottom_bad(t):
    return frozenset(q for u in down(t) for q in literal_duplicate_bottoms(u))

def check(lo,hi):
    grand=0;counts=Counter();start=time.monotonic()
    for n in range(lo,hi+1):
        pairs=badcount=0
        for t in sep(n):
            groups=defaultdict(list)
            for k in range(n+1):
                for E in combinations(range(n),k):groups[standard(tuple(t[i] for i in E))].append(E)
            marked=set()
            for p,es in groups.items():
                for E,F in combinations(es,2):
                    large,h=inspect_pair(p,t,E,F)
                    pairs+=1;counts.update(h)
                    if large:marked.add(p);badcount+=1
            assert marked==bottom_bad(t),(t,marked,bottom_bad(t))
        grand+=pairs
        print(f'n={n} tops={len(sep(n))} pairs={pairs} large_scc_pairs={badcount} cumulative={grand} sizes={dict(sorted(counts.items()))} elapsed={time.monotonic()-start:.3f}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=1);ap.add_argument('--hi',type=int,default=7)
    a=ap.parse_args();check(a.lo,a.hi)
