#!/usr/bin/env python3
"""Exact coefficient checks and high-precision diagnostics of duplicate partitions."""
from collections import Counter
from decimal import Decimal as D, localcontext
from math import comb

def partitions(n):
    if n == 0:
        yield ()
    else:
        for p in partitions(n-1):
            yield p + ((n-1,),)
            for i, block in enumerate(p):
                yield p[:i] + (block+(n-1,),) + p[i+1:]

def coefficient_check(kmax=20):
    for t in range(2,kmax+1):
        # Coefficients of c_J and d_J, before (-1)^t u^t, doubled.
        z0=(t*t-4*t-4,-4)
        z1=(7*t-2*t*t,6)
        z2a=(-2*(t-2),-2)
        z2b=(2*comb(t-2,2),0)
        assert tuple(sum(x) for x in zip(z0,z1,z2a,z2b))==(2*(3-2*t),0)

def exact_W(s, k, partition):
    """Finite W from row-mask DP, evaluated in high precision (not a proof)."""
    with localcontext() as ctx:
        ctx.prec=70
        z=D(0); ss=D(s)
        dupmasks=[sum(1<<j for j in block) for block in partition]
        if s-1<len(dupmasks): raise ValueError('not enough rows')
        for J in range(1<<k):
            subsets=[]; L=J
            while L:
                if L.bit_count()>=2: subsets.append(L)
                L=(L-1)&J
            t=J.bit_count()
            row_types=Counter(dupmasks+[0]*(s-1-len(dupmasks)))
            dp={0:D(1)}
            for M,count in row_types.items():
                singleton=1-D(t+(M&J).bit_count())/ss
                choices=[(L,D(2)**((M&L).bit_count())/ss**L.bit_count()) for L in subsets]
                for _ in range(count):
                    nd={}
                    for used, v in dp.items():
                        nd[used]=nd.get(used,D(0))+v*singleton
                        for L, coeff in choices:
                            if not used & L:
                                key=used|L
                                nd[key]=nd.get(key,D(0))+v*coeff
                    dp=nd
            z+=sum((-1)**(t-used.bit_count())*v for used,v in dp.items())
        return +z

def main():
    coefficient_check()
    print('Third-order coefficient identity PASS, t=2..20')
    with localcontext() as ctx:
        ctx.prec=65
        u=(-D(1)).exp();p=1-u
        for k in (3,4,5):
            unique=tuple((j,) for j in range(k))
            for s in (80,320):
                ref=exact_W(s,k,unique)
                g=u*u*p**(k-3)*((2*k-3)*u-1)
                ratios=[]; seen=set()
                for par in partitions(k):
                    key=tuple(sorted(map(len,par)))
                    if key in seen:continue
                    seen.add(key)
                    C=sum(comb(len(b),2) for b in par)
                    if not C: continue
                    observed=(exact_W(s,k,par)-ref)*D(s)**3
                    ratios.append(float(observed/(g*C)))
                    assert observed>0
                print(f'k={k}, s={s}, {len(ratios)} nontrivial types, scaled ratios to prediction in [{min(ratios):.8f},{max(ratios):.8f}]')

if __name__=='__main__': main()
