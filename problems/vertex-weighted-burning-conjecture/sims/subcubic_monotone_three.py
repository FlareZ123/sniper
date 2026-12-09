#!/usr/bin/env python3
"""Finite certificate for all monotone 0,1,2 covers of subcubic trees.
Uses exact bounded integer arithmetic (NumPy int16 for min-plus arrays).
Requires subcubic_three_radius.py in the same directory.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, product
import numpy as np
import subcubic_three_radius as S

# A single partition works simultaneously for the capacities 4 and 9.
R = S.RETAIN | {((), (((),), ((),))), ((), ((), (((),), ((),))))}
G = set([()] + [(t,) for t in R] + [tuple(sorted((t,u)))
        for t,u in combinations_with_replacement(sorted(R),2)]) - R
assert len(R)==15 and len(G)==121
assert max(map(S.size,R))==10 and max(map(S.size,G))==21
ZERO=((0,0,0),)

def worst(ps):
    out=sorted(P for P in ps if not any(P!=Q and S.dominates(P,Q) for Q in ps))
    assert all(any(S.dominates(P,Q) for Q in out) for P in ps)
    return out

def pure(m):
    def menu(t):
        P=S.whole(t)
        return P if m==9 else tuple(p for p in P if p[2]==0)
    by=defaultdict(set)
    for t in G:
        q,r=divmod(S.size(t),m)
        by[r].add(tuple(tuple(x-q if i<2 or m==9 else x for i,x in enumerate(p))
                        for p in menu(t)))
    H=[]
    for r,ps in sorted(by.items()):
        if r==0:
            assert all(any(max(p)<=0 for p in P) for P in ps)
        else:
            H.extend((r,P) for P in worst(ps))
    residual=sorted({(S.size(t),menu(t)) for t in R}|{(0,ZERO)})
    counts=Counter(); bundles=Counter()
    def fits(P,Q,W):
        return any(a+x<=W and b+y<=W and c+z<=(W if m==9 else 0)
                   for a,b,c in P for x,y,z in Q)
    def walk(i,M,s,d,P):
        counts[d]+=1
        assert d<m
        for n,Q in residual:
            assert fits(P,Q,(s+n+m-1)//m),('pure remainder',m,i,M,s,n)
        for j in range(i,len(H)):
            r,Q=H[j]; rot=((M<<r)|(M>>(m-r)))&((1<<m)-1)
            if rot&1:
                if (s+r)%m==0:
                    bundles[d+1]+=1
                    assert fits(P,Q,(s+r)//m),('pure bundle',m,i,j,M,s)
            else:
                walk(j,M|rot,s+r,d+1,S.plus(P,Q))
    walk(0,1,0,0,ZERO)
    expect={4:(7,41,47),9:(19,4554,3448)}[m]
    result=(len(H),sum(counts.values()),sum(bundles.values()))
    assert result==expect,(m,result)
    print('pure',m,': hard types, remainders, bundles',result,flush=True)

def common(ps):
    # Intersection of upward-closed profile sets; all actual menus dominate it.
    P=ZERO
    for Q in sorted(ps):
        P=S.pareto(tuple(max(a,b) for a,b in zip(p,q)) for p in P for q in Q)
    return P

def append(dp,P):
    # dp[b,c] = least number of radius-zero balls with <=b,<=c other balls.
    # Sentinel 999 cannot enter a feasible solution. All sums < 1300.
    z=np.full_like(dp,999)
    W,y=dp.shape[0]-1,dp.shape[1]-1
    for a,b,c in P:
        if b<=W and c<=y:
            sl=z[b:,c:]
            np.minimum(sl,dp[:W+1-b,:y+1-c]+a,out=sl)
    return z

def fit(dp,Q,W,y):
    return any(b<=W and c<=y and a+int(dp[W-b,y-c])<=W for a,b,c in Q)

def mixed():
    by=defaultdict(set); byR=defaultdict(set)
    for t in G: by[S.size(t)].add(S.whole(t))
    for t in R: byR[S.size(t)].add(S.whole(t))
    byR[0].add(ZERO)
    C={n:common(ps) for n,ps in by.items()}
    D={n:common(ps) for n,ps in byR.items()}
    H={n:worst(ps) for n,ps in by.items()}
    J={n:worst(ps) for n,ps in byR.items()}
    sizes=sorted(C); nodes=checks=refined=0; exceptions=[]
    for x,y in product(range(1,21),repeat=2):
        W=x+y; capacity=4*x+9*y
        F=sum(1<<j for j in set(range(4,4*x+1,4))|set(range(9,9*y+1,9)))
        def walk(i,M,n,ns,dp):
            nonlocal nodes,checks
            nodes+=1
            for r,Q in D.items():
                if n+r>capacity or n+r<=max(4*x,9*y): continue
                checks+=1
                if not fit(dp,Q,W,y): exceptions.append((x,y,ns,r))
            for j in range(i,len(sizes)):
                s=sizes[j]
                if n+s>capacity: break
                shift=M<<s
                if shift&F: continue
                walk(j,M|shift,n+s,ns+(s,),append(dp,C[s]))
        walk(0,1,0,(),np.zeros((W+1,y+1),dtype=np.int16))
    for x,y,ns,r in exceptions:
        W=x+y
        def refine(i,k,dp):
            nonlocal refined
            if i==len(ns):
                for Q in J[r]:
                    refined+=1
                    assert fit(dp,Q,W,y),('mixed actual',x,y,ns,r)
                return
            for j in range(k,len(H[ns[i]])):
                refine(i+1,j if i+1<len(ns) and ns[i+1]==ns[i] else 0,
                       append(dp,H[ns[i]][j]))
        refine(0,0,np.zeros((W+1,y+1),dtype=np.int16))
    result=(nodes,checks,len(exceptions),refined)
    assert result==(141545,135949,212,35662),result
    print('mixed: nodes, checks, exceptions, refined checks',result,flush=True)

if __name__=='__main__':
    pure(4); pure(9); mixed()
    print('PASS: every monotone three-radius budget')
