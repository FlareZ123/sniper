#!/usr/bin/env python3
"""Exact certificates for Agent 45's reflection results. Python 3, no dependencies."""
from itertools import combinations
from random import Random

def edge(u,v):
    assert u != v
    return tuple(sorted((u,v)))

def reflect(E, u, v, S, forward=None):
    E=set(E); S=set(S); uv=edge(u,v)
    assert not {u,v}&S
    f=uv in E
    if forward is not None: assert f==forward,(E,u,v,S,forward)
    for x in S:
        a=edge(u,x) in E; b=edge(v,x) in E
        assert (a or b) if f else not (a and b),(E,u,v,S,x,f)
    return E ^ ({uv} | {edge(y,x) for x in S for y in (u,v)})

def path(n): return {(i,i+1) for i in range(n-1)}
def cycle(n): return {edge(i,(i+1)%n) for i in range(n)}

def verify(E, moves, target=()):
    E={edge(*e) for e in E}
    for f,u,v,S in moves: E=reflect(E,u,v,S,f)
    assert E=={edge(*e) for e in target},(E,target)

B=False; F=True
verify(path(5),[(B,0,4,[1,2]),(F,2,4,[0,1,3])])
verify([(0,1),(0,2),(1,3),(4,5),(4,6),(5,7)],[(B,1,7,[2,0,5]),(F,2,7,[1,0]),(B,6,3,[5,4]),(F,5,3,[6,4,1])])
verify(path(6),[(B,0,4,[2,3,5]),(F,0,2,[4,1,3])],[(0,5)])
for k,es,moves in [
 (6,[(0,6)],[(B,1,5,[2,3,6]),(F,0,6,[1,5]),(F,3,5,[1,2,4])]),
 (4,[(1,4),(1,5),(3,6),(3,7)],[(B,4,6,[0,1]),(F,0,6,[1,3,4]),(B,5,7,[2,3]),(F,2,5,[1,3,7])]),
 (5,[(3,5),(4,6),(4,7)],[(B,0,5,[1,6]),(F,0,6,[4,5]),(B,1,7,[3,4]),(F,1,3,[2,4,5,7])]),
 (5,[(2,5),(4,6),(4,7)],[(B,2,6,[0,1]),(F,0,6,[1,2,4]),(B,5,7,[3,4]),(F,3,5,[2,4,7])]),
 (3,[(0,3),(0,4),(2,5),(2,6),(3,7)],[(B,1,4,[5,6]),(F,1,5,[2,4]),(B,6,7,[0,3]),(F,0,6,[1,2,3,4,7])])]:
    verify(cycle(k)|set(es),moves)

# Construct a legal sequence from an arbitrary even-crossing partition.
def realize(target,blocks):
    target={edge(*e) for e in target}; blocks=[list(A) for A in blocks]
    V=[v for A in blocks for v in A]; assert len(set(V))==len(V)
    h=lambda x,y: edge(x,y) in target
    for A,C in combinations(blocks,2): assert sum(h(a,c) for a in A for c in C)%2==0
    E=set(); moves=[]; earlier=[]
    for k,A in enumerate(blocks):
        later=blocks[k+1:]
        if len(A)==1: earlier+=A; continue
        a,b,*R=A
        for i,x in enumerate(R):
            c=1^(sum(h(x,y) for y in R[i+1:])%2)
            d=c^h(a,x)
            S=[y for y in R[:i] if h(x,y)] + ([b] if h(b,x)^d else [])
            S += [y for y in earlier if h(x,y)]
            S += [C[0] for C in later if sum(h(x,y) for y in C)%2]
            E=reflect(E,a,x,S,B);moves.append((B,a,x,S))
        D=[x for x in R if (edge(a,x) in E)^h(a,x)]
        D += [x for x in earlier if h(b,x)]
        D += [C[0] for C in later if sum(h(b,x) for x in C)%2]
        assert len(D)==len(set(D))
        need=(edge(a,b) in E)^h(a,b)
        start=edge(a,b) in E
        def compatible(x,f):
            aa=edge(a,x) in E;bb=edge(b,x) in E
            return (aa or bb) if f else not (aa and bb)
        count=1 if need and all(compatible(x,start) for x in D) else (3 if need else 2)
        pending=set(D)
        for _ in range(count):
            f=edge(a,b) in E
            S=sorted(x for x in pending if compatible(x,f))
            E=reflect(E,a,b,S,f);moves.append((f,a,b,S));pending-=set(S)
        assert not pending
        earlier+=A
        expected={e for e in target if set(e)<=set(earlier)}
        for x in earlier:
            for C in later:
                if sum(h(x,y) for y in C)%2: expected.add(edge(x,C[0]))
        assert E==expected,(E,expected,A)
    assert E==target
    return moves

# Seeded exact regression tests: arbitrary internal edges, even cross sectors.
rng=Random(451201)
for test in range(1000):
    n=rng.randrange(1,21); blocks=[]
    for v in range(n):
        if not blocks or rng.randrange(3)==0: blocks.append([v])
        else: rng.choice(blocks).append(v)
    target={e for e in combinations(range(n),2) if rng.randrange(2)}
    for A,C in combinations(blocks,2):
        if sum(edge(x,y) in target for x in A for y in C)%2:
            target.symmetric_difference_update([edge(A[0],C[0])])
    good=lambda A:(len(A)-sum(e in target for e in combinations(A,2)))%2==1
    g=sum(good(A) for A in blocks)
    s=sum(good(A) and len(A)>=3 for A in blocks)
    moves=realize(target,blocks)
    assert len(moves)<=n-g+2*s
    badgood=[A for A in blocks if good(A) and len(A)>=3]
    merged=[A for A in blocks if A not in badgood]
    merged += [badgood[i]+badgood[i+1] if i+1<len(badgood) else badgood[i] for i in range(0,len(badgood),2)]
    moves=realize(target,merged)
    assert len(moves)<=n-g+2*((s+1)//2)
print('8 gadget certificates and 2000 legal-realization tests passed')
