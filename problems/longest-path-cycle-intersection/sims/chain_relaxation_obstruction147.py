#!/usr/bin/env python3
"""Exact all-parameter obstruction to the eight-site chain/switch relaxation.

No numerical solver or external package is used.  This verifies a relaxation,
NOT an eight-connected graph or a counterexample to Zhan's conjecture.
The parameter q is an arbitrary nonnegative integer; weights are represented
by pairs (coefficient of q, constant).  Every bound is checked coefficientwise.
"""
import itertools as I
import json
from collections import Counter
from functools import lru_cache

N=8
RED=tuple(range(N))
BLUE=(0,1,2,3,5,4,7,6)
F=(5,6)
C=(2,18)
WEIGHTS={
    (0,1):(1,5), (0,6):(1,2), (0,7):(1,3), (1,2):(0,1),
    (2,3):(0,5), (3,4):(0,3), (3,5):(0,2), (4,5):(0,1),
    (4,7):(0,1), (5,6):(0,-1), (6,7):(0,1),
}
SINGLETON_EDGES=[((0,6),(3,4)),((0,6),(3,5)),
                 ((0,7),(3,4)),((0,7),(3,5))]
DOUBLE_BOUNDARIES={
    (0,1):[(3,4),(3,5)],
    (2,3):[(0,6),(0,7)],
}

def edge(a,b):return tuple(sorted((a,b)))
def edges(word):return tuple(edge(word[i],word[(i+1)%N]) for i in range(N))
RE,BE=edges(RED),edges(BLUE)
MULT=Counter(RE+BE)
ES=tuple(sorted(MULT))
SING=tuple(e for e in ES if MULT[e]==1)
DOUB=tuple(e for e in ES if MULT[e]==2)

def weight(es):
    return tuple(sum(WEIGHTS[e][j] for e in es) for j in (0,1))

def bounded(x,y):
    """Sufficient and exact integer checks for x(q)<=y(q), every q>=0."""
    return x[0]<=y[0] and x[1]<=y[1]

@lru_cache(None)
def paths(available,a,b):
    if a==b:return ((),)
    adj={v:[] for v in range(N)}
    for u,v in available:adj[u].append(v);adj[v].append(u)
    out=[]
    def visit(v,seen,path):
        if v==b:out.append(tuple(path));return
        for w in adj[v]:
            if w not in seen:visit(w,seen|{w},path+[edge(v,w)])
    visit(a,{a},[])
    return tuple(out)

def cycles():
    """All simple undirected site cycles, plus doubled-edge two-cycles."""
    out=set()
    for e in DOUB:out.add((e,e))
    for e in ES:
        a,b=e
        for p in paths(tuple(f for f in ES if f!=e),a,b):
            # Removing any edge of any >=3 cycle gives one of these paths.
            out.add(tuple(sorted(p+(e,))))
    return tuple(sorted(out))

def connector_rows(e,f):
    assert e!=f
    av=tuple(g for g in ES if MULT[g]>(e==g)+(f==g))
    a,b=e;c,d=f
    result=set();count=0
    for x,y,z,w in ((a,c,b,d),(a,d,b,c)):
        for p in paths(av,x,y):
            for q in paths(av,z,w):
                result.add(tuple(sorted(p+q+(e,f))));count+=1
    return tuple(sorted(result)),count

def connected(vertices,links):
    seen={next(iter(vertices))}
    for _ in vertices:
        for e,f in links:
            if e in seen or f in seen:seen|={e,f}
    return seen==set(vertices)

def verify():
    assert set(WEIGHTS)==set(ES)
    assert weight(RE)==weight(BE)==C
    assert WEIGHTS[F]==(0,-1)
    assert all(WEIGHTS[e][0]>=0 and WEIGHTS[e][1]>=1 for e in ES if e!=F)
    occupied={e for e in SING if WEIGHTS[e][1]>=2}
    assert occupied=={(0,6),(0,7),(3,4),(3,5)}
    assert all(e in occupied and f in occupied for e,f in SINGLETON_EDGES)
    assert connected(occupied,SINGLETON_EDGES)
    assert any(e in RE and f in BE or e in BE and f in RE for e,f in SINGLETON_EDGES)
    cy=cycles()
    assert all(bounded(weight(p),C) for p in cy)
    checks=[]
    pairs=SINGLETON_EDGES+[(d,s) for d,ss in DOUBLE_BOUNDARIES.items() for s in ss]
    for e,f in pairs:
        assert all(WEIGHTS[g][1]>=2 for g in (e,f))
        rows,n=connector_rows(e,f)
        assert rows
        assert all(bounded(weight(row),(4,34)) for row in rows)
        checks.append({'pair':[e,f],'ordered_path_pairs':n,'distinct_rows':len(rows),
                       'max_affine_coordinates':[
                           max(weight(row)[j] for row in rows) for j in (0,1)]})
    for d in DOUB:
        if d in DOUBLE_BOUNDARIES:
            ss=DOUBLE_BOUNDARIES[d]
            assert len(ss)==2 and ss[0]!=ss[1] and set(ss)<=occupied
        else:assert WEIGHTS[d]==(0,1)
    # Each used site has one single edge of each color. The six-single graph
    # is one alternating cycle, hence has no nontrivial balanced edge subset.
    used={v for e in SING for v in e}
    assert all(sum(v in e for e in SING if e in RE)==1 and
               sum(v in e for e in SING if e in BE)==1 for v in used)
    balanced=[]
    for bits in I.product((0,1),repeat=len(SING)):
        part=[e for e,b in zip(SING,bits) if b]
        if all(sum(v in e for e in part if e in RE)==sum(v in e for e in part if e in BE)
               for v in range(N)):
            balanced.append(bits)
    assert balanced==[(0,)*6,(1,)*6]
    # A globally-shortest switch connector can choose this disjoint pair.
    # With one singleton block and separated parallel blocks, its mask is
    # exactly the full graph with the two singleton endpoint tracks removed.
    assert (0,7) in RE and (3,5) in BE and not set((0,7))&set((3,5))
    assert ((0,7),(3,5)) in SINGLETON_EDGES
    # Existing residual singleton-capacity bound for r=1.
    D=weight(DOUB)
    single=(C[0]-D[0],C[1]-D[1])
    assert single==(1,5) and bounded((0,4),single)
    return {'status':'PASS','parameter':'all integers q >= 0','red':RED,'blue':BLUE,
            'F':F,'circumference':C,'edges':ES,'weights':[WEIGHTS[e] for e in ES],
            'simple_cycles':len(cy),'connector_checks':checks,
            'balanced_singleton_subsets':len(balanced),
            'scope':'exact feasible chain-and-switch relaxation; not a graph counterexample'}

if __name__=='__main__':print(json.dumps(verify(),indent=2))
