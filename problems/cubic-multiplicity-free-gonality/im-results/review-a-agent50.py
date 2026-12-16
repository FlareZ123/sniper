#!/usr/bin/env python3
"""Independent exact Dhar root reachability for cubic gonality examples.
No author code or graph libraries. Python 3 standard library only."""
from itertools import combinations, combinations_with_replacement
from collections import Counter, deque
from math import comb

ADJ = ((3,4,8),(6,7,9),(5,10,11),(0,7,8),(0,5,6),(2,4,10),
       (1,4,8),(1,3,9),(0,3,6),(1,7,11),(2,5,11),(2,9,10))
EDGES18 = ((0,3),(0,10),(0,14),(1,4),(1,5),(1,13),(2,7),(2,12),
           (2,17),(3,8),(3,13),(4,9),(4,16),(5,6),(5,9),(6,7),
           (6,16),(7,16),(8,10),(8,14),(9,15),(10,17),(11,12),
           (11,14),(11,15),(12,15),(13,17))

def connected(adj, removed=()):
    allowed=set(range(len(adj)))-set(removed)
    if not allowed: return True
    seen={min(allowed)}; queue=deque(seen)
    while queue:
        for w in adj[queue.popleft()]:
            if w in allowed and w not in seen:
                seen.add(w); queue.append(w)
    return seen==allowed

def check_graph(adj):
    n=len(adj)
    assert all(len(a)==3 and len(set(a))==3 and v not in a
               and all(0<=w<n and v in adj[w] for w in a)
               for v,a in enumerate(adj))
    assert connected(adj)

def divisor(n, vertices):
    D=[0]*n
    for v in vertices: D[v]+=1
    return tuple(D)

def reaches(adj,D,q):
    """Test whether an equivalent effective divisor can have a chip at q.
    Only fire the maximal stable unburnt set; never fire the root."""
    n=len(adj); D=list(D); seen=set(); steps=0
    while not D[q]:
        key=tuple(D)
        assert key not in seen, 'repeated root-avoiding effective state'
        seen.add(key)
        burned={q}; queue=deque([q]); count=[0]*n
        while queue:
            v=queue.popleft()
            for w in adj[v]:
                if w not in burned:
                    count[w]+=1
                    if count[w]>D[w]:
                        burned.add(w); queue.append(w)
        if len(burned)==n: return False,steps
        for v in range(n):
            if v not in burned:
                for w in adj[v]:
                    if w in burned: D[v]-=1; D[w]+=1
        assert min(D)>=0 and sum(D)==sum(key)
        steps+=1
    return True,steps

def rank_one(adj,D):
    max_steps=0
    for q in range(len(adj)):
        ok,steps=reaches(adj,D,q)
        max_steps=max(max_steps,steps)
        if not ok: return False,q,max_steps
    return True,None,max_steps

def census(adj,d,binary=False):
    n=len(adj); enum=combinations if binary else combinations_with_replacement
    good=[]; failures=Counter(); max_steps=0; total=0
    for vs in enum(range(n),d):
        total+=1; ok,q,steps=rank_one(adj,divisor(n,vs)); max_steps=max(max_steps,steps)
        if ok: good.append(vs)
        else: failures[q]+=1
    assert total==(comb(n,d) if binary else comb(n+d-1,d))
    print(f'degree={d} binary={binary} total={total} positive={len(good)} '
          f'max_steps={max_steps} first_failing_root={dict(sorted(failures.items()))}',flush=True)
    return good

def main():
    check_graph(ADJ)
    assert not census(ADJ,3)
    assert not census(ADJ,4,True)
    good=census(ADJ,4)
    expected=[(6,8,8,8),(0,3,6,6),(1,4,4,7),(4,5,9,9),(5,5,9,11),(2,10,11,11)]
    assert sorted(good)==sorted(expected)
    print('positive degree-4 multisets:',good)
    D5=divisor(len(ADJ),(0,1,2,7,10))
    assert rank_one(ADJ,D5)[0]
    print('degree-5 binary witness root firing counts:',[reaches(ADJ,D5,q)[1] for q in range(len(ADJ))])
    good5=census(ADJ,5,True)
    assert len(good5)==48 and (0,1,2,7,10) in good5
    A=[[] for _ in range(18)]
    for u,v in EDGES18: A[u].append(v); A[v].append(u)
    A=tuple(tuple(a) for a in A)
    check_graph(A)
    assert all(connected(A,s) for s in combinations(range(18),2))
    assert not census(A,4)
    assert not census(A,5,True)
    good=census(A,5)
    assert good==[(0,1,1,8,17),(1,1,10,10,10),(1,3,3,13,13),
                  (2,4,5,14,14),(6,7,14,14,16),(9,9,11,12,14),
                  (9,14,15,15,15)]
    assert rank_one(A,divisor(18,(1,4,5,7,9,12)))[0]
    print('18-vertex example: gon=5, mfgon=6; 3-connected')
if __name__=='__main__': main()
