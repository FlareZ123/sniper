#!/usr/bin/env python3
"""Exact small-e part of the all-sign gap census. No external dependencies."""
from math import isqrt

def scan(R=65535):
    # e=1: p>=3, q>=5, a+/-1<=3. e=2: p>=5, q>=9, a+/-1<=5.
    raw=arithmetic=0
    for e in range(3,127):
        a=1<<e;h=2*e
        signs=((-1,-1),(-1,1),(1,-1),(1,1)) if e%2 else ((-1,-1),)
        for s,t in signs:
            delta=t-s;gamma=delta//2
            for r in range(1,R+1,2):
                raw+=1;D=h*r+delta;z=e*D
                rad=z*z+z*(2*a-s-t)+gamma*gamma
                v=isqrt(rad)
                if v*v!=rad or (v+gamma)%D or (v-gamma)%h:continue
                Y=(v+gamma)//D;V=(v-gamma)//h
                p,q=Y-e,Y+e
                if p<=1 or (p-1)%h:continue
                K=(p-1)//h;n=r*p+delta*K;m=n+D
                assert m*p==a-s and n*q==a-t and m+n==2*V
                assert 0<p<q
                arithmetic+=1
                print(f'candidate e={e} r={r} s={s} t={t} p={p} q={q}')
    print(f'small e=3..126 R={R} raw={raw} arithmetic={arithmetic}')
    assert arithmetic==0
if __name__=='__main__':scan()
