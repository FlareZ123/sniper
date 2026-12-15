#!/usr/bin/env python3
"""Exact universal support-mask certificate for 4*p^2*q, distinct odd primes.

No finite prime bound: coefficients are checked in p=5+t and affine q
endpoints; p=3 is handled separately. The analytic proofs of projection
necessity and paired-fiber exclusion are in four-prime-square-agent49.md.
"""
from itertools import product
from math import comb

A = tuple(product(range(3), range(3), range(2)))
INDEX = {x:i for i,x in enumerate(A)}
ALL = (1 << len(A)) - 1
XW = (1,1,2)
YW = ((1,0,0),(-1,1,0),(0,-1,1))
P2 = (0,0,1)

def terms(m):
    return [t for i,t in enumerate(A) if m >> i & 1]

def levels(a,b,even=False):
    if a != b:
        return (max(a,b),)
    if a == 0:
        return (0,)
    return range(a + (not even))

def diff(a,b):
    return sum(1 << INDEX[t] for t in product(
        levels(a[0],b[0],True), levels(a[1],b[1]), levels(a[2],b[2])))

def projection(s,cuts):
    return tuple(max(0,a-b) for a,b in zip(s,cuts))

def additive_clauses():
    cs=set()
    for cuts in A:
        rem=tuple(a-b for a,b in zip((2,2,1),cuts))
        axes=[i for i,r in enumerate(rem) if r]
        if len(axes)<2:
            continue
        B=list(product(*(range(r+1) for r in rem)))
        images=[projection(t,cuts) for t in A]
        for axis in axes:
            def mixed(t):
                return t[axis]>0 and any(t[i]>0 for i in axes if i!=axis)
            mix=sum(1<<i for i,t in enumerate(images) if mixed(t))
            for b in B:
                if not mixed(b):
                    pre=sum(1<<i for i,t in enumerate(images) if t==b)
                    assert pre
                    cs.add(mix|pre)
    return sorted(c for c in cs if not any(d!=c and c&d==d for d in cs))

def coeffs(ts):
    """W(p,q)=A(p)+(q-1)B(p)."""
    ans=[[0]*3 for _ in range(2)]
    for x,y,z in ts:
        for i,c in enumerate(YW[y]):
            ans[z][i]+=XW[x]*c
    return tuple(tuple(row) for row in ans)

def add(*ps):
    out=[0]*max(map(len,ps))
    for p in ps:
        for i,c in enumerate(p):out[i]+=c
    return tuple(out)

def scale(p,s):return tuple(s*c for c in p)
def times_p2(p):return (0,0)+p
def shift(p,c):
    return tuple(sum(p[j]*comb(j,i)*c**(j-i) for j in range(i,len(p)))
                 for i in range(len(p)))
def val(p,x):return sum(c*x**i for i,c in enumerate(p))
def endpoint_polys(a,b):
    return (add(a,scale(b,2),(-11,0,-1)),
            add(a,times_p2(b),scale(b,-3),(9,0,-5)),
            add(a,times_p2(b),b,(-1,0,-5)))

GROUPS={
 'A': {0x3193,0x34c6,0x3583},
 'B': {0x6413,0x6452,0x6491,0x64d0,0x16003,0x16042,0x16081,0x160c0},
 'C': {0x6483},
 'D': {0x15595},
 'E': {0x16015,0x16054,0x16111,0x16150,0x16405,0x16444,0x16501,0x16540},
}
COST={
 'A': ((2,0,1),(4,0,0)),
 'B': ((-1,0,2),(3,0,0)),
 'C': ((-1,1,1),(4,0,0)),
 'D': ((-1,0,4),(1,0,0)),
 'E': ((-2,0,3),(2,0,0)),
}

def main():
    D=[[diff(a,b) for b in A] for a in A]
    clauses=additive_clauses()
    cover=[0]*(ALL+1)
    valid=bytearray(ALL+1)
    ncover=0
    for m in range(1,ALL+1):
        bit=m&-m; i=bit.bit_length()-1; r=m-bit
        v=cover[r]|D[i][i]; s=r
        while s:
            b=s&-s;s-=b
            v|=D[i][b.bit_length()-1]
        cover[m]=v
        if v==ALL:
            ncover+=1
            valid[m]=all(m&c for c in clauses)
    mins=[]
    for m in range(1,ALL+1):
        if not valid[m]:continue
        bits=m; minimal=True
        while bits:
            b=bits&-bits;bits-=b
            if valid[m-b]:minimal=False;break
        if minimal:mins.append(m)
    assert (ncover,sum(valid),len(mins))==(223984,223052,968)
    bad=set()
    for m in mins:
        a,b=coeffs(terms(m))
        assert any(z for _,_,z in terms(m))
        assert all(c>=0 for c in shift(add(b,(-1,)),3))
        for ep in endpoint_polys(a,b):
            s=shift(ep,5)
            assert s[0]>=-1 and all(c>=0 for c in s[1:])
            if s[0]<0:bad.add(m)
        for q in (5,7,11):
            t=max(9,q)+4*min(9,q)-1
            d=val(a,3)+(q-1)*val(b,3)-t
            assert d>=-1
            if d<0:bad.add(m)
    assert len(bad)==21 and bad==set().union(*GROUPS.values())
    for g,ms in GROUPS.items():
        for m in ms:
            S=terms(m)
            assert coeffs(S)==COST[g]
            assert not any(y and z for x,y,z in S)
            if g in 'BCE':
                T=set(projection(s,(1,0,0)) for s in S)
                expected=((0,0,1),(2,0,0)) if g in 'BC' else ((-1,0,2),(1,0,0))
                assert coeffs(T)==expected
            elif g=='A':
                for y in (1,2):
                    xx=[x for x,v,z in S if v==y]
                    assert len(xx)==1 and xx[0] in (0,1)
                assert ((0,0,0) in S) != ((1,0,0) in S)
            else:
                assert g=='D'
                assert [t for t in S if t[2]]==[(1,0,1)]
                assert (1,0,0) not in S
    print('PASS 262144 masks; cover',ncover,'admissible',sum(valid),'minimal',len(mins),'clauses',len(clauses))
    print('PASS',len(mins)*6,'symbolic/endpoint tests,',len(bad),'strict-subtarget mask types')
    for g,ms in GROUPS.items():print(g,' '.join(hex(m) for m in sorted(ms)))
    print('PASS all projected-cost and paired-fiber structural gates')
    return mins,clauses

if __name__=='__main__':main()
