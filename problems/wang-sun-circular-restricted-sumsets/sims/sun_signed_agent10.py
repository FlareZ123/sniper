#!/usr/bin/env python3
"""Independent exact regression tests for signed restricted-sum transfer."""
from itertools import product, combinations
from fractions import Fraction
from math import prod
import random


def mul(A, B):
    a,b,c,d=A; e,f,g,h=B
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h


def M(d,w):
    return -Fraction(d,w),Fraction(d*(d-1),w*w),-1,Fraction(d,w)


def matrix(ds,ws):
    p=(1,0,0,1)
    for d,w in zip(ds,ws): p=mul(p,M(d,w))
    return p


def trace(ds,ws):
    p=matrix(ds,ws); return p[0]+p[3]


def path(ds,ws):
    p=matrix(ds[:-1],ws[:-1]); return p[2]*Fraction(ds[-1],ws[-1])+p[3]


def falling(d,e):
    return prod(d-j for j in range(e))


def orientation(ds,ws,cycle):
    n=len(ds); ans=0
    for bits in product((0,1),repeat=n if cycle else n-1):
        ex=[0]*n; s=1
        for i,b in enumerate(bits):
            if b: ex[i]+=1
            else: ex[(i+1)%n]+=1; s=-s
        ans+=s*prod(Fraction(falling(d,e),w**e) for d,w,e in zip(ds,ws,ex))
    return ans


def v2(d):
    return (d & -d).bit_length()-1


def paired(ds):
    return any(all(v2(xs[i])==v2(xs[i+1]) for i in range(0,len(xs),2)) for xs in (ds,ds[1:]+ds[:1])) and prod(d>>v2(d) for d in ds)%4==1


def image(lists,ws,cycle):
    return {sum(w*x for w,x in zip(ws,xs)) for xs in product(*lists)
            if all(a!=b for a,b in zip(xs,xs[1:])) and (not cycle or xs[-1]!=xs[0])}


def run():
    equal=pair_count=0
    for n in range(2,9):
        for q in range(1,7):
            ds=(q,)*n
            for ws in product((-1,1),repeat=n):
                equal+=1
                assert trace(ds,ws)==orientation(ds,ws,True)
                assert path(ds,ws)==orientation(ds,ws,False)
                if n%2==0:
                    assert trace(ds,ws)
                    assert path(ds,ws) or path(ds[:-1]+(q-1,),ws)
                else:
                    assert path(ds,ws)
                    if q>=2 and len(set(ws))>1:
                        assert any(trace(ds[:i]+(q-1,)+ds[i+1:],ws) for i in range(n))
                    if q>=2 and len(set(ws))==1:
                        assert trace((q-1,q-2)+ds[2:],ws)
    rng=random.Random(3840310)
    for _ in range(2500):
        n=2*rng.randint(1,5)
        ds=tuple(rng.randint(1,12) for _ in range(n)); ws=tuple(rng.choice((-1,1)) for _ in ds)
        if paired(ds):
            pair_count+=1; assert trace(ds,ws)
        assert trace(ds,ws)==orientation(ds,ws,True)
    for _ in range(1200):
        n=rng.randint(2,7); ds=tuple(rng.randint(1,5) for _ in range(n))
        ws=tuple(rng.choice((-5,-3,-1,1,2,4,7)) for _ in ds)
        assert trace(ds,ws)==orientation(ds,ws,True)
        assert path(ds,ws)==orientation(ds,ws,False)
        assert path(ds,ws) or path(ds[:-1]+(ds[-1]-1,),ws)
        if n%2==0:
            assert trace(ds,ws) or any(trace(ds[:i]+(d-1,)+ds[i+1:],ws) for i,d in enumerate(ds))
        if sum(ds)-n>=3 and not trace(ds,ws):
            i=next(i for i,d in enumerate(ds) if d>=2)
            candidates=[tuple(d-(r if j==i else 0)-(v if j==k else 0) for j,d in enumerate(ds))
                        for k in range(n) if k!=i for r in range(3) for v in range(2)]
            assert any(trace(xs,ws) for xs in candidates)
    for _ in range(1600):
        n=rng.randint(2,6); q=rng.randint(1,3)
        ds=(q,)*n if rng.randrange(2) else tuple(rng.randint(1,3) for _ in range(n))
        lists=[tuple(sorted(rng.sample(range(-4,5),d+1))) for d in ds]
        ws=tuple(rng.choice((-1,1)) for _ in ds)
        s=sum(ds)-n; same=len(set(ds))==1
        cy=image(lists,ws,True); pa=image(lists,ws,False)
        assert len(pa)>=s+1
        if same and n%2: assert len(pa)>=s+2
        if n%2==0:
            assert len(cy)>=max(1,s)
            if same or paired(ds): assert len(cy)>=s+1
        else:
            assert len(cy)>=max(0,s-2)
            if same and len(set(ws))>1: assert len(cy)>=s
        aw=tuple((-1)**i*rng.randint(1,6) for i in range(n))
        assert len(image(lists,aw,False))>=s+2
        if n%2==0: assert len(image(lists,aw,True))>=s+1
    print(f'PASS: {equal} equal-cardinality sign words; {pair_count} random paired profiles; 3700 exact coefficient comparisons; 1600 direct image cases')


if __name__=='__main__': run()
