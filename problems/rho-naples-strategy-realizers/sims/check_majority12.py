#!/usr/bin/env python3
"""Finite diagnostics only for the all-order gap-locality proof."""
from itertools import product

def blocks(n, start=1):
    if start > n:
        yield ()
        return
    yield from blocks(n, start+1)
    for tail in blocks(n, start+1):
        yield ((start,),)+tail
    for end in range(start+1, n+1):
        for tail in blocks(n, end+1):
            yield ((start,end),)+tail

def pick(F, L, a):
    pred = [z for z in F if L <= z <= a]
    if pred:
        return max(pred)
    return min((z for z in F if z > a), default=None)

def check(n):
    layouts=steps=protected=0
    for B in blocks(n):
        d=sum(len(b)==2 for b in B)
        if not 1<=d<=4:
            continue
        layouts+=1
        bits=list(product((0,1), repeat=d))
        F={x:frozenset(b[next(y)] if len(b)==2 else b[0] for b in B)
           for x in bits for y in [iter(x)]}
        E=[(x,x[:j]+(1,)+x[j+1:],j) for x in bits for j in range(d) if x[j]==0]
        for a in range(1,n+1):
            for L in range(1,a+1):
                steps+=1
                P={x:pick(f,L,a) for x,f in F.items()}
                assert len({j for x,y,j in E if P[x]!=P[y]})<=2
                assert len({j for x,y,j in E if (P[x] is None)!=(P[y] is None)})<=1
                if any(z is None for z in P.values()):
                    continue
                G={x:frozenset(f-{P[x]}) for x,f in F.items()}
                if any(G[x]==G[y] for x,y,j in E):
                    continue
                protected+=1
                C=set.intersection(*(set(g) for g in G.values()))
                # The endpoints of each labelled output gap must depend
                # on its own bit only, with the old orientation.
                gaps=[]
                for j in range(d):
                    a0=set.intersection(*(set(G[x]) for x in bits if not x[j]))-C
                    a1=set.intersection(*(set(G[x]) for x in bits if x[j]))-C
                    assert len(a0)==len(a1)==1
                    lo,hi=next(iter(a0)),next(iter(a1))
                    assert lo<hi
                    gaps.append((lo,hi))
                for x in bits:
                    assert G[x]==C|{g[x[j]] for j,g in enumerate(gaps)}
                for j,(lo,hi) in enumerate(gaps):
                    assert not any(lo<=c<=hi for c in C)
                    assert all(hi<l or h<lo for k,(l,h) in enumerate(gaps) if k!=j)
    return layouts,steps,protected

if __name__=='__main__':
    total=[0,0,0]
    for n in range(2,10):
        r=check(n)
        total=[a+b for a,b in zip(total,r)]
        print(n,*r,flush=True)
    print('PASS',*total)
