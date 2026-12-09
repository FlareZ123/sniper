#!/usr/bin/env python3
"""Independent exact Smith-normal-form checks for the dominant-transversal lattice theorem."""
from itertools import combinations
from math import prod
from random import Random
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ
rng=Random(20261202)

def check_latin(L):
    n=len(L); target=set(range(n))
    assert all(set(r)==target for r in L+list(zip(*L)))
    assert all(L[i][i]==i for i in range(n))

def random_latin(n):
    avail=[set(range(n)) for _ in range(n)]; L=[]
    for _ in range(n):
        match={}
        order=list(range(n)); rng.shuffle(order)
        def augment(c,seen):
            symbols=sorted(avail[c]);rng.shuffle(symbols)
            for s in symbols:
                if s in seen:continue
                seen.add(s)
                if s not in match or augment(match[s],seen):
                    match[s]=c;return True
            return False
        for c in order:assert augment(c,set())
        row=[-1]*n
        for s,c in match.items():row[c]=s;avail[c].remove(s)
        L.append(row)
    return L

def transversal(L):
    n=len(L);T=[-1]*n
    def rec(rows,cols,syms):
        if not rows:return True
        r=min(rows,key=lambda a:sum(L[a][c] in syms for c in cols))
        for c in sorted(cols):
            s=L[r][c]
            if s in syms:
                T[r]=c
                if rec(rows-{r},cols-{c},syms-{s}):return True
        return False
    return T if rec(set(range(n)),set(range(n)),set(range(n))) else None

def normalize(L,T):
    n=len(L);S={L[i][T[i]]:i for i in range(n)}
    return [[S[L[i][T[j]]] for j in range(n)] for i in range(n)]

def random_idempotent(n):
    while True:
        L=random_latin(n);T=transversal(L)
        if T is not None:return normalize(L,T)

def half(n):
    m=(n-1)//2;b=m+1;S=random_idempotent(m);L=[[0]*n for _ in range(n)]
    for r in range(m):
        for c in range(m):L[r][c]=S[r][c]
        for c in range(b):L[r][m+c]=m+(r+1+c)%b
    for r in range(b):
        for c in range(m):L[m+r][c]=m+(r+c+1)%b
        for c in range(b):L[m+r][m+c]=m+r if r==c else (r-c)%b-1
    check_latin(L);return L

def maximum_compatible_subsquare(L):
    n=len(L);m=(n-1)//2
    for U in combinations(range(n),m):
        S=set(U)
        if all(L[r][c] in S for r in U for c in U):return True
    return False

def lattice_order(L):
    n=len(L);A=sp.zeros(3*n,n*(n-1));j=0
    for r in range(n):
        for c in range(n):
            if c==r:continue
            A[r,j]=A[n+c,j]=A[2*n+L[r][c],j]=1;j+=1
    def index(B):
        D=smith_normal_form(B,domain=ZZ)
        return prod(abs(D[i,i]) for i in range(min(D.shape)) if D[i,i])
    x=index(A);y=index(A.row_join(sp.ones(3*n,1)))
    assert x%y==0;return int(x//y)

def multiplicity_cases():
    checked=0;valid=0
    def comp(n,k):
        if k==1:yield (n,);return
        for j in range(n+1):
            for tail in comp(n-j,k-1):yield (j,)+tail
    for n in range(5,18,2):
        for mod in (2,3,4,5,7,8,9):
            p=next(p for p in (2,3,5,7) if mod%p==0)
            if (n-1)%p or (mod>5 and n>11):continue
            u=(2-n)%mod;inv=pow(u,-1,mod)
            for m in comp(n,mod):
                checked+=1
                ok=True
                for a,ma in enumerate(m):
                    if not ma:continue
                    for t in range(mod):
                        x=inv*t%mod;y=(t-a)%mod
                        if m[x]-(x==a)!=m[y]-(y==a):ok=False;break
                    if not ok:break
                if ok:
                    valid+=1
                    support={a for a in range(mod) if m[a]}
                    assert support=={0} or (mod%2==0 and support=={0,mod//2} and m[mod//2]==m[0]+1),(n,mod,m)
    return checked,valid

def main():
    L7=[[1,0,2,6,5,4,3],[0,2,1,4,3,6,5],[2,1,0,5,6,3,4],[6,4,5,3,1,2,0],[5,3,6,1,4,0,2],[4,6,3,2,0,5,1],[3,5,4,0,2,1,6]]
    test=[normalize(L7,list(range(7)))]
    for n in range(5,18,2):
        test.append([[(i+j)*((n+1)//2)%n for j in range(n)] for i in range(n)])
        test += [random_idempotent(n) for _ in range(8)]
        if n>=7:test += [half(n) for _ in range(4)]
    counts={1:0,2:0}
    for L in test:
        check_latin(L);n=len(L);pred=2 if n%4==1 and maximum_compatible_subsquare(L) else 1
        actual=lattice_order(L);assert actual==pred,(L,pred,actual);counts[actual]+=1
    print('Smith normal form cases',len(test),counts,'PASS')
    print('normalized multiplicity cases, valid',multiplicity_cases(),'PASS')
if __name__=='__main__':main()
