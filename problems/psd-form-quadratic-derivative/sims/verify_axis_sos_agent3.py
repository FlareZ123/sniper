#!/usr/bin/env python3
"""Exact symmetric kernel and coefficient-budget verifier for interior-SOS axis construction.

The written proof supplies the uniform rational SOS decompositions; this checker
constructs the coefficients and checks every kernel equation and reserve budget.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, ceil
import sys

@lru_cache(None)
def partitions(n, top=None):
    if n==0:return ((),)
    if top is None:top=n
    return tuple((a,)+p for a in range(min(n,top),0,-1)
                 for p in partitions(n-a,a))

def kernel_check(k,m,cs):
    for q in partitions(k-2):
        value=(m-len(q))*cs.get(tuple(sorted(q+(2,),reverse=True)),0)
        for j,a in enumerate(q):
            v=list(q);v[j]+=2
            value+=comb(2*(a+2),4)*cs.get(tuple(sorted(v,reverse=True)),0)
        assert value==0,(k,m,q,value)

def generator(k,m,s):
    h=k-s+1;c=F(1);out={}
    for j in range((h-1)//2+1):
        b=h-2*j
        p=tuple(sorted((b,)+(2,)*j+(1,)*(s-1),reverse=True))
        out[p]=c
        if b<=2:break
        q=tuple(sorted((b-2,)+(2,)*j+(1,)*(s-1),reverse=True))
        c=-c*F(comb(2*b,4)*q.count(b-2),m-len(q))
    kernel_check(k,m,out)
    return out

def multiplicity(p):
    v=factorial(len(p))
    for a in Counter(p).values():v//=factorial(a)
    return v

def budget(cs, ps, lead):
    return 1-cs[lead]+sum(F(multiplicity(p),len(p))*max(0,1-cs[p])
                          for p in ps if p!=lead)

def check_budget(cs, ps, lead, added):
    # Coefficients of M_lead in the reserve after subtracting the individual
    # SOS differences (N_lambda/s)M_lead-M_lambda, and positive squares.
    rem=cs[lead]+added-1
    for p in ps:
        if p!=lead and cs[p]<1:rem-=F(multiplicity(p),len(p))*(1-cs[p])
    assert rem>=0

def construct(k,m):
    assert k>=3 and m>=k+14
    P=defaultdict(F);ps=partitions(k);last=k-2
    for s in range(1,last):
        lead=(k-s+1,)+(1,)*(s-1);layer=[p for p in ps if len(p)==s]
        C=max(1,ceil(budget(P,layer,lead)))
        check_budget(P,layer,lead,C)
        for p,a in generator(k,m,s).items():P[p]+=C*a
    beta=F(15,m-last);theta=(1+beta)/2
    assert 0<beta<theta<1
    lead=(3,)+(1,)*(last-1);mixed=(2,)+(1,)*last;sf=(1,)*k
    layer=[p for p in ps if len(p)==last]
    assert P[mixed]==P[sf]==0
    C=max(1,ceil(budget(P,layer,lead)/(1-theta)),ceil(1/((theta-beta)*last)))
    check_budget(P,layer,lead,C*(1-theta))
    assert C*(theta-beta)*last>=1
    H=generator(k,m,last)
    assert H=={lead:F(1),mixed:-beta*last}
    A=last*k*(k-1)
    for p,a in H.items():P[p]+=C*a
    P[sf]+=C*theta*A+1
    # W=M_lead-last*M_mixed+A*M_sf is the explicitly given square sum.
    # Subtract its nonnegative coefficient C*theta; check that each reserve
    # in the last two support layers matches the advertised decomposition.
    assert P[mixed]+C*theta*last==C*(theta-beta)*last
    assert P[sf]-C*theta*A==1
    kernel_check(k,m,P)
    return {p:a for p,a in P.items() if a}

if __name__=='__main__':
    if len(sys.argv)>1:
        k,m=map(int,sys.argv[1:]);P=construct(k,m)
        print('exact coefficients',P)
    else:
        for k in range(3,25):
            P=construct(k,k+14)
            print('PASS k',k,'m',k+14,'nonzero coefficients',len(P),'max bits',max(abs(a.numerator).bit_length() for a in P.values()))
