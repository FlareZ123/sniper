#!/usr/bin/env python3
"""Exact diagnostics of the two-conic chord-discriminant kernel."""
from itertools import combinations
from random import Random

def chi(a,p):
    a%=p
    if not a:return 0
    return 1 if pow(a,(p-1)//2,p)==1 else -1

def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def adj(a):
    c=[cross(a[1],a[2]),cross(a[2],a[0]),cross(a[0],a[1])]
    return tuple(zip(*c))
def matvec(a,b):return tuple(dot(row,b) for row in a)
def trans(a):return tuple(zip(*a))
def mm(a,b):return tuple(tuple(dot(row,col) for col in trans(b)) for row in a)
def norm(a,p):
    b=next(x%p for x in a if x%p)
    return tuple(x*pow(b,-1,p)%p for x in a)
def conic(t,p):
    s,u=t;return(s*s%p,s*u%p,u*u%p)
def chord(t,v,p):
    s,u=t;a,b=v
    return(u*b%p,(-s*b-a*u)%p,s*a%p)

def check(p,rng):
    ts=[(x,1) for x in range(p)]+[(1,0)]
    C=[conic(t,p) for t in ts]
    M=((0,0,1),(0,-2,0),(1,0,0))
    while True:
        A=tuple(tuple(rng.randrange(p) for _ in range(3)) for _ in range(3))
        if dot(A[0],cross(A[1],A[2]))%p==0:continue
        C2=[norm(matvec(A,c),p) for c in C]
        if set(C2)!=set(C):break
    B=adj(A);M2=mm(mm(trans(B),M),B);D=adj(M2)
    K=[]
    for i,t in enumerate(ts):
        row=[]
        for j,v in enumerate(ts):
            l=chord(t,v,p)
            n=sum(dot(l,c)%p==0 for c in C2)
            k=chi(-dot(l,matvec(D,l)),p)
            assert n==1+k
            row.append(k)
        K.append(row)
    assert K==[list(row) for row in zip(*K)]
    exc=[i for i,c in enumerate(C) if dot(c,matvec(M2,c))%p==0]
    assert len(exc)<=4
    forms=[]
    for t in ts:
        def d(v):
            l=chord(t,v,p);return -dot(l,matvec(D,l))%p
        a=d((1,0));c=d((0,1));b=(d((1,1))-a-c)%p
        forms.append(norm((a,b,c),p))
    for i in range(p+1):
        a,b,c=forms[i]
        assert ((b*b-4*a*c)%p==0)==(i in exc)
        if i not in exc:
            assert abs(sum(K[i]))<=2
            assert sum(forms[j]==forms[i] for j in range(p+1))<=2
    for i,j in combinations(range(p+1),2):
        corr=sum(a*b for a,b in zip(K[i],K[j]))
        if i not in exc and j not in exc and forms[i]!=forms[j]:
            assert abs(corr)<=3*p**.5+3
        if (i in exc)!=(j in exc):assert abs(corr)<=3

if __name__=='__main__':
    rng=Random(5207);runs=0
    for p in (5,7,11,13,17,19,23,29,31,37,43,59):
        for _ in range(12):check(p,rng);runs+=1
    print(f'PASS: {runs} pairs of distinct nonsingular conics; exact chord counts and all row correlations')
