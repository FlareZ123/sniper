#!/usr/bin/env python3
"""Exact h-fold cardinality for a normalized four-set via compressed L-flips.

No third-party dependencies. Use --check for exhaustive / seeded tests.
"""
from math import gcd
from random import Random
import argparse


def B(x):
    return (x+1)*(x+2)*(x+3)//6 if x>=0 else 0


def sum_B(c, s, lo, hi):
    """Sum B(c+s*t) over inclusive integer interval [lo,hi]."""
    if s>0:
        lo=max(lo, -(c//s))  # ceil(-c/s)
    elif s<0:
        hi=min(hi, c//(-s))
    elif c<0:
        return 0
    if lo>hi:
        return 0
    n=hi-lo+1
    x=c+s*lo
    j1=n*(n-1)//2
    j2=n*(n-1)*(2*n-1)//6
    j3=j1*j1
    f1=n*x+s*j1
    f2=n*x*x+2*x*s*j1+s*s*j2
    f3=n*x*x*x+3*x*x*s*j1+3*x*s*s*j2+s*s*s*j3
    numerator=f3+6*f2+11*f1+6*n
    assert numerator%6==0
    return numerator//6


def sum_Q(a0, a1, b, z0, z1, lo, hi):
    """Sum rectangular Q_{a0+a1*t,b}(z0+z1*t), positive widths."""
    return (sum_B(z0,z1,lo,hi)
            -sum_B(z0-a0,z1-a1,lo,hi)
            -sum_B(z0-b,z1,lo,hi)
            +sum_B(z0-a0-b,z1-a1,lo,hi))


def base_cardinality(h, l,H,p,y):
    d,e=l-p,H-y
    return B(h)-B(h-l)-B(h-H)-B(h-d-e)+B(h-l-e)+B(h-H-d)


def initial_diagram(a,b,N):
    g=gcd(a,N)
    l=N//g
    p=(b*pow(a//g,-1,l))%l
    return l,g,p,0


def flip(l,H,p,y):
    k=(l+p-1)//p
    return p,k*H-y,k*p-l,H


def run2(l,H,p,y,A,D,inclusive):
    """Maximal quotient-two block length before threshold A/D."""
    d,e=l-p,H-y
    assert p>=d>0
    delta=p*A-H*D-(not inclusive)
    if delta<0:return 0
    return min(p//d,delta//(d*A+e*D)+1)


def advance2(l,H,p,y,J):
    d,e=l-p,H-y
    return l-J*d,H+J*e,p-J*d,y+J*e


def four_sumset_cardinality(h,a,b,N,*,stats=False):
    """Return |h{0,a,b,N}| for 0<a<b<N and gcd(a,b,N)=1.

    O(log N) integer arithmetic operations beyond the modular inverse;
    arbitrary nonnegative h. A nonprimitive input is normalized first.
    """
    if not (h>=0 and 0<a<b<N):raise ValueError('invalid h or four-set')
    g=gcd(gcd(a,b),N)
    a,b,N=a//g,b//g,N//g
    l,H,p,y=initial_diagram(a,b,N)
    phases=flips=0
    # Find unique generic diagram immediately above a/b.
    while p and H*b<=p*a:
        if l<=2*p:
            J=run2(l,H,p,y,a,b,True)
            assert J>0
            l,H,p,y=advance2(l,H,p,y,J)
            flips+=J
        else:
            l,H,p,y=flip(l,H,p,y)
            flips+=1
        phases+=1
    value=base_cardinality(h,l,H,p,y)
    # Interior flips; endpoints ties are dominated and need no extra reps.
    while p and H*(N-b)<p*(N-a):
        d,e=l-p,H-y
        rn=p*(N-a)-H*(N-b)
        assert rn>0 and rn%N==0
        r=rn//N
        if l<=2*p:
            J=run2(l,H,p,y,N-a,N-b,False)
            assert J>0
            sn=d*(N-a)+e*(N-b)
            assert sn%N==0
            s=sn//N
            assert s>0
            value+=sum_Q(d,0,e,h-H,-e,0,J-1)
            value-=sum_Q(d,0,e,h-H-r,s-e,0,J-1)
            l,H,p,y=advance2(l,H,p,y,J)
            flips+=J
        else:
            k=(l+p-1)//p
            value+=sum_Q(l,-p,e,h,-H,1,k-1)
            value-=sum_Q(l,-p,e,h-r,-H,1,k-1)
            value+=sum_Q(d,-p,y,h-e,-H,1,k-2)
            value-=sum_Q(d,-p,y,h-e-r,-H,1,k-2)
            l,H,p,y=flip(l,H,p,y)
            flips+=1
        phases+=1
    assert 0<value<=min(B(h),h*N+1)
    assert l*H-p*y==N
    if stats:return value,phases,flips
    return value


def direct(h,a,b,N):
    bits=1
    for _ in range(h):
        bits|=(bits<<a)|(bits<<b)|(bits<<N)
    return bits.bit_count()


def check():
    c=0;mx=(0,None);rand=Random(20261214)
    for N in range(3,56):
        for a in range(1,N-1):
            for b in range(a+1,N):
                if gcd(gcd(a,b),N)>1:continue
                for h in (0,1,2,3,4,5,8,13,21,N,2*N):
                    ans,P,F=four_sumset_cardinality(h,a,b,N,stats=True)
                    assert ans==direct(h,a,b,N),(h,a,b,N,ans,direct(h,a,b,N))
                    c+=1
                    if F>mx[0]:mx=F,(a,b,N,h,P)
    for _ in range(2500):
        N=rand.randrange(3,3000)
        a,b=sorted(rand.sample(range(1,N),2))
        h=rand.randrange(0,100)
        ans,P,F=four_sumset_cardinality(h,a,b,N,stats=True)
        assert ans==direct(h,a,b,N),(h,a,b,N,ans)
        c+=1
        if F>mx[0]:mx=F,(a,b,N,h,P)
    for _ in range(10000):
        c0=rand.randrange(-100,101);s=rand.randrange(-20,21)
        lo=rand.randrange(-30,20);hi=rand.randrange(lo,30)
        assert sum_B(c0,s,lo,hi)==sum(B(c0+s*t) for t in range(lo,hi+1))
    print('direct cardinality checks',c,'max actual flips',mx,'AP checks 10000')
    for N in (10**6+3,10**18+3,10**100+39):
        ans,P,F=four_sumset_cardinality(N,1,N-1,N,stats=True)
        # {0,1,N-1,N} = {0,1}+{0,N-1}, and at h>=N-2 intervals merge.
        assert ans==N*N+1
        print('large family digits',len(str(N)),'compressed phases',P,'actual flips',F)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--check',action='store_true');ap.add_argument('args',type=int,nargs='*');ns=ap.parse_args()
    if ns.check:check()
    else:print(four_sumset_cardinality(*ns.args,stats=True))
