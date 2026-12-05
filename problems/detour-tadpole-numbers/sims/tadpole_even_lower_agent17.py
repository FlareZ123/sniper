#!/usr/bin/env python3
"""Independent exact tie-closure checks of the even-tadpole formula.
Cycle vertices 0..m-1, tail t_i=m+i-1. No candidate-family assumption.
"""
from itertools import combinations
from math import isqrt


def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p)+1))


def bits(x):
    while x:
        b=x & -x
        yield b.bit_length()-1
        x-=b


def exact_ties(m,n):
    N=m+n
    def radius(a): return min(a%m,(-a)%m)
    D=[[0]*N for _ in range(N)]
    for i in range(N):
        for j in range(i):
            if i<m: d=m-radius(i-j)
            elif j<m: d=i-m+1+(m-radius(j) if j else 0)
            else: d=i-j
            D[i][j]=D[j][i]=d
    ties=[[0]*N for _ in range(N)]
    for i in range(N):
        for j in range(i):
            ties[i][j]=ties[j][i]=sum(1<<w for w in range(N)
                if w not in (i,j) and D[w][i]==D[w][j])
    return ties


def closure(ties, S, pending):
    full=(1<<len(ties))-1
    while pending:
        bit=pending & -pending
        pending^=bit
        w=bit.bit_length()-1
        extra=0
        for v in bits(S): extra|=ties[v][w]
        S|=bit
        pending|=extra & ~S
        if S|pending==full: return full
    return S


def maximal(ties,S):
    full=(1<<len(ties))-1
    if S==full or closure(ties,0,S)!=S: return False
    return all(closure(ties,S,1<<v)==full for v in bits(full^S))


def witness(h,n):
    t=lambda j:2*h+j-1
    r=1+(h%2)
    low=h+4+(h%2==0)
    if n==1: return 2,[0,t(1)]
    if h==3 and n==2: return 2,[1,t(2)]
    if h==3 and n==3: return 2,[2,t(1)]
    if n<low and h!=3:
        return 2,[h if h%2 else h-1,t(2)]
    if low<=n<=2*h-3:
        return 3,[h,t(r),t(h+2*r)]
    if h%2==0 and n==2*h-2:
        return 2,[h-1,t(n)]
    p0=3*h-r
    N=n+h
    assert N>=p0,(h,n)
    P=p0 if N<2*p0 else next(p for p in range(N//2+1,N+1) if prime(p))
    return 2,[h,t(P-h)]


def check(h,n):
    k,ws=witness(h,n)
    assert k==len(ws)==(3 if h+4+(h%2==0)<=n<=2*h-3 else 2)
    assert len(set(ws))==k and all(0<=v<2*h+n for v in ws)
    ties=exact_ties(2*h,n)
    S=sum(1<<w for w in ws)
    assert maximal(ties,S),(h,n,ws)
    pairs=0
    if k==3:
        for u,v in combinations(range(2*h+n),2):
            pairs+=1
            assert not maximal(ties,(1<<u)|(1<<v)),(h,n,u,v)
    return pairs

if __name__=='__main__':
    cases={(h,n) for h in range(2,15) for n in range(1,2*h+6)}
    cases|={(h,n) for h in range(2,20) for n in (5*h-5,5*h-4,5*h-3,5*h-2,5*h-1,5*h,6*h)}
    total=0
    for h,n in sorted(cases): total+=check(h,n)
    print(f'PASS: {len(cases)} graphs; {total} unordered pairs excluded at lower number 3')
