#!/usr/bin/env python3
"""Literal binary symplectic matrices against exact joint rank-one laws."""
from collections import Counter
from random import Random
from spectral_rankone33 import transition,correction
from spectral_budget33 import correction as prior

def rank(A):
    piv={}
    for v in A:
        while v:
            i=v.bit_length()-1
            if i in piv:v^=piv[i]
            else:piv[i]=v;break
    return len(piv)

def matvec(A,x):
    return sum(((r&x).bit_count()%2)<<i for i,r in enumerate(A))

def transpose(A):
    return tuple(sum(((r>>j)&1)<<i for i,r in enumerate(A)) for j in range(len(A)))

def mult(A,B):
    return tuple(matvec(transpose(B),r) for r in A)

def swap(x,n):
    return ((x&((1<<n)-1))<<n)|(x>>n)

def params(H):
    N=len(H);n=N//2
    H2=mult(H,H)
    F=tuple(x^y^(1<<i) for i,(x,y) in enumerate(zip(H2,H)))
    a=N-rank(H);k=(N-rank(F))//2
    return a,k,N-rank(H2)-a,(N-rank(mult(F,F)))//2-k

def pair(H):
    N=len(H);H2=mult(H,H)
    F=tuple(x^y^(1<<i) for i,(x,y) in enumerate(zip(H2,H)))
    return N-rank(H),(N-rank(F))//2

def make_H(n,bits):
    N=2*n;A=[0]*N
    for i in range(N):
        for j in range(i,N):
            v=bits&1;bits>>=1
            A[i]|=v<<j
            if i!=j:A[j]|=(v^int(j==i+n))<<i
    return tuple(A[(i+n)%N] for i in range(N))

def literal(n,bits):
    H=make_H(n,bits);a,k,x,y=params(H)
    S=sum((-1 if (swap(z,n)&matvec(H,z)).bit_count()%2 else 1) for z in range(1<<(2*n)))
    assert abs(S)==1<<n
    sigma=S//(1<<n)
    expected=transition(n,a,k,x,y,sigma)
    actual=Counter()
    for z in range(1<<(2*n)):
        phi=swap(z,n)
        H1=tuple(r^(phi if (z>>i)&1 else 0) for i,r in enumerate(H))
        actual[pair(H1)]+=1
    assert dict(expected or ())==actual,(n,bits,(a,k,x,y,sigma),expected,actual)

def check_laws():
    rng=Random(3301215);forms=updates=0
    for n in range(1,6):
        N=2*n;m=N*(N+1)//2
        sample=range(1<<m) if n<=2 else (rng.getrandbits(m) for _ in range(250 if n==3 else 100))
        for bits in sample:
            literal(n,bits);forms+=1;updates+=1<<N
    print('literal joint nullity laws:',forms,updates,flush=True)

def check_bounds():
    cases=better=0
    for n in range(1,13):
        for a in range(n+1):
            for k in range(n-a+1):
                for p in (1,2):
                    for j in range(1,min(3,n-1)+1):
                        x=prior(n,a,k,j,p);y=correction(n,a,k,j,p)
                        assert 0<=y<=x
                        cases+=1;better+=y<x
    print('correction comparisons:',cases,better,flush=True)
    for cell in ((20,0,0,1,2),(30,12,2,1,2),(40,20,2,2,2),(45,20,2,3,2),(45,18,0,5,2)):
        x=prior(*cell);y=correction(*cell)
        print(cell,x.bit_length(),y.bit_length(),x/y if y else 'zero',flush=True)

if __name__=='__main__':
    check_laws();check_bounds()
