#!/usr/bin/env python3
"""Exhaustive exact seed classification and affine residue theorem.
Python 3 standard library only. Run without -O (assertions are certificates).
"""
from itertools import permutations, product, combinations_with_replacement
from collections import Counter

Q = 7
ALL = (1 << Q) - 1
V = set(range(Q))

def affine_patterns(points, fixed, colours):
    # Every projective normal has a unique representative with first entry 1.
    patterns = set()
    for b,c in product(range(1,Q), repeat=2):
        if {1,6,b,-b%Q,c,-c%Q} != V-{0}:
            continue
        vals = [(x-1+b*(y-1)+c*(z-1))%Q for x,y,z in points]
        relabel = {vals[i]: colours[i] for i in fixed}
        assert len(relabel) == Q
        patterns.add(tuple(1 << relabel[v] for v in vals))
    assert len(patterns) == 8
    return patterns

def seeds(shape, expected_nodes):
    points = list(product(*(range(d) for d in shape)))
    n = len(points)
    adj = [[j for j,q in enumerate(points)
            if j != i and sum(abs(x-y) for x,y in zip(p,q)) <= 2]
           for i,p in enumerate(points)]
    # Normalize the seven colours on the star of (1,1,1).
    colours = [(x-1+2*(y-1)+3*(z-1))%Q for x,y,z in points]
    fixed = [i for i,p in enumerate(points) if sum(abs(x-1) for x in p)<=1]
    assert len(fixed) == Q
    patterns = affine_patterns(points, fixed, colours)
    ds = [ALL]*n
    for i in fixed:
        ds[i] = 1 << colours[i]
    def propagate(ds, queue):
        # Every queued vertex has a singleton domain. Remove its colour at
        # each adjacent vertex, recursively processing newly forced singles.
        while queue:
            i = queue.pop()
            b = ds[i]
            assert b and not b&(b-1)
            for j in adj[i]:
                if ds[j]&b:
                    x = ds[j]^b
                    if not x:
                        return False
                    ds[j]=x
                    if not x&(x-1):
                        queue.append(j)
        return True
    assert propagate(ds, fixed[:])
    seen=set()
    nodes=0
    def search(ds):
        nonlocal nodes
        nodes+=1
        choices=[i for i,b in enumerate(ds) if b&(b-1)]
        if not choices:
            sol=tuple(ds)
            assert all(ds[i]!=ds[j] for i in range(n) for j in adj[i])
            assert sol in patterns and sol not in seen
            seen.add(sol)
            return
        i=min(choices,key=lambda i:(ds[i].bit_count(),
                                    -sum(ds[j].bit_count()>1 for j in adj[i])))
        # Ordering is immaterial for exhaustiveness.
        vals=[c for c in range(Q) if ds[i]>>c&1]
        vals.sort(key=lambda c:c==colours[i])
        for c in vals:
            nxt=ds[:]
            nxt[i]=1<<c
            if propagate(nxt,[i]):
                search(nxt)
    search(ds)
    assert seen == patterns and nodes == expected_nodes, (shape,nodes,len(seen))
    print(shape, 'nodes',nodes,'normalized colourings',len(seen))

def counts(shape, weights=(1,2,3)):
    c=[0]*Q
    for point in product(*(range(d) for d in shape)):
        c[sum(x*w for x,w in zip(point,weights))%Q]+=1
    return c

def residues():
    table={(1,1,1):(0,1),(1,1,2):(0,1),(1,1,3):(0,1),(1,2,2):(0,1),
           (1,2,3):(0,2),(1,3,3):(1,2),(2,2,2):(1,2),(2,2,3):(1,2),
           (2,3,3):(2,3),(3,3,3):(3,4)}
    perms=list(permutations((1,2,3)))
    for r in combinations_with_replacement(range(1,4),3):
        c=[x for w in perms for x in counts(r,w)]
        assert (min(c),max(c))==table[r]
    exceptional=[]
    for r in product(range(Q),repeat=3):
        m=max(x for w in perms for x in counts(r,w))
        vol=r[0]*r[1]*r[2]
        criterion=sorted(min(d,Q-d) for d in r)==[1,2,3] and sum(d>3 for d in r)%2==0
        assert m==(vol+6)//7+int(criterion)
        if criterion: exceptional.append(r)
    assert len(exceptional)==24
    for a in range(1,Q):
        assert sum(r[0]==a for r in exceptional)==4
    for a,b,c,t,claimed in [(1,3,2,0,2),(2,1,3,0,2),(3,2,1,2,2),
                           (4,5,1,2,4),(5,1,4,3,4),(6,4,2,0,8)]:
        assert counts((a,b,c))[t]==claimed==(a*b*c+6)//7+1
    print('343 residue triples; 24 exceptional; four per nonzero first residue; original six witnesses pass')

if __name__=='__main__':
    seeds((4,4,4),831)
    seeds((3,5,5),877)
    residues()
