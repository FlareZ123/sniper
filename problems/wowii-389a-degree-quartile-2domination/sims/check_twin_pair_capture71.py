#!/usr/bin/env python3
"""Exact local laws and connected all-order fixtures for low-twin capture."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product

P = Q(19,100)
T = 1-P

def block(l):
    yield frozenset([-2,-1]), 1-l*P/2
    for a,b in combinations(range(l),2):
        yield frozenset([a,b]), P/(l-1)

def f(d):
    return T**d*(T+d*P)

def w(d):
    return P/2*T**(d-3)*(T+(d-2)*P)

def bound():
    return Q(685,100)+sum((l-2)*w(7+i//2)/2 for i,l in enumerate([6]*6+[5]*5+[4]*4+[3]*3))+sum(f(d) for d in range(16,31))

def local_checks():
    checks=0
    for l in range(3,7):
        outcomes=list(block(l)); assert sum(p for _,p in outcomes)==1
        for i in range(l):
            assert sum(p for s,p in outcomes if i in s)==P
            event=sum(p for s,p in outcomes if -1 not in s and i not in s)
            assert event==(l-2)*P/2
            for j in range(l):
                if j==i: continue
                assert sum(p for s,p in outcomes if -1 not in s and i not in s and j in s)==event*Q(2,l-1)
        # Literal enumeration: vertex 0 has both low twins as neighbors,
        # optionally one leaf 1 of its own block, and three external
        # neighbors from distinct independent blocks/singletons.
        for own in [False,True]:
            for ext in product(range(3,7),repeat=2):
                a=Q(0)
                for (s,ps),(u,pu),(v,pv),(e,pe) in product(outcomes,block(ext[0]),block(ext[1]),[(0,T),(1,P)]):
                    if 0 not in s and len(s&{-2,-1})+int(own and 1 in s)+int(0 in u)+int(0 in v)+e<2:
                        a+=ps*pu*pv*pe
                degree=2+int(own)+3
                assert a<=(l-2)*w(degree)
                if not own: assert a==(l-2)*w(degree)
                checks+=1
    return checks

def fixture(M):
    assert M>=64 and M%4==0
    N=M//2
    types=[(d,j) for d in range(7,31) for j in range(2)]
    lowtypes=[(d,j) for d in range(3,7) for j in range(2)]
    A={ (d,j,i):set() for d,j in lowtypes+types for i in range(N)}
    blockof={}; leafdegree={}
    def add(a,b):
        assert a!=b and b not in A[a]; A[a].add(b); A[b].add(a)
    def rem(a,b): A[a].remove(b); A[b].remove(a)
    def switch(x,y,i,shift):
        a,b=(*x,i),(*x,(i+shift)%N)
        c,d=(*y,i),(*y,(i+shift)%N)
        rem(a,b);rem(c,d);add(a,d);add(b,c)
    for i in range(N):
        off=0
        for l in [6,5,4,3]:
            for d,j in types[off:off+l]:
                v=(d,j,i);blockof[v]=(l,i);leafdegree[v]=l
                for a in range(2):add((l,a,i),v)
            off+=l
        assert off==18
    for d,j in types:
        deg=d-2 if d<=15 else d
        for s in range(1,deg//2+1):
            for i in range(N):add((d,j,i),(d,j,(i+s)%N))
        if deg%2:
            for i in range(N//2):add((d,j,i),(d,j,i+N//2))
    for j in [0,1]:
        # Simultaneously switch all step-three edges, preserving each
        # vertex's multiset of neighbor indices.
        for i in range(N):switch((9,j),(30,j),i,3)
    for a,(x,y) in enumerate(zip(types,types[1:])):switch(x,y,0 if a%2==0 else 4,2)
    assert len(A)==28*M
    assert Counter(map(len,A.values()))=={d:M for d in range(3,31)}
    assert sorted(map(len,A.values()))[(len(A)+3)//4-1]==9
    assert sum(1 for v,ne in A.items() if v[0]==9 for u in ne if u[0]==30)==2*M
    for v,ne in A.items():
        if v[0]<7:
            assert ne==A[(v[0],1-v[1],v[2])] and all(u in blockof for u in ne)
        else:
            assert len({u[2] for u in ne if u[0]>=7})==len([u for u in ne if u[0]>=7])
            assert len([u for u in ne if u[0]<7])==(2 if v in blockof else 0)
    seen=set(); todo=[next(iter(A))]
    while todo:
        v=todo.pop()
        if v in seen:continue
        seen.add(v);todo.extend(A[v]-seen)
    assert len(seen)==len(A)
    expect=sum(1-v[0]*P/2 for v in A if v[0]<7)+P*sum(v[0]>=7 for v in A)
    expect+=sum((leafdegree[v]-2)*w(v[0]) if v in blockof else f(v[0]) for v in A if v[0]>=7)
    assert expect/M==bound() and expect<9*M
    print(f'PASS M={M} n={len(A)} expected/M={float(expect/M):.12f} long_edges={2*M}')

if __name__=='__main__':
    assert all(w(d)>w(d+1) for d in range(7,15))
    assert bound()<Q(893,100) and Q(893,100)+T/12<9
    print('PASS literal local profiles:',local_checks(), 'exact normalized bound:',bound())
    for M in [64,96,128]:fixture(M)
