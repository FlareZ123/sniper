#!/usr/bin/env python3
"""Exact integer replay of finite normalized derivative-chain matching identity.
No external libraries.  Tests are corroboration, not the general proof.
"""
from functools import lru_cache
from math import factorial, comb
from random import Random


def add(a,b):
    n=max(len(a),len(b))
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n))


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return tuple(out)


def scale(a,c): return tuple(c*x for x in a)


def e_polys(b):
    """All elementary symmetric polynomials of y_i=1+b_i x."""
    e=[(1,)]+[(0,)]*len(b)
    for i,bi in enumerate(b):
        for j in range(i+1,0,-1): e[j]=add(e[j],mul(e[j-1],(1,bi)))
    return e


def match_poly(b,q):
    """Sum q-edge matching weights times squared unmatched (1+b_i x)."""
    @lru_cache(None)
    def go(mask,k):
        n=mask.bit_count()
        if k<0 or 2*k>n: return (0,)
        if not mask: return (1,) if k==0 else (0,)
        bit=mask&-mask; i=bit.bit_length()-1; rest=mask^bit
        out=(0,)
        if 2*k<n: out=mul((1,2*b[i],b[i]**2),go(rest,k))
        if k:
            r=rest
            while r:
                bit2=r&-r; j=bit2.bit_length()-1; r^=bit2
                w=(b[i]-b[j])**2
                if w: out=add(out,scale(go(rest^bit2,k-1),w))
        return out
    return go((1<<len(b))-1,q)


def trim(a):
    n=len(a)
    while n>1 and a[n-1]==0:n-=1
    return a[:n]


def test(b,q):
    n=len(b); m=n-2*q; e=e_polys(b)
    lhs=(0,)
    for j in range(2*q+1):
        lhs=add(lhs,scale(mul(e[m+j],e[n-j]),(-1)**(q+j)*factorial(m+j)*factorial(n-j)))
    right=match_poly(b,q)
    rhs=(0,)*(2*q)+scale(right,factorial(m)*factorial(m+q))
    assert trim(lhs)==trim(rhs),(b,q,lhs,rhs)
    from collections import Counter
    maxd=max(Counter(b).values())
    assert (trim(right)==(0,)) == (maxd>n-q)
    if maxd<=n-q:
        assert len(trim(right))==2*m+1
        assert all(v>0 for v in right)
        # For each root class, evaluate the exact factor multiplicity by
        # repeated division by (1+b_i x) over Q.
        from fractions import Fraction
        for bi,d in Counter(b).items():
            v=tuple(map(Fraction,trim(right))); mult=0
            while len(v)>1:
                u=[v[0]]
                for j in range(1,len(v)-1):u.append(v[j]-bi*u[-1])
                if v[-1]!=bi*u[-1]:break
                mult+=1;v=tuple(u)
            assert mult==2*max(0,d-q),(b,q,bi,d,mult)


def main():
    rng=Random(20261212);count=0
    for n in range(2,13):
        cases=[(1,)*n,tuple(range(1,n+1)),tuple([1]*(n-1)+[2]),tuple([1]*(n//2)+[2]*(n-n//2))]
        cases += [tuple(rng.randint(1,1+z%5) for _ in range(n)) for z in range(12)]
        for b in cases:
            for q in range(1,n//2+1):test(b,q);count+=1
    ac=0
    for a in range(31):
        for k in range(31):
            v=sum((-1)**j*comb(2*k,j)*factorial(a+j)*factorial(a+2*k-j) for j in range(2*k+1))
            assert v==factorial(a)*factorial(a+k)*factorial(2*k)//factorial(k)
            ac+=1
    print(f'PASS: {count} full polynomial identities, including degeneracy and real multiplicities; {ac} alternating coefficient identities')

if __name__=='__main__':main()
