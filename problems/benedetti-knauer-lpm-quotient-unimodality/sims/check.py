#!/usr/bin/env python3
"""Independent rank-oracle check of quotient-interval prefix difference inequalities."""
from itertools import combinations
from math import comb
import sys

def subs(n,k):
    return [sum(1<<i for i in c) for c in combinations(range(n),k)]
def positions(mask):
    return [i+1 for i in range(mask.bit_length()) if mask>>i&1]
def prefix(mask,n):
    return [(mask&((1<<i)-1)).bit_count() for i in range(n+1)]
def check(n):
    masks=range(1<<n)
    mat=[]; ranks=[]; rm=[0]*(n+1); lookup={}; coords=[]
    for r in range(n+1):
        parts=subs(n,r)
        loc={m:positions(m) for m in parts}
        for U in parts:
            for L in parts:
                if not all(u<=l for u,l in zip(loc[U],loc[L])):continue
                bases=[b for b in parts if all(u<=v<=l for u,v,l in zip(loc[U],loc[b],loc[L]))]
                oracle=[max((s&b).bit_count() for b in bases) for s in masks]
                inc=0;j=0
                for s in masks:
                    for i in range(n):
                        if not(s>>i&1):
                            inc|=(oracle[s|1<<i]-oracle[s])<<j;j+=1
                rm[r]|=1<<len(mat);lookup[U,L]=len(mat)
                mat.append((U,L,r));ranks.append(inc)
                coords.append((loc[U],loc[L]))
    assert len(mat)==comb(2*n+2,n+1)//(n+2)
    pred=[0]*len(mat);succ=pred.copy()
    intervals=[]
    for i,a in enumerate(ranks):
        for j,b in enumerate(ranks):
            if a&~b==0:
                pred[j]|=1<<i;succ[i]|=1<<j;intervals.append((i,j))
    subsets={z:[(s, prefix(s,z)) for s in range(1<<z)] for z in range(n+1)}
    total=0;good=0;largest=0;strict=0
    for bot,top in intervals:
        Up,Lp,rp=mat[bot]; U,L,r=mat[top]; z=r-rp
        assert Up&~U==0 and Lp&~L==0
        us,ls=coords[top]
        J=[j for j,u in enumerate(us,1) if not Up>>(u-1)&1]
        I=[i for i,l in enumerate(ls,1) if not Lp>>(l-1)&1]
        X=[us[j-1]-j for j in J];Y=[ls[i-1]-i for i in I]
        rel=[]
        for e in [0,1]:
            alpha=[];beta=[]
            for s in range(z):
                allowed=[]
                for t in range(z):
                    if e:ok=I[t]<=J[s] and X[s]<=Y[t]
                    else:ok=I[t]-t<=J[s]-s and X[s]+s<=Y[t]+t
                    if ok:allowed.append(t+1)
                assert s+1 in allowed and allowed==list(range(allowed[0],allowed[-1]+1))
                alpha.append(allowed[0]);beta.append(allowed[-1])
            assert alpha==sorted(alpha) and beta==sorted(beta)
            rel.append((alpha,beta))
        a0,b0=rel[0];a1,b1=rel[1]
        actual=succ[bot]&pred[top];expect=0;f=[0]*(z+1)
        byrank=[[] for _ in range(z+1)]
        for s,A in subsets[z]:byrank[A[-1]].append((s,A))
        uu=[us[j-1]-1 for j in J];ll=[ls[i-1]-1 for i in I]
        for d, group in enumerate(byrank):
            for s,A in group:
                for t,B in group:
                    if not all(A[i]<=B[b1[i-1]] and B[a1[i-1]-1]<=A[i-1] and B[b0[i-1]]-A[i]<=b0[i-1]-i and A[i-1]-B[a0[i-1]-1]<=i-a0[i-1] for i in range(1,z+1)):continue
                    V=U^sum(1<<u for j,u in enumerate(uu) if s>>j&1)
                    K=L^sum(1<<l for j,l in enumerate(ll) if t>>j&1)
                    expect|=1<<lookup[V,K];f[d]+=1
        assert expect==actual, (n,mat[bot],mat[top],expect^actual)
        assert sum(f)==actual.bit_count()
        assert all(f[d]**2>=f[d-1]*f[d+1] for d in range(1,z))
        assert all(f[d]>=comb(z,d) for d in range(z+1))
        assert all(f[a]*f[b]<=f[a+1]*f[b-1] for a in range(z) for b in range(a+1,z+1))
        total+=sum(f);good+=sum(len(group)**2 for group in byrank);largest=max(largest,sum(f));strict+=sum(f[d]**2>f[d-1]*f[d+1] for d in range(1,z))
    print(f'n={n} matroids={len(mat)} intervals={len(intervals)} elements={total} candidate_pairs={good} largest_interval={largest} strict_log_concavity_tests={strict}',flush=True)
if __name__=='__main__':
    for n in range(1,int(sys.argv[1] if len(sys.argv)>1 else 7)+1):check(n)
