"""Exact independent checks for Güday–Şahin A5 (Python standard library)."""
from itertools import product, permutations
from collections import Counter
from math import prod
from fractions import Fraction
import random

def sign(p):
    return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))

def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                out[i+j]+=x*y
    return out

def det_poly(a):
    r,m=len(a),len(a[0])-1
    L=[[[0]*(m+1) for h in range(r)] for i in range(r)]
    for i in range(r):
        L[i][i][0]=1
        for j in range(1,m+1):
            L[i][(i-j)%r][j]=-a[i][j]
    out=[0]*(m*r+1)
    for p in permutations(range(r)):
        t=[sign(p)]
        for i,h in enumerate(p):
            t=conv(t,L[i][h])
        out=[x+y for x,y in zip(out,t)]
    return out

def lag_poly(a):
    r,m=len(a),len(a[0])-1
    out=[0]*(m*r+1)
    for t in product(range(m+1),repeat=r):
        p=tuple((i-j)%r for i,j in enumerate(t))
        if len(set(p))!=r:
            continue
        out[sum(t)]+=sign(p)*prod(-a[i][j] if j else 1 for i,j in enumerate(t))
    return out

def sequence(a,initial,N):
    r,m=len(a),len(a[0])-1
    q=initial[:]
    while len(q)<N:
        n=len(q)
        q.append(sum(a[n%r][j]*q[n-j] for j in range(1,m+1)))
    return q

def det_exact(A):
    A=[list(map(Fraction,row)) for row in A]
    n=len(A)
    out=Fraction(1)
    for j in range(n):
        k=next((k for k in range(j,n) if A[k][j]),None)
        if k is None:
            return 0
        if k!=j:
            A[k],A[j]=A[j],A[k]
            out=-out
        pivot=A[j][j]
        out*=pivot
        for k in range(j+1,n):
            v=A[k][j]/pivot
            for l in range(j+1,n):
                A[k][l]-=v*A[j][l]
            A[k][j]=0
    return out

def source_allowed(t):
    r=len(t)
    return sum(t)%r==0 and all((i-t[i])%r!=(-t[0])%r for i in range(1,r))

def triple_counts(m,d):
    T=[t for t in product(range(m+1),repeat=3) if sum(t)==d]
    W=len(T)
    distinct=sum(len(set(t))==3 for t in T)
    S=sum(len(set(t))==3 and len({j%3 for j in t})==1 for t in T)
    true=sum(source_allowed(t) for t in T)
    return W,distinct,S,true

def main():
    rng=random.Random(4812)
    checks=0
    for r in range(2,7):
        for m in range(1,8):
            for _ in range(3):
                a=[[1]+[rng.randint(-2,2) for j in range(m)] for i in range(r)]
                D=det_poly(a)
                assert D==lag_poly(a)
                assert D[0]==1 and all(not x for j,x in enumerate(D) if j%r)
                q=sequence(a,[rng.randint(-2,2) for j in range(m)],3*m*r+1)
                for n in range(m*r,len(q)):
                    assert sum(D[j]*q[n-j] for j in range(m*r+1))==0
                checks+=1
    print("determinant/lag/recurrence checks:",checks)

    a=[[1,0,0,0,0,1] for i in range(4)]
    a[1][3]=a[3][1]=1
    T=[t for t in product(*[[j for j in range(6) if row[j]] for row in a])
       if source_allowed(t)]
    assert T==[(0,0,0,0),(0,3,0,1),(0,3,0,5),(0,3,5,0),(5,5,5,1),(5,5,5,5)]
    C=Counter(map(sum,T))
    q=sequence(a,[1,0,0,0,0],61)
    assert q[:21]==[1,0,0,0,0,1,0,0,0,0,1,1,0,1,0,1,1,0,1,1,1]
    assert (q[20]-sum(c*q[20-j] for j,c in C.items() if j))%2==1
    assert det_poly(a)==[1 if j==0 else -1 if j in (8,16,20) else 0 for j in range(21)]
    assert det_exact([[q[i+j] for j in range(20)] for i in range(20)])==2
    print("Conjecture 1: parity witness passed, Hankel determinant 2")

    assert triple_counts(6,9)==(37,30,6,25)
    for m in range(1,16):
        for d in range(0,3*m+1,3):
            W,V,S,N=triple_counts(m,d)
            assert 2*N==2*W-V+S
            fail=any((m-c)//3>=2 and 3<=d//3-c<=3*((m-c)//3)-3 for c in range(3))
            assert bool(S)==fail
    print("Conjecture 2: 25 vs 22; corrected counts and failure range passed")
    print("PASS")

if __name__=="__main__":
    main()
