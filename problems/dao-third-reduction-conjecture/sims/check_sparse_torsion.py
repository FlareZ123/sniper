#!/usr/bin/env python3
"""Exact combinatorial diagnostics for the two-deficit-block module.
No external libraries. Verify every possible capped generator graph in small cases.
The proof for all parameters is independent of these finite tests.
"""
from itertools import product
from collections import defaultdict

def compositions(d, n):
    if n == 1:
        yield (d,)
    else:
        for a in range(d + 1):
            for b in compositions(d-a, n-1):
                yield (a,) + b

def generators(n, e):
    assert n >= 4 and e >= 2
    u = e + 1
    blocks = [(0,1), tuple(range(2,n))]
    ds = set()
    for block in blocks:
        for v in compositions(e,len(block)):
            d=[0]*n
            for i,a in zip(block,v): d[i]=a
            ds.add(tuple(d))
    for i in range(n):
        for v in compositions(e+1,n-1):
            d=list(v);d.insert(i,-1);ds.add(tuple(d))
    return sorted(tuple(u-x for x in d) for d in ds)

def check(n,e):
    gs=generators(n,e);g=len(gs);u=(e+1,)*n;idx={v:i for i,v in enumerate(gs)}
    adj=[0]*g;lcm_groups=defaultdict(set)
    for i,v in enumerate(gs):
        for a in range(n):
            if not v[a]:continue
            for b in range(n):
                if a==b:continue
                w=list(v);w[a]-=1;w[b]+=1;w=tuple(w)
                j=idx.get(w)
                if j is not None:
                    adj[i]|=1<<j
                    if j>i:lcm_groups[tuple(max(x,y) for x,y in zip(v,w))].update((i,j))
    M=sum(len(t)-1 for t in lcm_groups.values())
    assert M>=g+1
    if n==4:
        assert g==2*e*e+12*e+14 and M==2*g
    # Caps above e+2 are indistinguishable from e+2. Precompute masks.
    masks=[[sum(1<<i for i,v in enumerate(gs) if v[j]<=c) for c in range(e+3)] for j in range(n)]
    tested=0;bad=[]
    for cap in product(range(e+3),repeat=n):
        active=(1<<g)-1
        for j,c in enumerate(cap):active&=masks[j][c]
        if not active:continue
        tested+=1;todo=active;components=0
        while todo:
            components+=1
            frontier=todo&-todo;todo^=frontier
            while frontier:
                bit=frontier&-frontier;frontier^=bit
                new=adj[bit.bit_length()-1]&todo
                frontier|=new;todo^=new
        if components>1:bad.append((cap,components))
    assert bad==[(u,2)],(n,e,bad[:10])
    print(f'n={n}, e={e}: generators={g}, linear relations={M}, nonempty caps={tested}, sole disconnected cap={u}',flush=True)
    return tested

if __name__=='__main__':
    total=0
    for n,e in [(4,j) for j in range(2,8)]+[(5,2),(5,3),(5,4),(6,2),(6,3)]:
        total+=check(n,e)
    print(f'PASS: {total} nonempty capped graphs; all other caps checked empty.')
