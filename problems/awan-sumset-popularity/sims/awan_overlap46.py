#!/usr/bin/env python3
"""Exact diagnostics for the one-run partially overlapping Apéry theorem.
No external dependencies. Analytic frequency bounds are proved in the manuscript.
"""
from collections import Counter
from fractions import Fraction
from math import gcd
from random import Random


def B(x):
    return (x+1)*(x+2)*(x+3)//6 if x >= 0 else 0


def F(e,x):
    return B(x)-B(x-e)


def Q(d,e,x):
    return B(x)-B(x-d)-B(x-e)+B(x-d-e)


def rank_thresholds(a,b,N,hmax):
    """Independent actual four-coordinate relation degrees, not diagram moves."""
    directions = {}
    for i in range(hmax+1):
        for j in range(1 if i==0 else -hmax,hmax+1):
            v=a*i+b*j
            if v%N:
                continue
            k=-v//N
            u=-i-j-k
            degree=sum(max(x,0) for x in (u,i,j,k))
            if degree>hmax:
                continue
            g=gcd(i,j)
            line=(i//g,j//g)
            directions[line]=min(degree,directions.get(line,hmax+1))
    ds=sorted(directions.values())+[hmax+1,hmax+1]
    return ds[:2]


def patterns():
    for d in range(1,5):
        for e in range(1,5):
            for J in range(1,5):
                for p in range(J*d,J*d+5):
                    for H in range(e,e+5):
                        for kappa in range(1,d+e):
                            s=d+e-kappa
                            for r in range((J-1)*s+1,min(J*s,p-1)+1):
                                theta=H-p+r
                                if not 1<=theta<=kappa:
                                    continue
                                a=H*kappa-e*theta
                                b=p*kappa+d*theta
                                N=p*e+d*H
                                if 0<a<b<N and gcd(gcd(a,b),N)==1:
                                    yield d,e,J,p,H,s,r,a,b,N


def check_pattern(t, counts, examples, groups):
    d,e,J,p,H,s,r,a,b,N=t
    l=p+d
    Hp=H+J*e
    theta=H-p+r
    kappa=d+e-s
    hmax=max(l,Hp)+d+e+2
    thresholds=rank_thresholds(a,b,N,hmax)
    bits=1
    for h in range(hmax+1):
        X=h-l;Y=h-Hp;z=h-H-r
        S=sum(Q(d,e,z+j*(s-e)) for j in range(J))
        D=B(h-d-e)+F(e,X)+F(d,Y)+S
        assert B(h)-D==bits.bit_count(),(t,h,B(h)-D,bits.bit_count())
        active=sum(v<=h for v in [l,Hp,d+e]+[H+r+j*(e-s) for j in range(J)])
        assert min(2,active)==sum(v<=h for v in thresholds),(t,h,active,thresholds)
        assert N>=d*(h-Y) and N>=e*(h-X) and N>=J*d*e
        assert X==z+theta-d and Y==z+r-J*e
        counts['cardinality_and_rank']+=1
        if X>=0 and Y>=0:
            regime=('full' if X>=e else 'cubic')+'-'+('full' if Y>=d else 'cubic')
            counts['two_axes_'+regime]+=1
            if S and any(0<=z+j*(s-e)<d+e-2 for j in range(J)):
                counts['two_axes_partial_overlap']+=1
                examples.setdefault('two_axes_'+regime,(t,h))
        if J==1 and X<0<=Y and z>=0:
            assert Q(d,e,z)==F(e,z)
            K=d-Y+z
            assert kappa<=K<=2*d and K<=h-Y-1
            assert Fraction(K*K,N)<=2
            counts['one_inactive_overlap']+=1
            groups[(h,d,e,z,Y)] = groups.get((h,d,e,z,Y),Fraction(0))+Fraction(1,N)
            examples.setdefault('one_inactive',(t,h))
        if J==1 and X<0 and Y<0 and z>=0:
            assert Q(d,e,z)==B(z) and theta<d and r<e
            if active>=2:
                assert d+e<=h
                counts['two_inactive_rank_two_overlap']+=1
                examples.setdefault('two_inactive',(t,h))
        bits |= (bits<<a)|(bits<<b)|(bits<<N)
    counts['patterns']+=1


def root_bound(n):
    x=n;b=1;w=0;p=2
    while p*p<=x:
        k=0
        while x%p==0:
            x//=p;k+=1
        if k:
            w+=1;b*=p**(k//2)
        p+=1
    if x>1:
        w+=1
    return 4*6**w*b


def main():
    counts=Counter();examples={};groups={}
    for t in patterns():
        check_pattern(t,counts,examples,groups)
    rng=Random(46461214)
    for _ in range(5000):
        d=rng.randint(1,10);e=rng.randint(1,10);J=rng.randint(1,8)
        p=J*d+rng.randint(0,12);H=e+rng.randint(0,12)
        s=rng.randint(1,d+e-1);kappa=d+e-s
        lo=(J-1)*s+1;hi=min(J*s,p-1)
        if lo>hi:
            continue
        r=rng.randint(lo,hi);theta=H-p+r
        if not 1<=theta<=kappa:
            continue
        a=H*kappa-e*theta;b=p*kappa+d*theta;N=p*e+d*H
        if 0<a<b<N and gcd(gcd(a,b),N)==1:
            # Keep group-weight check exhaustive, rather than counting repeated random tuples.
            check_pattern((d,e,J,p,H,s,r,a,b,N),counts,examples,{})
    assert all(w<=2 for w in groups.values()),max(groups.values())
    for n in range(1,1001):
        assert max(Counter(4*(u**3-u)%n for u in range(n)).values())<=root_bound(n)
        counts['cubic_congruence_residues']+=n
    for _ in range(20000):
        e=rng.randint(1,500);x=rng.randint(e,1000)
        assert 24*F(e,x)==e*(3*(2*x+4-e)**2+e*e-4)
        y=rng.randint(0,1000);u=x+2;v=y+2
        assert 6*(B(x)+B(y))==(u+v)*(u*u-u*v+v*v-1)
        counts['arithmetic_identities']+=2
    print(dict(sorted(counts.items())))
    print('one-inactive weight groups:',len(groups),'max',max(groups.values(),default=0))
    print('actual clipped overlap examples:',examples)
    print('PASS')


if __name__=='__main__':
    main()
