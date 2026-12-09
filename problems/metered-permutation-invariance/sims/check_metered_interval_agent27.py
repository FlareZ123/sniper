#!/usr/bin/env python3
"""Exact scalar and small sparse-schedule diagnostic; standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, factorial, lcm
from random import Random


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z


def plus(j): return [comb(j,i) for i in range(j+1)]


def scalar_checks():
    # f_l = l! [z^l] y/(2-y), using y_l=(l+1)^(l-1)/l!.
    f=[1]
    for l in range(1,31):
        f.append(2*(l+1)**(l-1)+sum(comb(l,i)*(i+1)**(i-1)*f[l-i] for i in range(1,l)))
        assert 6*f[l]<=5*3**l*factorial(l)
    assert 24*7**5<720*3**6
    for Y,z in [(F(19,10),F(1,3)),(F(221,180),F(1,6))]:
        w=(Y-1)/(Y+1)
        assert 2*(w+w**3/3)>z*Y
    nh=mul([1,-3],[0,5,11]); dh=mul([1,-3,-3],[5,-15,-15,-33])
    for c,d,j in [(5,6,6),(4,8,3),(3,13,3)]:
        M=lcm(*range(2,j+2)); nl=[0]*(j+1)
        for k in range(1,j+1):
            for i,v in enumerate(plus(j-k)): nl[k+i]+=M//(k+1)*c**k*v
        q=mul(dh,nl); sub=mul(plus(j),nh)
        for i,v in enumerate(sub): q[i]-=M*v
        assert q[0]==0
        p=q[1:]; deg=len(p)-1
        coeff=[sum(p[k]*d**(deg-k)*comb(deg-k,i-k) for k in range(i+1)) for i in range(deg+1)]
        assert min(coeff)>0
        print('comparison',c,d,j,coeff)
    print('scalar checks passed; f_1,...,f_5 =',f[1:6])


def step(q,n,i,life,pref):
    occupied={x for _,x in q}
    x=next((x for x in range(pref,n+1) if x not in occupied),None) if pref else None
    if x is not None: q=q+((i+life,x),)
    return tuple(z for z in q if z[0]>i),x


def deletion_checks():
    rng=Random(270608); count=0
    for _ in range(5000):
        n=rng.randrange(1,30); b=rng.randrange(1,n+2); m=rng.randrange(1,40)
        q=(); r=()
        for i in range(1,m+1):
            p=rng.randrange(0,n+1); life=rng.randrange(0,n+1)
            q,x=step(q,n,i,life,p)
            erase=(x is None or x>=b) and rng.randrange(2)
            r,_=step(r,n,i,life,0 if erase else p)
            assert tuple(z for z in q if z[1]<b)==tuple(z for z in r if z[1]<b)
            count+=1
    print('projection slots checked:',count)


def distribution(n,lives,cut):
    # life=None is a missing absolute slot, not a renumbered arrival.
    dist=Counter({():1})
    for i,life in enumerate(lives,1):
        nd=Counter()
        for q,w in dist.items():
            if life is None:
                r,_=step(q,n,i,0,0); nd[r]+=w
            else:
                for a in range(1,n+1):
                    r,x=step(q,n,i,life,a)
                    if x is not None or i>cut: nd[r]+=w
        dist=nd
    return dist


def occupancy_checks():
    rng=Random(270609); count=0
    for t in (1,2,3):
        for n in (6*t,6*t+1,8*t):
            alpha=F(t,n); beta=3*alpha; C=1/(1-alpha*beta/(1-beta))
            H=(1-3*alpha)*(5*alpha+11*alpha**2)/((1-3*alpha-3*alpha**2)*(5-15*alpha-15*alpha**2-33*alpha**3))
            for k in range(15):
                m=rng.randrange(1,9); cut=rng.randrange(m+1)
                lives=[rng.choice([None,*range(t+1)]) for _ in range(m)]
                dist=distribution(n,lives,cut); total=sum(dist.values()); assert total
                tail=0
                for l in range(1,t+1):
                    for b in range(1,n-l+2):
                        w=sum(v for q,v in dist.items() if all(x in {z[1] for z in q} for x in range(b,b+l)))
                        assert F(w,total)<=beta**l
                        if b+l-1==n: tail+=w
                        count+=1
                assert F(tail,total)<=H
    print('conditional interval checks:',count)


if __name__=='__main__':
    scalar_checks(); deletion_checks(); occupancy_checks()
