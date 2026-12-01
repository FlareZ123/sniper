#!/usr/bin/env python3
"""Exact regression of essential-vertex faces and split-component obstruction."""
from collections import Counter
from math import gcd, comb
import networkx as nx

def profiles(G):
    n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    P=[None]*(1<<n);P[0]=(1,)
    for mask in range(1,1<<n):
        v=(mask&-mask).bit_length()-1
        A=P[mask^(1<<v)];B=P[mask&~(adj[v]|(1<<v))]
        P[mask]=tuple((A[k] if k<len(A) else 0)+(B[k-1] if 1<=k<=len(B) else 0) for k in range(max(len(A),len(B)+1)))
    return P

def check_incidence(G,P):
    n=len(G);f=P[-1];a=len(f)-1;M=f[-1]
    incidence=[M-(P[-1^(1<<v)][a] if len(P[-1^(1<<v)])>a else 0) for v in range(n)]
    D=max(incidence)
    maximal=[S for S in range(1<<n) if S.bit_count()==a and all(not(S>>v&1 and S>>w&1) for v,w in G.edges)]
    assert len(maximal)==M
    for S,p in enumerate(P):
        R=((1<<n)-1)^S;m=p[a] if len(p)>a else 0
        gap=D*R.bit_count()-(M-m)
        assert gap>=0
        tie=all(incidence[v]==D for v in range(n) if R>>v&1) and all((A&R).bit_count()<=1 for A in maximal)
        assert (gap==0)==tie
        if D*2>M and gap==0:assert R.bit_count()<=1
        if D==M and gap==0 and R:
            assert len(p)<=a
            diff=[f[j]-(p[j] if j<len(p) else 0) for j in range(1,a+1)]
            assert diff[0]==1 and gcd(*diff)==1
    return D==M,D*2>M,len(P)

def check_split(P,r):
    """Only T proper remains after the binomial specialization; s>=1 arbitrary."""
    n=len(P).bit_length()-1
    Q=Counter(p for p in P[:-1]);score=None;coefficient=0
    # Lexicographic (L0, p_(n+2)) is implemented by L0+epsilon*p_(n+2).
    # All optional clique selections with ell>0 have strictly lower L0.
    for p,c in Q.items():
        k=p[1] if len(p)>1 else 0;e=p[2] if len(p)>2 else 0
        for j in range(r+1):
            v=e-n*k+j*(j-1)//2+(k-n)*j
            sec=0
            for i,a in enumerate(p):
                b=n+2-i
                if 0<=b<=j:sec+=a*comb(j,b)
            w=(v,sec)
            sign=c*comb(r,j)*(-1)**(k+j)
            if score is None or w>score:score=w;coefficient=sign
            elif w==score:coefficient+=sign
    assert coefficient!=0,(n,r,score)
    if r<=n+1:assert score==(0,0)
    else:
        m=max((p[2] if len(p)>2 else 0) for p in Q if (p[1] if len(p)>1 else 0)==n-1)
        g=m-n*(n-1)+r*(r-1)//2-r
        assert score[0]==max(0,g)
    return score,coefficient

if __name__=='__main__':
    stats=Counter()
    for G in nx.graph_atlas_g():
        if not len(G):continue
        P=profiles(G);ess,high,c=check_incidence(G,P)
        stats['graphs']+=1;stats['profiles']+=c;stats['essential_graphs']+=ess;stats['majority_incidence_graphs']+=high
        for r in range(2,20):
            w,c=check_split(P,r);stats['split_obstructions']+=1
            stats['split_pair_ties']+=(w[0]==0 and w[1]>0)
    print(dict(stats))
