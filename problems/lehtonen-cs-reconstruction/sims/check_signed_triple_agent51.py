#!/usr/bin/env python3
"""Exact signed-triple reconstruction obstructions, N>=10."""
from itertools import combinations, permutations

def sign_order(xs):
    return (-1)**sum(x>y for i,x in enumerate(xs) for y in xs[i+1:])

def epsilon(N,T):
    g=sorted(t//2 for t in T)
    return -1 if len(set(g))<3 or g==[0,2,4] else 1

def h(N,i,j,t):
    T=(i,j,t)
    return sign_order(T)*(-1)**sum(T)*epsilon(N,T)

def local_order(N,I):
    U=[x for x in range(N) if x not in I]
    M=len(U)
    b={j:epsilon(N,(*I,j))*(-1)**t for t,j in enumerate(U)}
    sig=1 if sum(b.values())>=0 else -1
    assert abs(sum(b.values()))==N%2
    even=[j for j in U if b[j]==sig]
    odd=[j for j in U if b[j]!=sig]
    assert len(even)==(M+1)//2 and len(odd)==M//2
    O=[even[t//2] if t%2==0 else odd[t//2] for t in range(M)]
    if sign_order(O)!=sig:
        O[0],O[2]=O[2],O[0]
    assert sign_order(O)==sig
    for j in U:
        assert sign_order([x for x in O if x!=j])==epsilon(N,(*I,j))
    return O

def check(N):
    assert N>=10
    for i,j in combinations(range(N),2):
        s=sum(h(N,i,j,t) for t in range(N) if t not in (i,j))
        assert abs(s)==N%2
        local_order(N,(i,j))
    a,b,c,d,e=range(0,10,2)
    assert [epsilon(N,T) for T in [(a,b,c),(a,d,e),(a,b,d),(a,c,e),(a,b,e),(a,c,d)]]==[1,1,1,-1,1,1]
    for p in permutations([b,c,d,e]):
        s=lambda x,y: 1 if p.index(x)<p.index(y) else -1
        assert len({s(b,c)*s(d,e),-s(b,d)*s(c,e),s(b,e)*s(c,d)})==2
    return N*(N-1)//2,N*(N-1)*(N-2)//2

if __name__=='__main__':
    totals=[0,0]
    for N in range(10,41):
        totals=[x+y for x,y in zip(totals,check(N))]
    print('PASS N=10..40; local orders:',totals[0],'; deletion checks:',totals[1])
