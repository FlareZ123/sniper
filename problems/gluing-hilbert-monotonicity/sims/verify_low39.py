#!/usr/bin/env python3
"""Six-generator counterexamples, two independent exact all-degree certificates.

For the proof of the residue-frontier and length-recurrence tail identities,
see review-agent39.md and counterexample-agent29.md respectively.
"""
from collections import Counter
from heapq import heappop, heappush
from math import gcd


def frontier(G):
    m=min(G)
    W=[None]*m; W[0]=0; heap=[(0,0)]
    while heap:
        v,r=heappop(heap)
        if W[r]!=v: continue
        for g in G:
            t=(r+g)%m; z=v+g
            if W[t] is None or z<W[t]:
                W[t]=z; heappush(heap,(z,t))
    assert all(w is not None and w%m==r for r,w in enumerate(W))
    H=[]
    while True:
        V=[min(g+W[(r-g)%m] for g in G) for r in range(m)]
        assert all(v>=w and (v-w)%m==0 for v,w in zip(V,W))
        H.append(sum((v-w)//m for v,w in zip(V,W)))
        if all(v==w+m for v,w in zip(V,W)): break
        W=V
    return H


def scalar(G,P):
    m,L=min(G),max(G)
    f=[1]
    for n in range(1,P+L+m):
        f.append(max([0]+[1+f[n-g] for g in G if g<=n and f[n-g]>0]))
    assert all(f[P+r]>0 for r in range(m))
    assert all(f[n+m]==1+f[n] for n in range(P,P+L))
    pre=Counter(s-1 for s in f[:P] if s)
    tail=[s-1 for s in f[P:P+m]]
    J=max(max(f[:P],default=0),max(tail))
    H=[pre[j]+sum(j>=t for t in tail) for j in range(J+1)]
    assert H[-1]==m
    while len(H)>1 and H[-2]==m: H.pop()
    return H


def verify(G):
    assert G==sorted(set(G)) and min(G)>0 and gcd(*G)==1
    assert max(G)<2*min(G)  # sufficient for minimality
    H=frontier(G)
    # Explicit bound choice, followed by all finite tail hypotheses, not a heuristic cutoff.
    P=(len(H)+1)*max(G)
    K=scalar(G,P)
    while len(H)>1 and H[-2]==min(G): H.pop()
    assert H==K
    print('G=',G,'P=',P,'H=',H,'constant thereafter')
    return H


def example(A,B,pw,qw,degree,left,right):
    assert len(pw)>=2 and len(qw)>=2
    assert all(a in A for a in pw) and all(b in B for b in qw)
    p,q=sum(pw),sum(qw)
    assert p not in A and q not in B and gcd(p,q)==1
    T=sorted([q*a for a in A]+[p*b for b in B])
    assert len(T)==6
    HA,HB,HT=verify(A),verify(B),verify(T)
    assert all(a<=b for H in (HA,HB) for a,b in zip(H,H[1:]))
    assert HT[degree-1]==left>right==HT[degree]
    print('PASS: p,q=',p,q,'drop at',degree,left,'>',right)


if __name__=='__main__':
    example([52,53,81,84,86],[1],[52,84],[1,1,1],7,116,115)
    example([63,64,104,114],[3,5],[64,104,114],[3,5,5],23,795,794)
    example([59,60,98,106],[3,5],[60,98,106],[3,5,5],23,743,742)
