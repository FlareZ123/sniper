#!/usr/bin/env python3
"""Finite algebra/replay checks for A112's exact 3-profile upper bound.
These checks do not replace the probabilistic matching/chain argument.
"""
from itertools import permutations, combinations
from fractions import Fraction as F
from math import comb

PATS = tuple(permutations(range(3)))
V = ((1,-1,0,0,0,0),(0,0,1,-1,0,0),(0,0,0,0,1,-1),
     (0,0,0,1,0,-1),(0,1,0,0,-1,0),(1,0,-1,0,0,0))
A = (3,2,2,1,1,0)
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))
def mul(s,v):
    return tuple(s*x for x in v)
def profile(p):
    z=[0]*6
    for i,j,k in combinations(range(len(p)),3):
        q=(p[i],p[j],p[k])
        rank=tuple(sum(y<x for y in q) for x in q)
        z[PATS.index(rank)]+=1
    return tuple(z)
def contrast(p,i):
    a,b=sorted(p[i:i+2])
    z=(0,)*6
    for j,u in enumerate(p):
        if j==i or j==i+1:
            continue
        band=0 if u<a else 1 if u<b else 2
        z=add(z,V[band+(3 if j>i else 0)])
    return z

def finite_profiles():
    count=0
    for n in range(2,8):
        for p in permutations(range(n)):
            base=list(p)
            for i in range(0,n-1,2):
                base[i:i+2]=sorted(base[i:i+2],reverse=True)
            z=profile(base)
            for i in range(0,n-1,2):
                c=contrast(base,i)
                assert sum(c)==0 and dot(A,c)==n-2
                q=base.copy()
                q[i],q[i+1]=q[i+1],q[i]
                assert sub(profile(q),profile(base))==c
                if p[i]<p[i+1]:
                    z=add(z,c)
            assert profile(p)==z
            count+=1
    print("exact swap table and simultaneous additivity:",count,"permutations")

def determinant(rows):
    a=[[F(x) for x in row] for row in rows]
    d=F(1)
    for k in range(len(a)):
        i=next((i for i in range(k,len(a)) if a[i][k]),None)
        if i is None: return F(0)
        if i!=k:
            a[i],a[k]=a[k],a[i]
            d=-d
        v=a[k][k]; d*=v
        for i in range(k+1,len(a)):
            t=a[i][k]/v
            for j in range(k,len(a)):
                a[i][j]-=t*a[k][j]
    return d

def basis_checks():
    coarse=[]; fine=[]
    for x in (F(1,4),F(3,4)):
        w=[add(mul(x,V[k]),mul(1-x,V[k+3])) for k in range(3)]
        for a,b in ((1,3),(1,5),(3,5)):
            t=add(add(mul(a,w[0]),mul(b-a,w[1])),mul(6-b,w[2]))
            coarse.append(mul(4,t))
        fine.extend([mul(4,sub(w[0],w[1])),mul(4,sub(w[1],w[2]))])
    assert all(sum(c)==0 and dot(A,c)==24 for c in coarse)
    assert all(sum(c)==0 and dot(A,c)==0 for c in fine)
    assert determinant(list(zip(*coarse[:5]))[:5])==61440
    assert determinant(list(zip(*fine))[:4])==64
    print("coarse and fine determinants: 61440, 64")

def chains(m):
    cs=[(0,)]
    for j in range(m):
        e=1<<j
        out=[]
        for c in cs:
            out.append(c+(c[-1]|e,))
            if len(c)>1:
                out.append(tuple(x|e for x in c[:-1]))
        cs=out
    return cs
def chain_checks():
    for m in range(13):
        cs=chains(m)
        assert len(cs)==comb(m,m//2)
        assert sorted(x for c in cs for x in c)==list(range(1<<m))
        for c in cs:
            assert c[0].bit_count()+c[-1].bit_count()==m
            for a,b in zip(c,c[1:]):
                assert a&b==a and b.bit_count()==a.bit_count()+1
    print("symmetric chain decompositions: m=0..12")

def recurrence():
    beta=F(1); s=F(0)
    for j in range(1,13):
        prev=beta
        beta=(2*beta+1)/5
        alpha=3*beta-1
        assert F(1,3)<beta<=F(3,5)
        assert beta+alpha/2==prev
        assert alpha==2*F(2,5)**j
        s+=alpha
        assert s==F(4,3)*(1-F(2,5)**j)
        assert F(9,2)+2*s<F(43,6)
    print("finite scale recurrence and limiting exponent: 43/6")

if __name__=="__main__":
    finite_profiles()
    basis_checks()
    chain_checks()
    recurrence()
    print("all exact finite checks passed")
