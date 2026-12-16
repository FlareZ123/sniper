#!/usr/bin/env python3
"""Exact checks for the fixed-slope low-unit local criterion.

All unbounded claims are analytic in the companion manuscript. This
replays the finite valuation tests against independent residue convolution,
and checks the explicit Schur and rank-one diagonalization identities.
"""
from itertools import combinations_with_replacement, product
from functools import lru_cache
from random import Random
from math import gcd


def valuation(n,p):
    assert n
    v=0
    while n%p==0:
        v+=1; n//=p
    return v


def conv(terms,mod):
    bits=1; mask=(1<<mod)-1
    for vals in terms:
        out=0
        for t in vals:
            out |= ((bits<<t)|(bits>>(mod-t))) & mask
        bits=out
        if bits==mask: break
    return bool(bits&1)


@lru_cache(maxsize=None)
def termset(p,K,w,a,res):
    mod=p**K
    xs=range(mod) if res is None else range(res,mod,p)
    return frozenset(a*p**w*x*x % mod for x in xs)


def odd_criterion(p,weights,units,residues):
    """residue None means unrestricted auxiliary coordinate."""
    forced=[i for i,x in enumerate(residues) if x not in (0,None)]
    assert forced
    m=min(weights[i] for i in forced)
    for L in range(m+1):
        options=[]
        for w,a,res in zip(weights,units,residues):
            if res not in (0,None):
                options.append((None,) if w>L else (a*res*res%p,))
            elif w<=L and (L-w)%2==0 and (res is None or L>=w+2):
                options.append((None,)+tuple(sorted({a*x*x%p for x in range(1,p)})))
            else:
                options.append((None,))
        for values in product(*options):
            if any(v is not None for v in values) and sum(v or 0 for v in values)%p==0:
                return True
    return False


def binary_criterion(weights,units,mask):
    forced=[i for i in range(len(weights)) if mask>>i&1]
    m=min(weights[i] for i in forced)
    for L in range(m+1):
        options=[]
        for i,(w,a) in enumerate(zip(weights,units)):
            if mask>>i&1:
                options.append(((w,a),) if w<=L+2 else (None,))
            else:
                options.append((None,)+tuple((w+2*k,a) for k in range(1,(L+2-w)//2+1) if w+2*k>=L))
        for values in product(*options):
            if not any(v is not None and v[0]==L for v in values): continue
            if sum(a*2**(w-L) for v in values if v is not None for w,a in [v])%8==0:
                return True
    return False


def binary_four(m,n,A,B,anisotropic):
    if not anisotropic or m%2 or n%2: return True
    return m!=n and (A+B)%8!=4


def test_diagonal():
    rng=Random(341203)
    tested=0
    for p in (5,7,11):
        for _ in range(500):
            auxiliary=rng.randrange(3)
            weights=[2]*auxiliary+[rng.randrange(1,4) for _ in range(4-auxiliary)]
            units=[rng.randrange(1,p) for _ in range(4)]
            res=[None]*auxiliary+[rng.randrange(p) for _ in range(4-auxiliary)]
            if not any(x not in (0,None) for x in res):continue
            m=min(w for w,x in zip(weights,res) if x not in (0,None))
            K=m+1; mod=p**K
            direct=conv([termset(p,K,w,a,x) for w,a,x in zip(weights,units,res)],mod)
            assert direct==odd_criterion(p,weights,units,res),(p,weights,units,res,direct)
            tested+=1
    print('odd diagonal cases',tested)
    tested=0
    for weights in combinations_with_replacement(range(1,4),4):
        for units in product((1,3,5,7),repeat=4):
            for mask in range(1,16):
                if mask.bit_count()%2==0:continue
                m=min(w for i,w in enumerate(weights) if mask>>i&1)
                K=m+3; mod=2**K
                direct=conv([termset(2,K,w,a,mask>>i&1) for i,(w,a) in enumerate(zip(weights,units))],mod)
                assert direct==binary_criterion(weights,units,mask),(weights,units,mask,direct)
                tested+=1
    print('binary diagonal cases',tested)
    tested=0
    for m,n,A,B,an in product(range(1,7),range(1,7),(1,3,5,7),(1,3,5,7),(False,True)):
        K=max(m,n)+3; mod=2**K
        direct=False
        for c,d in ((1,0),(0,1)):
            for x in termset(2,K,m,A,c):
                for y in termset(2,K,n,B,d):
                    z=(x+y)%mod
                    if not an or not z or valuation(z,2)%2:
                        direct=True;break
                if direct:break
            if direct:break
        assert direct==binary_four(m,n,A,B,an),(m,n,A,B,an,direct)
        tested+=1
    print('binary four-unit valuation cases',tested)


def lift_root(p,K,sigma,kappa):
    # q for odd p; t=2q for p=2, with sigma/4 integral.
    if p==2:
        S=sigma//4; a,b=1,S
    else:a,b=2,sigma
    t=0; base=1
    for _ in range(K):
        opts=[t+base*d for d in range(p) if (a*(t+base*d)+b*(t+base*d)**2-kappa)%(base*p)==0]
        assert len(opts)==1
        t=opts[0];base*=p
    return t


def test_isometry():
    examples=[(1,1,1,5,-4,-4),(-3,1,5,5,-6,-2),(-23,-3,9,25,-16,-4),(-55,33,37,57,-60,48),(10,-1,3,9,-3,-12),(28,-1,15,87,-45,-84),(1,-1,2,-2,4,-4),(21,28,27,-21,-28,-27),(16,27,29,-30,-30,18),(1,2,3,-1,-2,-3)]
    expected=[False,True,True,False]
    for slopes,want in zip(examples,expected):
        assert sum(a**3 for a in slopes)==0 and gcd(*slopes)==1
        a,b=slopes[-2:]; m,n=valuation(a,2),valuation(b,2)
        assert binary_four(m,n,a//2**m,b//2**n,True)==want
    rng=Random(34);checked=0
    for slopes,p in product(examples,(2,5,7,11,13)):
        a=sorted(slopes,key=lambda x: x%p==0)
        r=sum(x%p!=0 for x in a)
        if r not in (2,3,4,5):continue
        assert sum(x**3 for x in a)==0
        K=8; mod=p**K; I=a[2:r]; J=a[r:]
        k0=pow(a[1]**3,-1,mod)
        s=sum(x**3 for x in I); sigma=sum(x**3 for x in J)
        kappa=pow(a[1]**3+s,-1,mod)
        q=lift_root(p,K,sigma,kappa)
        for _ in range(20):
            y=[rng.randrange(mod) for _ in I]; c=[rng.randrange(mod) for _ in J]
            t=sum(x*x*z for x,z in zip(I,y)); z=sum(x*x*v for x,v in zip(J,c))
            orig=sum(x*v*v for x,v in zip(I,y))+sum(x*v*v for x,v in zip(J,c))+k0*(t+z)**2
            yp=[v+kappa*x*z for x,v in zip(I,y)]
            cp=[v+(q*x*z//2 if p==2 else q*x*z) for x,v in zip(J,c)]
            assert all((u-v)%p==0 for u,v in zip(y,yp)) and all((u-v)%p==0 for u,v in zip(c,cp))
            new=sum(x*v*v for x,v in zip(I,yp))+k0*sum(x*x*v for x,v in zip(I,yp))**2+sum(x*v*v for x,v in zip(J,cp))
            assert (orig-new)%mod==0,(slopes,p,r)
            checked+=1
    print('exact modular isometry cases',checked)


if __name__=='__main__':
    test_diagonal();test_isometry();print('PASS')
