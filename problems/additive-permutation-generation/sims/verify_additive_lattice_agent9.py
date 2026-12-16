#!/usr/bin/env python3
"""Finite certificates for the exact lattice of additive permutations.
The unbounded induction is mathematical, using D&G's block construction.
The finite bases use deterministic matching search, followed by exact
unimodular column operations; no random acceptance or external libraries.
"""
from math import gcd
from itertools import permutations

class RNG:
    def __init__(self,s):self.s=s
    def shuffle(self,a):
        for i in range(len(a)-1,0,-1):
            self.s=(6364136223846793005*self.s+1442695040888963407)%(1<<64)
            j=self.s%(i+1);a[i],a[j]=a[j],a[i]

def sample(n,rng):
    r=n//2;p=[0]*n
    opts=[[(j,i+j-r) for j in range(n) if 0<=i+j-r<n] for i in range(n)]
    def rec(left,cm,sm):
        if not left:return True
        best=None;bo=None
        for i in left:
            op=[(j,s) for j,s in opts[i] if not ((cm>>j)&1 or (sm>>s)&1)]
            if not op:return False
            if bo is None or len(op)<len(bo):best=i;bo=op
        rng.shuffle(bo)
        for j,s in bo:
            p[best]=j-r
            if rec([i for i in left if i!=best],cm|1<<j,sm|1<<s):return True
        return False
    assert rec(list(range(n)),0,0)
    return p[:]

def additive(p):
    n=len(p);r=n//2;I=list(range(-r,r+1))
    return sorted(p)==I and sorted(i+j for i,j in zip(I,p))==I

def coords(v):
    assert sum(v)==0 and sum(i*x for i,x in enumerate(v))==0
    s=t=0;out=[]
    for x in v[:-2]:s+=x;t+=s;out.append(t)
    return out

def egcd(a,b):
    if b==0:return abs(a),1 if a>=0 else -1,0
    g,x,y=egcd(b,a%b)
    return g,y,x-(a//b)*y

def full_certificate(ps):
    n=len(ps[0]);d=n-2
    assert all(len(p)==n and additive(p) for p in ps)
    V=[coords([x-y for x,y in zip(p,ps[0])]) for p in ps[1:]]
    k=len(V)
    if k<d:return None
    # Append coefficient vectors to each column, tracking every operation.
    A=[v+[int(i==j) for i in range(k)] for j,v in enumerate(V)]
    for i in range(d):
        j=next((j for j in range(i,k) if A[j][i]),None)
        if j is None:return None
        A[i],A[j]=A[j],A[i]
        for j in range(i+1,k):
            a,b=A[i][i],A[j][i]
            if not b:continue
            g,x,y=egcd(a,b);assert g>0 and x*a+y*b==g
            u,v=A[i],A[j]
            A[i]=[x*s+y*t for s,t in zip(u,v)]
            A[j]=[-(b//g)*s+(a//g)*t for s,t in zip(u,v)]
        if A[i][i]==-1:A[i]=[-x for x in A[i]]
        if A[i][i]!=1:return None
        assert all(A[j][i]==0 for j in range(i+1,k))
    for i in range(d-1,-1,-1):
        for j in range(i+1,d):
            c=A[i][j];A[i]=[x-c*y for x,y in zip(A[i],A[j])]
    C=[a[d:] for a in A[:d]]
    # Independent direct identity, enough without trusting elimination.
    assert all(sum(C[i][j]*V[j][l] for j in range(k))==int(i==l) for i in range(d) for l in range(d))
    return C

def base(n):
    rng=RNG(92103+n);ps=[sample(n,rng)]
    for _ in range(128):
        ps.append(sample(n,rng))
        C=full_certificate(ps)
        if C is not None:return ps,C
    raise AssertionError('no certificate')

def starts(n,b):
    q=(n-b)//(2*b);L=b*q;s=(n-b)//2-L
    S=set(range(0,2*L,b))|{L+b+s+b*j for j in range(q)}|{L+s+b*j for j in range(q)}
    return S|{n-b-x for x in S}

def cover(n):
    return {i for b in (3,7,9,11) if n>=3*b for x in starts(n,b) for i in range(x,x+b-2)}

def verify():
    ps3=[[-0,1,-1],[1,-1,0]];assert full_certificate(ps3) is not None
    for n in range(7,22,2):
        ps,C=base(n);print('PASS base',n,len(ps),'direct integer basis identities',len(C))
    for n in range(23,601,2):assert cover(n)==set(range(n-2))
    # Order five: exhaustive finite exception and exact index-five congruence.
    I=list(range(-2,3));ps=[p for p in permutations(I) if additive(p)]
    assert len(ps)==6
    p0=ps[0];V=[coords([x-y for x,y in zip(p,p0)]) for p in ps[1:]]
    assert all(sum(v)%5==0 for v in V)
    # Congruence kernel basis H=(5,0,0),(4,1,0),(4,0,1),
    # map every V into H-coordinates and use same integer span test.
    U=[[(v[0]-4*v[1]-4*v[2])//5,v[1],v[2]] for v in V]
    # gcd of all 3x3 minors = index in Z^3 (elementary Smith form).
    from itertools import combinations
    def det(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    g=0
    for a,b,c in combinations(U,3):g=gcd(g,det(a,b,c))
    assert g==1
    print('PASS: order-five index 5; all 289 odd orders 23..599 covered')

if __name__=='__main__':verify()
