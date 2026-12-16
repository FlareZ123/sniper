"""Exact rational interval checks of the harmonic-mean improvement.
The real-variable inequalities are proved in the manuscript; samples are
regression tests only, not a proof of the continuum theorem.
"""
from fractions import Fraction as Q
from math import isqrt
from random import Random

SCALE=10**30

def sqrt_interval(x):
    n=isqrt((x.numerator*SCALE*SCALE)//x.denominator)
    lo=Q(n,SCALE);hi=Q(n+1,SCALE)
    assert lo*lo<=x<hi*hi
    return lo,hi

def fun_interval(p):
    lo,hi=sqrt_interval(1-p)
    return p/hi,p/lo

def replay(p):
    P=sum(p);m=P/8;s=1-P;rho=1-2*s
    assert Q(37,200)<s<Q(3,16)
    assert 0<min(p)<=max(p)<Q(1,2)
    r=sum(1/x for x in p)/8-1
    r0=1/m-1;Delta=r-r0
    assert Delta>0
    flo,_=fun_interval(m)
    U=sum(fun_interval(x)[1] for x in p)
    ratio=U/(8*flo)
    assert ratio<=1+Q(2,27)*Delta
    A0=rho*(4*r0+5)+1
    A=rho*(4*r+5)+1
    assert A-A0*ratio>Q(19,36)*Delta
    eta=min(p);D=(1-eta)/(8*eta)
    heavy=D>r-D
    if heavy:
        assert eta<Q(1,54) and r>13
        low=(rho-eta)*(4*r+5)+1
        assert low-A0*ratio>1
    return heavy

def scalar():
    assert 4*35**2*9**5<9*36**2*8**5
    assert 49*32<25*64
    assert Q(3,2)/3+Q(5,6)==Q(4,3)
    assert Q(5,8)*(4-Q(2,27)*41)-Q(2,27)==Q(19,36)
    assert 4*Q(19,36)-Q(29,27)>1
    assert Q(8659,1304)>Q(13,2)
    assert Q(163,8822)<Q(1,54)
    assert Q(49,4)-Q(3,2)*Q(63,200)>11
    assert Q(12,13)*11>10
    assert Q(1200,273*163)>Q(1,40)
    assert Q(5,8)*Q(1437,163)>4
    assert (Q(5,8)-Q(1,54))*13>4
    assert Q(37,10000)*Q(8,7)<Q(1,200)

if __name__=='__main__':
    scalar();rng=Random(141300);cases=heavy=0
    for _ in range(3000):
        s=Q(rng.randint(18501,18749),100000);P=1-s
        weights=[rng.randint(1,10000) for _ in range(8)]
        if rng.randrange(2): weights[rng.randrange(8)]=1
        p=[P*Q(x,sum(weights)) for x in weights]
        if max(p)>=Q(1,2): continue
        heavy+=replay(p);cases+=1
    print(f'PASS: 13 exact scalar comparisons, {cases} nonuniform rational-interval profiles, {heavy} heavy cases')
