#!/usr/bin/env python3
"""Exact rank-seven binary boundary fractional spread. Standard library only."""
from collections import Counter
SEEDS=[
(0,3,5,5,1,3,1,6,5),(1,4,0,1,0,6,4,3,1),
(2,1,0,0,2,5,4,1,2),(3,13,6,3,7,6,2,1,6),
(4,4,3,5,5,1,1,2,6),(5,9,0,2,7,0,1,2,6),
(5,10,5,5,1,4,1,3,4),(6,9,6,1,1,6,1,6,3),
(9,12,7,3,7,7,2,7,1),(11,14,3,2,6,6,1,2,4),
(14,1,0,6,4,2,2,6,1),(14,8,3,2,2,0,1,2,5),
(14,9,0,6,5,3,2,3,5),(14,9,6,4,1,6,3,5,1)]
def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&16: a^=19
    return z
M=[[mul(a,b) for b in range(16)] for a in range(16)]
INV=[0]+[next(b for b in range(1,16) if M[a][b]==1) for a in range(1,16)]
def trace(x):
    s=0
    for _ in range(4): s^=x; x=M[x][x]
    return s
def linear(x,cols):
    y=0
    for i,c in enumerate(cols):
        if (x>>i)&1: y^=c
    return y
def pack(x,b,c,d): return (x<<11)|(b<<7)|(c<<3)|d
def verify():
    assert [x for x in range(16) if trace(x)==0]==list(range(8))
    profiles=Counter(); weights=Counter()
    for s in range(16):
        U=frozenset(pack(x,b,M[s][x],M[s][b]>>1) for x in range(8) for b in range(16))
        W=frozenset(pack(x,M[s][x],c,M[s][c]>>1) for x in range(8) for c in range(16))
        weights[U]+=16; weights[W]+=16
    assert len(weights)==32
    central=frozenset(pack(0,b,b,d) for b in range(16) for d in range(8))
    weights[central]+=32
    for lam,seed in enumerate(SEEDS,2):
        C=(0,)+seed[:2]; G=seed[2:6]; E=seed[6:]
        rho=next(r for r in range(1,16) if M[r][r]==lam)
        pts=[]
        for x in range(8):
            for b in range(16):
                c=b^linear(x,C); d=linear(b,G)^linear(x,E)
                if x:
                    delta=d^(M[M[b][c]][INV[x]]>>1)
                    assert delta!=0
                    profiles[x,delta]+=1
                pts.append((M[b][INV[rho]],M[c][rho],x,d))
        for s in range(16):
            for t in range(16):
                H=frozenset(pack(x,b^M[t][x],c^M[s][x],d^((M[s][b]^M[t][c]^M[M[s][t]][x])>>1)) for b,c,x,d in pts)
                weights[H]+=1
    assert len(profiles)==49 and set(profiles.values())=={32}
    cover=Counter()
    for H,w in weights.items():
        assert len(H)==128 and 0 in H
        span={0}
        for v in H:
            if v not in span: span |= {z^v for z in span}
        assert span==H
        for v in H:
            if v: cover[v]+=w
    assert set(cover)==set(range(1,16384)) and set(cover.values())=={32}
    assert sum(weights.values())==129*32
    assert Counter(weights.values())==Counter({2:1280,4:256,16:32,32:1})
    print("PASS: 1569 spaces; 49 balanced defect bins; 16383 exact point weights; denominator 16")
if __name__=="__main__": verify()
