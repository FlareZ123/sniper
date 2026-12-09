#!/usr/bin/env python3
"""Exact modular jet-rank and monomial Apéry checks; no CAS or dependencies."""
from heapq import heappush, heappop
from math import gcd

P = 1_000_000_007

def count(D, h):
    return sum(h-D*j+1 for j in range(h//D+1)) if h >= 0 else 0

def jet_columns(D, h, e):
    # k-th derivative of t^i exp(jt) at zero: (k)_i j^(k-i).
    return [[0 if k < i else falling(k,i)*pow(j,k-i,P)%P for k in range(e)]
            for j in range(h//D+1) for i in range(h-D*j+1)]

def falling(k,i):
    v=1
    for a in range(k-i+1,k+1): v=v*a%P
    return v

def rank(columns, p=P):
    basis={}
    for col in columns:
        v=[x%p for x in col]
        for i in range(len(v)):
            if not v[i]: continue
            if i in basis:
                c=v[i]; b=basis[i]
                for j in range(i,len(v)): v[j]=(v[j]-c*b[j])%p
            else:
                inv=pow(v[i],-1,p)
                basis[i]=[(a*inv)%p for a in v]
                break
    return len(basis)

def ap(g):
    e=min(g); a=[10**30]*e; a[0]=0; heap=[(0,0)]
    while heap:
        x,i=heappop(heap)
        if x!=a[i]: continue
        for v in g:
            j=(i+v)%e
            if x+v<a[j]: a[j]=x+v; heappush(heap,(a[j],j))
    return a

def red(g):
    e=min(g); a=ap(g)
    for q in range(e):
        b=[min(a[(i-v)%e]+v for v in g) for i in range(e)]
        if b==[v+e for v in a]: return q
        a=b
    raise AssertionError(g)

def main():
    tests=0
    for D in range(2,9):
        for e in range(2,101):
            h=0
            while count(D,h)<e:h+=1
            assert rank(jet_columns(D,h,e))==e,(D,e,h)
            if h: assert rank(jet_columns(D,h-1,e))==count(D,h-1)
            if D==2: assert (h+2)**2>=4*e and (h+1)**2<4*e
            tests+=1
    # e=6, v=t^3+t^5, characteristic-independent elementary coefficient matrix.
    sharp=[[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,0],
           [0,0,0,1,0,0],[0,0,0,1,0,1],[0,0,0,0,1,0]]
    for p in (2,3,5,7,11,P):
        assert rank(sharp,p)==6 and rank(sharp[:3]+[sharp[4]],p)==4
    monomial=0
    for D in range(2,7):
        for a in range(2,9):
            for b in range(D+1,D+12):
                if gcd(b,D)!=1: continue
                e=a*b
                assert red([e,e+1,D*e+b])==e-1
                assert red([D*e,D*(e+1),D*e+b])==b+D*a-2
                monomial+=1
    print(f'PASS {tests} characteristic-zero jet pairs (both adjacent ranks), 6 small-field sharp e=6 tests, {monomial} monomial root pairs')
if __name__=='__main__':main()
