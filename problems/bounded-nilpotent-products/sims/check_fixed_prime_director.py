#!/usr/bin/env python3
"""Finite diagnostics of the fixed-prime construction; not its uniform proof."""
from math import comb, factorial, gcd

def vp(a, p):
    assert a != 0
    a, n = abs(a), 0
    while a % p == 0:
        a //= p
        n += 1
    return n

def digit_pack(p, d, ell):
    n = d*ell-1
    j, width = 0, 1
    while width < d:
        j, width = j+1, width*p
    # q/d >= n + ell*p^(J-1) implies every low-digit inequality.
    q, L = p, 1
    while q < d*(n+ell*(width//p)) or L < j:
        q, L = q*p, L+1
    a = (q+d-1)//d
    for h in range(L+1):
        assert n*(a//p**h) <= ell*(q//p**h-1), (p,d,ell,h,q,a)
    cap = [q-1]*ell
    # Process all distinguishable digit tokens descending; each row is
    # represented by its own token multiplicities.
    for h in range(L-1,-1,-1):
        w = p**h
        demand = n*((a//w)%p)
        for col in range(ell):
            c = min(demand,cap[col]//w)
            cap[col] -= c*w
            demand -= c
        assert demand == 0
    assert sum(cap)==ell*(q-1)-n*a

def mixed_margin(p,d,ell):
    t, d0=0,d
    while d0%p==0:
        t,d0=t+1,d0//p
    assert d0>1
    j=p**t*(d0-1)+1
    C=sum(vp(d0-1-d0*h,p) for h in range(j))-vp(factorial(j),p)
    assert C>=0
    F=vp(factorial(d-1),p)
    W=(ell+1)*F+ell*(j+C)
    E0=d*(W+d)
    period=1
    z=p%d0
    while z!=1:
        z=z*p%d0
        period+=1
    hmax=max(vp(d0-1-d0*h,p) for h in range(j))
    for E in (E0,E0+1,E0+d-1,E0+2*d+1):
        B=(E+d-1)//d
        assert (d-1)*B+W<E
        assert p**min(E-B,d)>d-1
        # Choose a progression of exponents L-t to force p^(L-t)=1 mod d0.
        # Only residues modulo p^(hmax+1) matter for the valuation.
        b=((max(E-t,hmax+1,d.bit_length()*2)+period-1)//period)*period
        assert b+t>=E and b>hmax and pow(p,b,d0)==1
        residue=((d0-1)*pow(d0,-1,p**(hmax+1)))%(p**(hmax+1))
        assert all(vp(residue-h,p)==vp(d0-1-d0*h,p) for h in range(j))
    # Also directly check one small stabilized binomial valuation.
    b=((max(hmax+1,d.bit_length()*2)+period-1)//period)*period
    a=(p**b+d0-1)//d0
    assert a>j and vp(comb(a,j),p)==C

def f2_mul(f,g,q=32):
    out=set()
    for a,b in f:
        for c,d in g:
            if a+c<q and b+d<q:
                v=(a+c,b+d)
                if v in out: out.remove(v)
                else: out.add(v)
    return out

def literal():
    ws=[{(11,0)},{(11,0),(12,0)},{(0,11)},{(0,11),(0,12)},
        {(j,11-j) for j in range(12) if comb(11,j)%2}]
    assert len({frozenset(w) for w in ws})==5
    assert all(not f2_mul(w,f2_mul(w,w)) for w in ws)
    P={(0,0)}
    for w in ws:P=f2_mul(P,w)
    assert (24,31) in P
    print('literal F2 d=3 k=m=2: five distinct cube-zero factors, nonzero coefficient (24,31)')

if __name__=='__main__':
    primes=(2,3,5,7,11,13,17,19,23,29,31)
    n=0
    for p in primes:
        for d in range(2,81):
            u=d
            while u%p==0:u//=p
            if u==1:continue
            for ell in (1,2,3,5,10,20):
                digit_pack(p,d,ell)
                mixed_margin(p,d,ell)
                n+=1
    literal()
    print(f'{n} (p,d,ell) exact digit allocations and stable binomial valuations, four mixed modulus margins each: PASS')
