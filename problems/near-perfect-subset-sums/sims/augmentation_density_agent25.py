#!/usr/bin/env python3
"""Independent exact enumeration of carry-obstruction survivors."""
from collections import defaultdict
from fractions import Fraction


def aug_min(a,b,p):
    ds=[];x,y=a,b
    while x or y:ds.append((x%p,p-1-y%p));x//=p;y//=p
    u=0;free=False
    for d,c in reversed(ds):
        u=p*u+(c if free else min(d,c))
        if d>c:free=True
    return a-u


def carries(a,b,p):
    c=v=0
    while a or b:c=int(a%p+b%p+c>=p);v+=c;a//=p;b//=p
    return v


def survives(a,b,p):return aug_min(a,b,p)<p**carries(a,b,p)


def table(p,N):
    T=p*(p+1)//2;U=p*(p-1)//2
    A=[{(0,0):1}]
    for _ in range(N):
        B=defaultdict(int)
        for (c,end),v in A[-1].items():
            B[c,0]+=v*(T if end==0 else U)
            B[c+1,1]+=v*(U if end==0 else T)
        A.append(B)
    return A


def total(p,L,A):
    T=p*(p+1)//2;U=p*(p-1)//2
    n=T**L
    for h in range(L):
        for ell in range(L-h):
            W=p**ell*(U*T**(L-h-ell-2) if ell<L-h-1 else 1)
            for c in range(h+1):
                v=c+1+ell
                if v>=h+1:
                    n+=W*U*(A[h].get((c,0),0)+A[h].get((c,1),0))
                else:
                    n+=W*(p-1)*(A[v].get((c,0),0)-(p**v if c==0 else 0))
    return n


def mul(A,B,N):
    C=[0]*(N+1)
    for i,a in enumerate(A[:N+1]):
        for j,b in enumerate(B[:N-i+1]):C[i+j]+=a*b
    return C


def div(A,B,N):
    assert B[0]==1
    C=[0]*(N+1)
    for i in range(N+1):C[i]=(A[i] if i<len(A) else 0)-sum(B[j]*C[i-j] for j in range(1,min(i+1,len(B))))
    return C


def add(*As):return [sum(A[i] for A in As if i<len(A)) for i in range(max(map(len,As)))]


def scale(A,a):return [a*x for x in A]


def rational_counts(p,N):
    T=p*(p+1)//2;U=p*(p-1)//2
    D=[1,-T,-p*T,p**4]
    W=div([1,-p], [1,-T],N+1)
    S00=div([1,-T],D,N+1)
    S01=div([0,U],D,N+1)
    A=[0]+scale(mul(W,div(add(S00,S01),[1,-p],N),N),U)
    diff=add(S00,scale(div([1],[1,0,-p*p],N),-1))
    B=scale(mul(W,div(diff,[1,-1],N),N),Fraction(p-1,p))
    return add(div([1],[1,-T],N),A,B)[:N+1]


if __name__=='__main__':
    ncases=0
    for p,M in ((2,9),(3,5),(5,3),(7,3),(11,2)):
        A=table(p,40);R=rational_counts(p,40)
        for L in range(41):
            got=total(p,L,A)
            assert got==R[L],(p,L,got,R[L])
            if L<=M:
                brute=sum(survives(a,b,p) for a in range(p**L) for b in range(p**L))
                ncases+=p**(2*L)
                assert brute==got,(p,L,brute,got)
        print('p',p,'counts L=0..6',R[:7])
    print('PASS 205 recurrence/series comparisons;',ncases,'literal ordered pairs')
