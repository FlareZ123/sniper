#!/usr/bin/env python3
"""Exact rational interval certificate for the domination-root energy bounds.

Every accepted box uses exact lower/upper rational bounds. No float arithmetic
is used in the proof. A failed depth bound raises AssertionError.
"""
from fractions import Fraction as F
from functools import lru_cache

N = 10

def series_bounds(x):
    z=(x-1)/(x+1); z2=z*z; power=z; val=F(0)
    for i in range(N):
        val+=2*power/(2*i+1); power*=z2
    return val, val+2*power/((2*N+1)*(1-z2))

L2,U2=series_bounds(F(2))

@lru_cache(maxsize=500000)
def log_upper(x):
    assert x>0
    k=x.numerator.bit_length()-x.denominator.bit_length()
    y=x/(2**k) if k>=0 else x*2**(-k)
    if y<1:
        y*=2; k-=1
    elif y>=2:
        y/=2; k+=1
    assert 1<=y<2
    _,v=series_bounds(y)
    return v+k*(U2 if k>=0 else L2)

def q(x):
    return x*x-3*x+1

def lower(box,D,co):
    a,b,c,d=box
    candidates=[a,b]
    if a<=0<=b: candidates.append(F(0))
    if a<=F(1,2)<=b: candidates.append(F(1,2))
    base=min(t*t-t-2+D*min(t,0)**2 for t in candidates)+17*c
    ds=[max((a-j)**2,(b-j)**2)+d for j in (0,1,2)]
    qq=[q(a),q(b)]
    if a<=F(3,2)<=b: qq.append(q(F(3,2)))
    re=max(abs(min(qq)-d),abs(max(qq)-c))
    im=d*max((2*a-3)**2,(2*b-3)**2)
    ds.append(re*re+im)
    return base-sum(w*log_upper(z)/2 for w,z in zip(co,ds))

def verify(D,co,eta,maxdepth=44):
    # Tails: let R=|a|. Total log weight over five real centers A<7.
    # For R>=6, log(R+3)<=3+(R-6)/9, and
    # g(t)+17*y^2+D*t_-^2 >= R^2-R-2.
    A=sum(co[:3])+2*co[3]
    assert A<7 and D>=0
    assert 36-6-2-3*A>eta and 12-1-A/9>0
    # In v=y^2>=1 the derivative >=17-A/(2*v)>0.
    assert 17-A/2>0
    stack=[((F(j),F(j+1),F(0),F(1)),0) for j in range(-6,6)]
    accepted=split=deepest=0
    while stack:
        box,dep=stack.pop()
        if lower(box,D,co)>=eta:
            accepted+=1; deepest=max(deepest,dep)
            continue
        assert dep<maxdepth,(box,eta)
        a,b,c,d=box
        if b-a>=d-c:
            z=(a+b)/2
            children=[(a,z,c,d),(z,b,c,d)]
        else:
            z=(c+d)/2
            children=[(a,b,c,z),(a,b,z,d)]
        stack.extend((child,dep+1) for child in children)
        split+=1
    assert accepted==12+split
    print('PASS: D=',D,'co=',co,'eta=',eta,'accepted=',accepted,
          'split=',split,'max depth=',deepest,flush=True)
    return accepted,split,deepest

if __name__=='__main__':
    verify(17,[F(2),F(41,20),F(59,40),F(29,100)],F(3,10))
    verify(18,[F(197,100),F(207,100),F(59,40),F(29,100)],F(1,3))
