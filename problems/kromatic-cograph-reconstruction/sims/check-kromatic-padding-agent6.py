#!/usr/bin/env python3
"""Exact regression of exposed faces and residue grades for padding theorem.
Enumerate all labelled simple graphs on 1..5 vertices by default. No CAS.
Padding subset types are compressed by their number j of selected vertices.
"""
from itertools import combinations
from math import comb, gcd
from fractions import Fraction
import argparse

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return tuple(z)

def sub(p,q):
    return tuple((p[i] if i<len(p) else 0)-(q[i] if i<len(q) else 0)
                 for i in range(max(len(p),len(q))))

def evalp(p,x):
    z=0
    for a in reversed(p): z=z*x+a
    return z

def vanishes(p,r):
    return all(sum(p[i]*comb(i,k)*(-1)**(i-k)
                   for i in range(k,len(p)))==0 for k in range(r))

def profile(n,edges):
    independent=[s for s in range(1<<n) if all(s&e!=e for e in edges)]
    a=max(s.bit_count() for s in independent)
    tops=[s for s in independent if s.bit_count()==a]
    m=len(tops); U=0
    for t in tops: U|=t
    b=U.bit_count(); c=min(sum(bool(t&(1<<i)) for t in tops)
                          for i in range(n) if U&(1<<i))
    prof=[]
    for s in range(1<<n):
        v=[0]*(a+1)
        for t in independent:
            if t&s==t: v[t.bit_count()]+=1
        prof.append(tuple(v))
    return a,m,U,b,c,prof

def check(n,edges):
    a,m,U,b,c,prof=profile(n,edges)
    g=gcd(*prof[U][1:]); strict=(a*m)//c-b+1
    r=max(1,a,strict)
    assert (b+r)*c>a*m
    q=[tuple(comb(j,k) for k in range(j+1)) for j in range(r+1)]
    exposed=[]
    for s,p in enumerate(prof):
        for j in range(r+1):
            v=mul(p,q[j]); w=v[a+r] if len(v)>a+r else 0
            weight=m*(s.bit_count()+j)-(b+r)*w
            assert weight>=0
            if weight==0: exposed.append((s,j))
            if w==m:
                assert j==r and s&U==U
                assert vanishes(sub(v,mul(prof[U],q[r])),r)
            if vanishes(sub(v,(1,)),r): assert s==j==0
    assert exposed==[(0,0),(U,r)]
    assert gcd(*mul(prof[U],q[r])[1:])==1
    s=max(2,n,m+1,strict)
    while gcd(s,g)!=1: s+=1
    assert (b+s)*c>a*m and s>m and s>=n
    exposed=[]; second=[]; t=Fraction(-1,s)
    base=prof[U]
    for S,p in enumerate(prof):
        for j in range(s+1):
            v=mul(p,(1,j)); w=v[a+1]
            weight=m*s*(S.bit_count()+j)-(b+s)*w
            assert weight>=0
            if weight==0: exposed.append((S,j))
            if w==m*s: assert j==s and S&U==U
            if w==m*(s-1):
                assert j==s-1 and S&U==U
                second.append(S)
                delta=sub(p,base)
                assert evalp(mul(delta,(1,s)),t)==0
                val=evalp(mul(delta,(1,s-1)),t)
                assert (val==0 if S==U else val<0)
    assert exposed==[(0,0),(U,s)]
    assert second==[S for S in range(1<<n) if S&U==U]
    assert gcd(*mul(base,(1,s))[1:])==1
    return r,s

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=5)
    args=ap.parse_args(); total=0
    for n in range(1,args.max_n+1):
        pairs=[(1<<i)|(1<<j) for i,j in combinations(range(n),2)]
        maxr=maxs=0
        for mask in range(1<<len(pairs)):
            r,s=check(n,[e for i,e in enumerate(pairs) if mask>>i&1])
            maxr=max(maxr,r);maxs=max(maxs,s);total+=1
        print(f'n={n}: {1<<len(pairs)} graphs; maximum r={maxr}, s={maxs}')
    print(f'PASS: {total} graphs, both padding criteria')

if __name__=='__main__': main()
