#!/usr/bin/env python3
"""Exhaustive exact fibers for signed singleton skeletons (Agent 31)."""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations
import random

def bits(a):
    while a:
        l=a&-a
        yield l.bit_length()-1
        a-=l

def neigh(n, edge_mask):
    out=[0]*n
    for i,(u,v) in enumerate(combinations(range(n),2)):
        if edge_mask>>i&1:
            out[u]|=1<<v; out[v]|=1<<u
    return out

def conn(A, S, B):
    if not B: return False
    U=S|B; seen=U&-U; q=list(bits(seen))
    for u in q:
        adj=A[u] & U
        if B>>u&1: adj&=S
        for w in bits(adj&~seen): seen|=1<<w; q.append(w)
    return seen==U

def skeleton(A, S, B, K, v):
    marked=0; bq=deque(); forced=0; log=[]; first={}
    def mark_b(mask):
        nonlocal marked
        assert not mask & ~B
        for u in bits(mask&~marked):
            bq.append(u); log.append(('B',u)); marked|=1<<u
    def comp(u):
        nonlocal marked
        cq=deque([u]); marked|=1<<u; log.append(('K',u))
        while cq:
            w=cq.popleft()
            for x in bits(A[w]&~marked):
                if K>>x&1:
                    cq.append(x); marked|=1<<x; log.append(('K',x))
                else: mark_b(1<<x)
    if B>>v&1: log.append(('rootB',v)); mark_b(1<<v)
    elif K>>v&1: log.append(('rootK',v)); comp(v)
    else:
        log.append(('rootT',v)); marked|=1<<v; forced|=1<<v; mark_b(A[v])
    while bq:
        w=bq.popleft()
        for u in bits(A[w]):
            if marked>>u&1: continue
            first.setdefault(u,marked&B)
            if K>>u&1: comp(u)
            elif S>>u&1 and A[u]&~(marked&B):
                assert not A[u]&~B
                forced|=1<<u; marked|=1<<u; log.append(('T',u)); mark_b(A[u])
    assert marked==B|K|forced
    O=0
    for u, bm in first.items():
        if not marked>>u&1 and A[u] and A[u]&~B==0 and A[u]&~bm==0: O|=1<<u
    assert S&~(K|forced|O)==0
    return tuple(log), (B,K,forced,O)

def subsets(a):
    s=a
    while True:
        yield s
        if not s: break
        s=(s-1)&a

def run(n, masks):
    graphs=fibers=histories=optional_fibers=0
    for mask in masks:
        A=neigh(n,mask); graphs+=1; groups=defaultdict(list)
        for S in range(1,1<<n):
            U=S
            for u in bits(S): U|=A[u]
            B=U&~S
            if not conn(A,S,B): continue
            K=sum(1<<u for u in bits(S) if A[u]&S)
            for v in bits(U):
                H, data=skeleton(A,S,B,K,v)
                groups[(v,H)].append((S,*data)); histories+=1
        for (v,H), group in groups.items():
            B,K,F,O=group[0][1:]
            assert all(row[1:]==(B,K,F,O) for row in group)
            degenerate=B==1<<v and not (K|F)
            actual={row[0] for row in group}
            assert len(actual)==len(group)
            expected={K|F|X for X in subsets(O) if X or not degenerate}
            assert actual==expected,(n,mask,v,H,actual,expected)
            for t in (Fraction(1,7),Fraction(-1,7)):
                x=sum((-1)**s.bit_count()*t**((s|B).bit_count()) for s in actual)
                a=(1-t)**O.bit_count()-(1 if degenerate else 0)
                y=(-1)**((K|F).bit_count())*t**((B|K|F).bit_count())*a
                assert x==y
            fibers+=1; optional_fibers+=bool(O)
    return graphs,fibers,histories,optional_fibers

if __name__=='__main__':
    rng=random.Random(3107); total=[0]*4
    for n in range(1,9):
        m=n*(n-1)//2
        masks=range(1<<m) if n<=5 else [rng.randrange(1<<m) for _ in range(100)]
        row=run(n,masks)
        total=[a+b for a,b in zip(total,row)]
        print(n,row,flush=True)
    print('TOTAL graphs, fibers, rooted polymers, fibers with optional singleton:',total)
