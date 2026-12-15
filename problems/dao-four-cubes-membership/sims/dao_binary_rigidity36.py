#!/usr/bin/env python3
"""Independent exact arithmetic replay for the binary-parameter proof.
The differential-field and homogeneous division arguments are proved in the note.
"""
from itertools import product
import random


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def add(a,b):
    return [x+y for x,y in zip(a+[0]*max(0,len(b)-len(a)), b+[0]*max(0,len(a)-len(b)))]
def neg(a): return [-x for x in a]
def sub(a,b): return add(a,neg(b))
def scale(a,c): return [x*c for x in a]
def der(a): return [i*a[i] for i in range(1,len(a))] or [0]
def powp(a,n):
    out=[1]
    for _ in range(n): out=mul(out,a)
    return out
def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def main():
    candidates=[]
    states=0
    for q in range(3,8):
        for d,u,w,p in product(range(q+1),range(q-2),range(q-2),range(q-2)):
            if u+3*d != w+3*q: continue
            hmax=p+w+q-1-2*d
            assert hmax<=d-7
            if hmax>=0: candidates.append((q,d,u,w,p,hmax))
            states+=1
    assert candidates==[(7,7,4,4,4,0)]
    orders=[m for m in range(2,22) if 21%m==0 and 7%m in (0,1) and 4%m in (0,1)]
    assert orders==[3] and 7%3==1
    rng=random.Random(6281)
    for _ in range(1000):
        a,d=[rng.choices(range(-5,6),k=8) for i in range(2)]
        e,w=[rng.choices(range(-5,6),k=5) for i in range(2)]
        f=mul(e,powp(d,3)); g=mul(w,powp(a,3)); p=sub(f,g)
        wr=sub(mul(der(f),g),mul(f,der(g)))
        inner=add(mul(sub(mul(der(e),w),mul(e,der(w))),mul(d,a)),
                  scale(mul(mul(e,w),sub(mul(der(d),a),mul(d,der(a)))),3))
        assert trim(wr)==trim(mul(mul(powp(d,2),powp(a,2)),inner))
        rhs=mul(powp(a,2),sub(mul(sub(mul(der(p),w),mul(p,der(w))),a),
                            scale(mul(mul(p,w),der(a)),3)))
        assert trim(wr)==trim(rhs)
    for q in range(3,101):
        assert q-3+2*q-3-1 < 3*q-1
        for d in range(q+1):
            for e in range(q-2):
                if e+3*d<=q-3: assert e+2*d<q-1
                if e+3*d>=3*q: assert e+2*d>q-1
    print(f'PASS: {states} degree states; unique q=7 equality; orbit obstruction; 1000 exact Wronskian identities; pure-power gap')

if __name__=='__main__':
    main()
