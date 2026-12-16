#!/usr/bin/env python3
"""Exact checks for the sharp small-b frontier theorem."""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import importlib.util


def prod(seq):
    z=F(1)
    for a in seq:z*=a
    return z


def qbin(q,n,k):
    return prod((q**(n-i)-1)/(q**(k-i)-1) for i in range(k))


def identities():
    sep=mul=lag=0
    for q in map(F,['3/2','2','5/2','3']):
        p=1/q
        def pp(k):return prod(1-p**i for i in range(1,k+1))
        for k in range(13):
            for i in range(k+1):
                lhs=q**((k-i)*(k-i-1)//2)*qbin(q,k,i)
                rhs=q**((k*k-k-i*i+i)//2)*prod(1-p**(k-r) for r in range(i))/pp(i)
                assert lhs==rhs;sep+=1
        for m in range(1,13):
            xs=[p**j for j in range(m)]
            for x in [F(0),p**(m-1),p**m,p**(m+5)]:
                for j,y in enumerate(xs):
                    value=abs(prod((x-r)/(y-r) for i,r in enumerate(xs) if i!=j))
                    bound=p**((m-1-j)*(m-j)//2)/pp(m-1)**2
                    assert value<=bound;lag+=1
        for t in map(F,['1/32','1/3','1','7/3']):
            S=[prod(1+t*q**i for i in range(1,n+1)) for n in range(26)]
            trace=F(0)
            for k in range(12):
                c=[S[k]/S[j]*(-1)**(k-j)*q**((k-j)*(k-j-1)//2)*qbin(q,k,j) for j in range(k+1)]
                if k:assert c[k-1]==-(1+t*q**k)*qbin(q,k,1)
                norm=sum(a*b*S[i+j] for i,a in enumerate(c) for j,b in enumerate(c))
                d=sum(a*b*S[i+j+1] for i,a in enumerate(c) for j,b in enumerate(c))/norm
                trace+=d
                assert trace==(1+t*q**(k+1))*qbin(q,k+1,1);mul+=1
    print('Separated inverse:',sep,'multiplication traces:',mul,'Lagrange bounds:',lag,flush=True)


def upper():
    here=Path(__file__).parent
    path=here/'check-large-rho-upper-agent28.py'
    if not path.exists():path=here/'check_large_rho_upper.py'
    spec=importlib.util.spec_from_file_location('upper',path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    for B in [100,400,900]:
        for off in [8,10]:
            k=2*isqrt(B)+off
            Q,scale=module.witness(B,k,k)
            assert Q<0
            print(f'B={B} L=k={k} offset={off} Q/eta^2={float(Q/scale):+.12g}',flush=True)


if __name__=='__main__':identities();upper()
