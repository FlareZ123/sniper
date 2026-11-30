#!/usr/bin/env python3
"""Exact small rainbow checks for the value-sensitive split and finite cases."""
from itertools import permutations
from math import perm

def base_level(v):
    d=len(v)
    i=v.index(max(v))
    if i==0:
        bit=v[1]!=max(v[1:])
    else:
        bit=all(v[i-1]>x for x in v[:i-1]) and (i==d-1 or v[i-1]>v[i+1])
    return d-1-i+int(bit)

def refined_level(v,q):
    d=len(v)
    f=base_level(v)
    i=v.index(max(v))
    if i not in (0,d-1):
        return f
    w=v if i==0 else v[::-1]
    ranks=sorted(w,reverse=True)
    if list(w[:3])==ranks[:3] and w[3]!=ranks[3] and q-2*w[1]+w[2]>0:
        return f+(1 if i==0 else -1)
    return f

def delta_formula(d,q):
    raw=2*sum(perm(c-1,d-3)*max(0,q-2*b+c)
              for a in range(3,q+1) for b in range(2,a) for c in range(1,b))
    assert raw*(d-4)%(d-3)==0
    return raw*(d-4)//(d-3)

def check_refinement(d,q):
    base,refined={},{}
    for v in permutations(range(1,q+1),d):
        base[v]=base_level(v)
        refined[v]=refined_level(v,q)
        assert 0<=refined[v]<=d
    b=r=0
    for e in permutations(range(1,q+1),d+1):
        b+=base[e[:-1]]<base[e[1:]]
        r+=refined[e[:-1]]<refined[e[1:]]
    n=perm(q,d+1)
    assert b*d*(d-1)*(d+1)==n*((d-1)*d*(d-1)+2*(d-3))
    assert r-b==delta_formula(d,q),(d,q,b,r,r-b,delta_formula(d,q))
    print('refined',d,q,b,r,r-b)

def priority(v,k):
    d=len(v)
    for x in range(1,k+1):
        if x in v:
            return d-1-v.index(x)
    return d

def check_finite(d,q):
    k=q-d-1 if q>d+1 else 1
    count=0
    for e in permutations(range(1,q+1),d+1):
        count+=priority(e[:-1],k)<priority(e[1:],k)
    n=perm(q,d+1)
    den=d+1 if q==d+1 else d+2
    assert count*den==d*n,(d,q,count,n)
    print('finite',d,q,count,n)

if __name__=='__main__':
    for d,q in [(5,6),(5,7),(5,8),(5,9),(6,7),(6,8),(6,9),(7,8),(7,9)]:
        check_refinement(d,q)
    for d in range(2,7):
        for q in range(d+1,d+4):
            check_finite(d,q)
