#!/usr/bin/env python3
"""Exact arithmetic checks for the Gaussian minority comparison.

The marginals are pi_i=u_i^n/sum u_j^n, so fractional powers can be
compared by raising to integer powers. This checks only the algebraic
bounds, not Gaussian integration or the CDP theorem.
"""
from random import Random
from fractions import Fraction


def check(n, us):
    m=len(us)-1
    S=sum(u**n for u in us)
    Q=sum(u**n for u in us[1:])
    B=sum(u**(n-1) for u in us[1:])
    a=us[0]
    assert S>0 and m>=1
    # 1 - p^((n-1)/n) >= (n-1)/n * q.
    assert a**(n*(n-1))*n**n*S <= (n*S-(n-1)*Q)**n
    if not B:
        return 'pure'
    # b <= M^(1/n) q^alpha
    assert B**n<=m*Q**(n-1)
    if (4*n*B)**n<=S**(n-1):
        # (1-1/n)^(-n)<=4; 4nb<=1.
        assert n**n<=4*(n-1)**n
        cat='rare'
    else:
        # (b/q)^(n(n-1)) <= (4nM)^n.
        assert B**(n*(n-1))*S**(n-1) <= (4*n*m)**n*Q**(n*(n-1))
        cat='ordinary'
    if (n*n*B)**n>S**(n-1):
        assert B**(n*(n-1))*S**(n-1) <= (n*n*m)**n*Q**(n*(n-1))
    return cat


def main():
    rng=Random(231210)
    counts={'pure':0,'rare':0,'ordinary':0}
    for n in range(2,31):
        for m in (1,2,4,8):
            for k in range(30):
                us=[rng.randrange(1,20)]+[rng.randrange(0,20) for _ in range(m)]
                if k%3==0: us[0]*=100
                if k%7==0: us[1:]=[0]*m
                counts[check(n,us)]+=1
    print('exact algebra branches:',counts,'PASS')
    # A finite collection of rational tail trimming/convolution inequalities.
    for k in range(2000):
        e=Fraction(rng.randrange(100),100)
        ys=[Fraction(rng.randrange(100),100) for _ in range(7)]
        xs=[y+e*Fraction(rng.randrange(100),100) for y in ys]
        ws=[rng.randrange(1,100) for _ in ys]; den=sum(ws)
        a=sum(x*w for x,w in zip(xs,ws))/den
        b=sum(y*w for y,w in zip(ys,ws))/den
        R=Fraction(rng.randrange(100),100)
        assert min(a,R+e)<=min(b,R)+e
    print('2000 exact rational trim/convolution checks PASS')


if __name__=='__main__':
    main()
