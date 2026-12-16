#!/usr/bin/env python3
"""Literal witness checks for the class-two free-source off-ray theorem.
No external group library. This checks the witness formulas and finite
quadratic quotients; the all-target exclusion is proved analytically.
"""
from itertools import product


def mul(x, y, m, shift):
    a,b,c = x
    u,v,w = y
    return ((a+u)%m, (b+v)%m, (c+w+shift*a*v)%(shift*m))


def inv(x,m,shift):
    a,b,c = x
    return (-a%m,-b%m,(-c+shift*a*b)%(shift*m))


def power(x,k,m,shift):
    out=(0,0,0)
    while k:
        if k&1:
            out=mul(out,x,m,shift)
        x=mul(x,x,m,shift)
        k//=2
    return out


def comm(x,y,m,shift):
    return mul(mul(mul(x,y,m,shift),inv(x,m,shift),m,shift),inv(y,m,shift),m,shift)


def tag(x,shift):
    a,b,c=x
    return (a%2,b%2,c%2 if shift==2 else 0)


def quadratic(t):
    a,b,c=t
    return (a*b+c)%2


def polar(t,u):
    return (t[0]*u[1]+t[1]*u[0])%2


def check(e,shift):
    m=2**e
    T=2**(3*e-2)
    roots=[]
    fibers={}
    for x in product(range(m),range(m),range(shift*m)):
        t=tag(x,shift)
        fibers[t]=fibers.get(t,0)+1
        isroot=power(x,m,m,shift)==(0,0,0)
        assert isroot==(quadratic(t)==0),(e,shift,x)
        if isroot: roots.append(x)
    assert len(fibers)==4*shift and set(fibers.values())=={T}
    lines=2 if shift==1 else 3
    assert len(roots)==(lines+1)*T
    # Exhaustive literal pair counts for the small witness groups.
    pairs=0
    if e<=3:
        for x in roots:
            for y in roots:
                ok=power(comm(x,y,m,shift),m//2,m,shift)==(0,0,0)
                assert ok==(polar(tag(x,shift),tag(y,shift))==0)
                pairs+=ok
        assert pairs==T*T*(1+lines*3)
    # Enumerate quotient tuples independently for every d<=6.
    singular=[v for v in fibers if not quadratic(v)]
    for d in range(1,7):
        n=sum(all(not polar(x,y) for i,x in enumerate(xs) for y in xs[:i])
              for xs in product(singular,repeat=d))
        assert n==1+lines*(2**d-1)
        if d>=2:
            v=(n&-n).bit_length()-1
            assert v==(shift-1)
    print(f'e={e} shift={shift} order={shift*m**3} roots={len(roots)} T={T} literal_pairs={pairs if e<=3 else "not-run"} PASS')


if __name__=='__main__':
    for e in range(2,6):
        for shift in (1,2):
            check(e,shift)
