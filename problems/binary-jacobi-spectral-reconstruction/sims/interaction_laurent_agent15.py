#!/usr/bin/env python3
"""Diagnostics for the unrestricted binary exponent 1/3 criterion.
Uses the exact polynomial numerator routine from the preceding proof.
"""
from itertools import combinations
from random import Random
from connected_laurent_agent15 import primary, numerator, exact_leading, first_primary


def criterion(g):
    m=len(g)
    if m<8 or min(g)<3 or any(abs(a-b)<=1 for a,b in combinations(g,2)):
        return None
    edge=[a+b for a,b in zip(g,g[1:])]
    if len(set(edge))<m-1 or set(g)&set(edge):return None
    pairs={}
    for a,b in combinations(range(m),2):
        pairs.setdefault(g[a]+g[b],[]).append((a,b))
    if g[0] in pairs or g[-1] in pairs:return None
    ep={g[a]+g[b] for a,b in combinations(range(m),2) if (a in (0,m-1)) != (b in (0,m-1))}
    if any(x+1 in ep for x in g[1:-1]):return None
    if len(pairs[edge[0]])>1 or len(pairs[edge[-1]])>1:return None
    candidates=[]; plus=set(); minus=set()
    for i in range(1,m-2):
        for a,b in pairs[edge[i]]:
            if (a,b)==(i,i+1) or a==0 or b==m-1:continue
            if b==a+1:return None
            E={i,i+1}; P={a,b}; U=E|P
            if len(U)!=4 or min(U)<2 or max(U)>m-3:return None
            if any({x,y}!=E and abs(x-y)<=2 for x,y in combinations(U,2)):return None
            def extensions(pair):
                out={edge[i]+g[x]+1 for x in pair}
                out|={edge[i]+g[y] for x in pair for y in (x-1,x+1) if y not in pair}
                return out
            G,H=extensions(E),extensions(P)
            if any(abs(t-p)<=1 for t in G|H for p in list(g)+edge):return None
            plus|=G;minus|=H
            candidates.append((tuple(sorted(E)),tuple(sorted(P)),G,H))
    if plus & minus:return None
    return candidates


def planted(rng):
    # Two deleted actual edges can share their middle gap; the old criterion
    # rejects this immediately. The new one permits it.
    checked=[]
    while len(checked)<10:
        g=[rng.randrange(100,10000) for _ in range(22)]
        g[11]=g[3]+g[4]-g[8]
        g[17]=g[4]+g[5]-g[14]
        if min(g)<3:continue
        C=criterion(g)
        if C is None or len(C)!=2:continue
        if {c[0] for c in C}!={(3,4),(4,5)}:continue
        # Same-side connected triples are allowed to have the same weight.
        assert C[0][2]&C[1][2]
        checked.append(g)
    print('PASS ten eligible adjacent-deletion interacting examples')
    print('Witness',checked[0])
    # Avoid huge numerator expansions at m=22: exact spectral evaluation
    # at a fixed integer t gives a valid non-equality certificate.
    def evaluate(g,t=3):
        S=set();s=0
        for x in g[:-1]:s+=x;S.add(s)
        prev,cur=0,1
        for i in range(1,sum(g)):
            prev,cur=cur,(t-int(i in S))*cur-prev
        return cur
    for g in checked:
        h=g.copy()
        h[3],h[4],h[8],h[11]=g[8],g[11],g[3],g[4]
        assert evaluate(h)!=evaluate(g)
    print('PASS ten actual typed competitors of interacting examples')


def double_extension_order():
    # For every distinct x,y,z separated by >=2, the repeated endpoint
    # extension of the smaller outer value precedes the double-edge triple.
    count=0
    for x in range(3,30):
        for y in range(3,30):
            for z in range(3,30):
                if min(abs(x-y),abs(y-z),abs(z-x))<=1:continue
                assert min(2*x+y+1,x+y+y+1,y+z+z+1,y+y+z+1)<x+y+z
                count+=1
    print('PASS double-edge earliest-extension inequality',count)

if __name__=='__main__':
    double_extension_order();planted(Random(153871))
