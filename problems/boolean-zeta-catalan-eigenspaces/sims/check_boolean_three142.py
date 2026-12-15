#!/usr/bin/env python3
"""Literal mod-9 K-positive transfer matrices; no external dependencies."""
from math import comb
import argparse

def bcount(m, sign):
    assert m >= 0 and m % 2 == 0
    return (m + (6 if sign == 1 else 2)) // 8

def expected(m, sign):
    b = bcount(m, sign)
    q, r = divmod(m, 3)
    if r == 0:
        a = bcount(q, sign)
        return {0: a, 1: b-a}
    if r == 1:
        a = bcount(q-1, sign)
        return {0: a, 1: b-a}
    a = bcount(q, -sign)
    return {1: a, 2: b-a}

def matrix(m, sign, modulus):
    # T_+=P(H+KHK)P-I = (I+K)(U+U^{-1})P-I.
    # Simultaneous K=+1,J=sign basis v_j=e_j+sign*e_{m-j}.
    inds = [j for j in range((m+1)//2) if (-1)**j == sign]
    if m % 4 == 0 and sign == 1:
        inds.append(m//2)
    def S(i,j):
        return 2*comb(j,i) if i<=j and (j-i)%2==0 else 0
    def f(i,j):
        return S(i,j)+(sign*S(i,m-j) if 2*j!=m else 0)
    return [[(f(i,j)+(-1)**i*f(m-i,j)-(i==j))%modulus for j in inds] for i in inds]

def rref(a, n):
    a = [[x%3 for x in row] for row in a]
    piv = []
    for j in range(n):
        k = len(piv)
        i = next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None: continue
        a[i],a[k]=a[k],a[i]
        if a[k][j]==2: a[k]=[2*x%3 for x in a[k]]
        for i in range(len(a)):
            if i==k or not a[i][j]: continue
            c=a[i][j]
            a[i]=[(x-c*y)%3 for x,y in zip(a[i],a[k])]
        piv.append(j)
    return a,piv

def charpoly(a):
    # Upper Hessenberg similarity followed by determinant recurrence.
    n=len(a);a=[r[:] for r in a]
    for j in range(n-2):
        k=j+1;i=next((i for i in range(k,n) if a[i][j]),None)
        if i is None: continue
        a[i],a[k]=a[k],a[i]
        for row in a: row[i],row[k]=row[k],row[i]
        inv=a[k][j]
        for i in range(k+1,n):
            c=a[i][j]*inv%3
            if not c: continue
            for h in range(j,n):a[i][h]=(a[i][h]-c*a[k][h])%3
            for row in a:row[k]=(row[k]+c*row[i])%3
    assert all(a[i][j]==0 for i in range(n) for j in range(i-1))
    p=[[1]]
    for j in range(n):
        z=[0]+p[j][:]
        for h,c in enumerate(p[j]):z[h]=(z[h]-a[j][j]*c)%3
        v=1
        for i in range(j-1,-1,-1):
            v=v*a[i+1][i]%3
            if not v:break
            c=v*a[i][j]%3
            for h,w in enumerate(p[i]):z[h]=(z[h]-c*w)%3
        p.append(z)
    return p[-1]

def product_roots(counts):
    p=[1]
    for c,k in counts.items():
        for _ in range(k):
            p=[(-c*p[0])%3]+[(p[i-1]-c*p[i])%3 for i in range(1,len(p))]+[p[-1]]
    return p

def check(m, sign):
    T=matrix(m,sign,9); n=len(T)
    if not n:
        assert bcount(m,sign)==0;return
    A=[[(x+(i==j))%9 for j,x in enumerate(row)] for i,row in enumerate(T)]
    R,piv=rref(A,n); free=[i for i in range(n) if i not in piv]
    b=len(free); assert b==bcount(m,sign),(m,sign,b)
    assert charpoly([[x%3 for x in row] for row in T])==product_roots({0:n-b,2:b})
    kernel=[]
    for j in free:
        v=[0]*n;v[j]=1
        for i,k in enumerate(piv):v[k]=-R[i][j]%3
        kernel.append(v)
    image=[[A[i][j]%3 for i in range(n)] for j in piv]
    basis=list(map(list,zip(*(kernel+image))))
    augmented=[row+[int(i==j) for j in range(n)] for i,row in enumerate(basis)]
    Z,piv2=rref(augmented,n);assert len(piv2)==n,(m,sign,'nonsemisimple root -1')
    inverse=[row[n:] for row in Z]
    columns=[]
    for v in kernel:
        w=[sum(x*y for x,y in zip(row,v))%9 for row in A]
        assert all(x%3==0 for x in w)
        w=[x//3 for x in w]
        columns.append([sum(x*y for x,y in zip(row,w))%3 for row in inverse[:b]])
    E=list(map(list,zip(*columns))) if b else []
    assert charpoly(E)==product_roots(expected(m,sign)), (m,sign,charpoly(E),expected(m,sign))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=200);args=ap.parse_args()
    count=0
    for m in range(2,args.max_m+1,2):
        for s in (1,-1):check(m,s);count+=1
    for s,excluded in [(1,[0,14,30,42,44,46]),(-1,[0,2,4,16,32,46])]:
        fail=[m%48 for m in range(48,96,2) if all(k%2==0 for k in expected(m,s).values())]
        assert fail==excluded,(s,fail)
    print(f'PASS {count} literal even transfer blocks, modulo 3 and first-order modulo 9; 36/48 classes detected')

if __name__=='__main__':main()
