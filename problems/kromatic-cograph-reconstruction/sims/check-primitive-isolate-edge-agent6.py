#!/usr/bin/env python3
"""Exact all-graph regression for primitive full-profile isolate edges."""
from collections import Counter
from fractions import Fraction
from math import gcd
import networkx as nx

def profile_counts(H):
    n=len(H)
    adj=[sum(1<<j for j in H[i]) for i in range(n)]
    P=[None]*(1<<n); P[0]=(1,)
    for mask in range(1,1<<n):
        v=(mask&-mask).bit_length()-1
        A=P[mask^(1<<v)]; B=P[mask & ~(adj[v] | (1<<v))]
        P[mask]=tuple((A[k] if k<len(A) else 0)+(B[k-1] if 1<=k<=len(B) else 0) for k in range(max(len(A),len(B)+1)))
    return P

def add_isolate(p,a):
    out=[0]*(a+2)
    for k,c in enumerate(p):out[k]+=c;out[k+1]+=c
    return tuple(out)

def check(H):
    n=len(H)
    P=profile_counts(H); full=P[-1];a=len(full)-1;M=full[-1]
    f=full+(0,);g=add_isolate(full,a)
    # eps small enough to preserve all strict integer-scaled score gaps.
    # M*(a+1)-coordinates are integer; unperturbed positive gaps >=1/M.
    # Perturbation L2=-eps, L_{a+1}+=eps*n/M. Across all profiles,
    # |delta(score)|/eps <= 2*(C(n+1,2)+n), safely.
    L=[Fraction(0)]*(a+2);L[1]=1;L[-1]=-Fraction(1,M)
    if a>=2:
        eps=Fraction(1,2*M*(n*(n+1)//2+n+1))
        L[2]=-eps;L[-1]+=eps*n/M
    def score(p):return sum(c*l for c,l in zip(p,L))
    assert score(f)==score(g)
    assert gcd(*(b-a for a,b in zip(f,g)))==1
    S=Counter()
    for p in P:
        q=p+(0,)*(a+2-len(p))
        r=add_isolate(p,a)
        for z in (q,r):
            assert score(z)<=score(f),(n,H.edges(),z,f,g,L)
            if score(z)==score(f):S[z]+=1
    assert set(S)=={f,g}
    assert S[g]==1
    isolates=sum(1 for v,d in H.degree if d==0)
    assert S[f]==isolates+1
    return (len(P)*2, a, isolates, M, sum(P[-1][1:]))

if __name__=='__main__':
    stats=Counter()
    for G in nx.graph_atlas_g():
        if not len(G):continue
        w,a,t,M,c=check(G)
        stats['graphs']+=1;stats['profiles']+=w;stats['has_isolate']+=t>0
        stats['alpha_ge_3']+=a>=3;stats['alpha_ge_4']+=a>=4
        P=profile_counts(G)
        stats['essential_nonisolated']+=any(G.degree(v)>0 and len(P[((1<<len(G))-1)^(1<<v)])<len(P[-1]) for v in G)
    print(dict(stats))
