#!/usr/bin/env python3
"""Finite bookkeeping checks for Agent54's global W5 tight-facet theorem.
The analytic hypergraph, normal-fan, private-right and chain arguments
are in the associated im-results proof; this is not a full certificate.
"""
from itertools import combinations, permutations, product

def grid_checks():
    cells = tuple(product(range(3), repeat=2))
    matchings = [frozenset(zip(range(3), perm)) for perm in permutations(range(3))]
    pairs = [frozenset((a,b)) for a,b in combinations(cells,2)
             if a[0]!=b[0] and a[1]!=b[1]]
    assert len(matchings)==6 and len(pairs)==18
    assert all(sum(a in M for M in matchings)==2 for a in cells)
    assert all(sum(P<=M for M in matchings)==1 for P in pairs)
    for count in range(10):
        for bad in combinations(cells,count):
            uncovered = sum(not set(bad)&M for M in matchings)
            assert 2*count+uncovered>=6
    # Slots: a central facet and two of its four neighbors.
    slots = {}
    for F in cells:
        neighbors=[G for G in cells if G!=F and (G[0]==F[0] or G[1]==F[1])]
        for G,H in combinations(neighbors,2):
            rows={0,1,2}-{F[0],G[0],H[0]}
            cols={0,1,2}-{F[1],G[1],H[1]}
            J=tuple(sorted(rows))+tuple(sorted(c+3 for c in cols))
            assert len(J)==2
            slots.setdefault(J,[]).append(frozenset((F,G,H)))
    assert len(slots)==15 and sum(map(len,slots.values()))==54
    for J,ss in slots.items():
        same=(J[0]<3)==(J[1]<3)
        if same:
            assert len(ss)==3 and len(set(ss))==1
        else:
            assert len(ss)==len(set(ss))==4
            assert len(set.union(*(set(s) for s in ss)))==4
    print("grid: 6 matchings, 18 nonattacking pairs, 54 triangle-pair slots")

def missing_incidence_checks():
    checked=0
    for m in (3,4):
        full=(1<<m)-1
        triples=[sum(1<<j for j in js) for js in combinations(range(m),3)]
        for r in range(1,5):
            # One m-bit incidence mask per global right; allow globally
            # present rights that are absent from every exposed tetra.
            for masks in product(range(1<<m), repeat=r):
                union=0
                for a in masks: union|=a
                if union!=full: continue
                missing=sum(m-a.bit_count() for a in masks)
                bad=sum(not any(a&tr==tr for a in masks) for tr in triples)
                if m==3: bad*=3
                assert bad <= (4-m)*(r-1)+missing
                if m==4:
                    diagonals=((0,3),(1,2))
                    disjoint=sum(not any(a&(1<<i) and a&(1<<j)
                                          for a in masks) for i,j in diagonals)
                    assert missing>=2*disjoint
                checked+=1
    print("pair-support incidence assignments checked:",checked)

def scalar_checks():
    ds=[]
    for D in range(0,12,2):
        for t in range(10):
            for d in range(19):
                if 2*t+d<6: continue
                for d2 in range(2*d,D//2+1):
                    for d3 in range(D//3+1):
                        for d4 in range(D//4+1):
                            for ell in range(D//3+1):
                                Q=D-3*ell-2*d2-3*d3-4*d4
                                if Q>=3*t: ds.append((D,t,d,d2,d3,d4,ell,Q))
    assert ds==[(10,3,0,0,0,0,0,10)],ds
    ws=[]
    for t in range(10):
        for d2 in range(30):
            for X in range(54):
                for Y in range(82):
                    if Y<2*max(0,9-t-d2): continue
                    for W in range(max(0,180-X+d2,7*X+2*Y+3*t-d2),162):
                        Z=W-3*X-2*Y
                        if Z<0: continue
                        ws.append((W,t,d2,X,Y,Z))
    assert sorted(ws)==[(161,8,0,19,2,100),(161,9,0,19,0,104)],ws
    print("scalar exceptional cases:",ds,ws)

def helly_checks():
    n=5
    subsets=range(1,1<<n)
    edges=[a for a in subsets if a.bit_count()>=2]
    count=0
    for es in combinations(edges,n-1):
        L={a:sum(a&e==e for e in es) for a in subsets}
        if any(L[a]>=a.bit_count() for a in subsets): continue
        tight=[a for a in subsets if L[a]==a.bit_count()-1]
        for a,b,c in combinations(tight,3):
            assert not (a&b and b&c and a&c and not (a&b&c))
        count+=1
    print("small simple sparse hypergraphs checked:",count)

if __name__=="__main__":
    grid_checks()
    missing_incidence_checks()
    scalar_checks()
    helly_checks()
    print("PASS")
