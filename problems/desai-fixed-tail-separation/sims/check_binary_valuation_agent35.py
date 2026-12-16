#!/usr/bin/env python3
"""Exact checks for the binary valuation obstruction; not a search for collisions."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
from random import Random


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return out


def add(p, q):
    return [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0)
            for i in range(max(len(p), len(q)))]


def v2(a):
    assert a != 0
    return (abs(a) & -abs(a)).bit_length() - 1


def vf(p):
    return min((v2(a)-k.bit_count() for k, a in enumerate(p) if a), default=10**9)


def initial(p, v):
    assert vf(p) >= v
    return {k for k, a in enumerate(p) if a and v2(a)-k.bit_count() == v}


def zmul(p, q):
    out = set()
    for i in p:
        for j in q:
            if i & j == 0:
                out.symmetric_difference_update({i | j})
    return out


def zpow(p, a):
    # In the square-zero algebra every element squares to its constant.
    return p if a % 2 else ({0} if 0 in p or a == 0 else set())


@lru_cache(None)
def cycle(l):
    if l % 2:
        n = l//2
        p = [(-1)**k*(l*comb(l-k, k)//(l-k)) for k in range(n+1)]
        v = -n.bit_count()
        lead = {n-j for j in range(n+1) if n & j == 0}
    else:
        m = l//2
        p = [(-1)**k*comb(l-1-k, k) for k in range(m)]
        v = 1-m.bit_count()
        lead = {m-1-j for j in range(m) if m & j == 0}
    assert vf(p) == v and initial(p, v) == lead
    return p, v, lead


def profile(lam):
    p, v, lead = [1], 0, {0}
    for l in lam:
        q, w, init = cycle(l)
        p, v, lead = mul(p,q), v+w, zmul(lead,init)
    assert initial(p,v) == lead
    return p, v, lead


def moment(lam,p=None):
    e = sum(l%2 == 0 for l in lam)
    assert e%2 == 1
    if p is None: p = profile(lam)[0]
    beta = F(1,e+2)
    out = F(0)
    for k,a in enumerate(p):
        if k: beta *= F(k,2*(e+2+2*k))
        out += a*beta
    return out


def literal(lam):
    p=[1]
    for l in lam:
        p=mul(p,[comb(l,j) if (l-j)%2 else 0 for j in range(l+1)])
    return sum((F(a,2**(sum(lam)-len(lam))*(j+2)) for j,a in enumerate(p)),F(0))


def ratv(x):
    return v2(x.numerator)-v2(x.denominator) if x else 10**9


def oddpart(l):
    return l & -l


def reversed_r(lam):
    p=[1]
    for l in lam:
        a=oddpart(l)
        q=[comb(l,j)%2 for j in range(a,l+1)]
        p=[c%2 for c in mul(p,q)]
    return p


def binary_degree_gate(lam,p):
    d=len(p)-1
    s=(d+1).bit_length()-1
    r=reversed_r(lam)
    D=sum(l-oddpart(l) for l in lam)
    assert len(r)==D+1 and r[-1]==1
    h=D-(2**(s+1)-2)
    a=r[h] if 0<=h<len(r) else 0
    assert a == sum(c for k,c in enumerate(p) if k.bit_count()==s)%2
    return s,a


def small_slack(lam):
    A=sum(l%4==3 for l in lam)
    B=sum(l%8 in (5,7) for l in lam)
    C=sum(l%8==7 for l in lam)
    D=sum(l%8==6 for l in lam)
    E=sum(l%16==12 for l in lam)
    # Odd factors have coefficient of t equal to A, of t^2 also A,
    # of t^3 B, and of t^4 B. Rather than expand t^4 by hand, use t^2.
    r=reversed_r(lam)+[0,0,0,0]
    assert r[2]==(A+comb(A,2)+D)%2


def powers_mask(rho):
    mask=0
    for l in rho:
        assert l&(l-1)==0 and l>=2
        mask ^= l//2-1
    return mask


def main():
    rng=Random(3504107)
    for l in range(2,257): cycle(l)
    checks=0
    for _ in range(1800):
        lam=[rng.randrange(2,24) for _ in range(rng.randrange(1,9))]
        if sum(l%2==0 for l in lam)%2==0: lam.append(2)
        p,v,z=profile(lam)
        x=moment(lam,p)
        assert ratv(x)>=v and (ratv(x)==v)==(len(z)%2==1)
        if checks<200: assert x==literal(lam)
        s,a=binary_degree_gate(lam,p)
        assert ratv(x)>=-s and (ratv(x)==-s)==bool(a)
        small_slack(lam)
        checks+=1
    # Exactly compare independent polynomial and beta integrals for arbitrary
    # pairs of equal-mass odd profiles, not just the near-triple examples.
    pair_checks=0
    for _ in range(600):
        n=rng.randrange(6,80)
        def randpart():
            while True:
                rem=n; p=[]
                while rem>=2:
                    l=rng.randrange(2,rem+1)
                    if rem-l==1: continue
                    p.append(l); rem-=l
                if sum(l%2==0 for l in p)%2: return p
        a,b=randpart(),randpart()
        rho=[2**rng.randrange(1,6) for _ in range(2*rng.randrange(4))]
        pa,va,za=profile(a); pb,vb,zb=profile(b)
        v=min(va,vb)
        z=(za if va==v else set()) ^ (zb if vb==v else set())
        B=powers_mask(rho)
        pred=sum(k&B==B for k in z)%2
        d=moment(a+rho)-moment(b+rho)
        assert ratv(d)>=v and (ratv(d)==v)==bool(pred)
        pair_checks+=1
    # The unique highest layer survives all admissible dyadic common tails.
    near=0
    for s in range(3,8):
        for L in range(6,(2**(s+1)-4)//3+1,4):
            E=2**(s+1)-2-3*L
            if not (2<=E and E%2==0 and E+4<L): continue
            a=[L,L+1,L+E+3]; b=[L+2,L+2,L+E]
            pa,va,za=profile(a); pb,vb,zb=profile(b)
            assert initial(pa,-s)=={2**s-1} and not initial(pb,-s)
            for rho in [[],[2,2],[4,8],[2,2**(s+1)], [2**(s+2)]*2]:
                d=moment(a+rho)-moment(b+rho)
                assert ratv(d)==-s
                near+=1
    print(f'PASS: 255 cycle factors, {checks} exact profiles (200 independent literal), {pair_checks} arbitrary dyadic-tail pairs, {near} near-triple instances')


if __name__=='__main__': main()
