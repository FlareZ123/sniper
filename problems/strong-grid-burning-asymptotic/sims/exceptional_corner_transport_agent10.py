"""Exact diagnostics for sharp two-threshold transport / corner equality.
Integer cell midpoints realize the continuous block rotations. All predicates
and the dual certificate are integer arithmetic; no optimizer is needed.
"""
from random import Random


def rotation(p,L,b,H):
    u=b+H
    start=(p//u)*u
    length=min(u,L-start)
    if length<=H:return p
    return p+(length-H) if p-start<H else p-H


def weak_min(L,b,H):
    n,r=divmod(L,b+H)
    return n*H+min(r,H)


def f(p,b,H):
    u=b+H
    return int(p%u<H)-p//u


def g(q,b,H):
    return q//(b+H)


def check_transport():
    cases=edges=0
    for L in range(1,51):
        for b in range(13):
            for H in range(1,13):
                perm=[rotation(p,L,b,H) for p in range(L)]
                assert sorted(perm)==list(range(L))
                assert all(p-q>=-b for p,q in enumerate(perm))
                val=sum(p-q<H for p,q in enumerate(perm))
                assert val==weak_min(L,b,H)
                assert val==sum(f(p,b,H)+g(p,b,H) for p in range(L))
                for p in range(L):
                    for q in range(min(L,p+b+1)):
                        assert f(p,b,H)+g(q,b,H)<=int(p-q<H)
                        edges+=1
                cases+=1
    rng=Random(31012)
    for _ in range(10000):
        L=rng.randrange(1,10000);b=rng.randrange(1000);H=rng.randrange(1,1001)
        p=rng.randrange(L);q=rng.randrange(min(L,p+b+1))
        assert f(p,b,H)+g(q,b,H)<=int(p-q<H)
        z=rotation(p,L,b,H)
        assert 0<=z<L and p-z>=-b
        edges+=1
    print(cases,'complete transport instances;',edges,'exact admissible-edge dual checks')


def check_corner():
    cases=constructed=matches=0
    for S in range(3,81):
        for a in range(1,S):
            u=S-a
            for b in range(min(a,u)):
                L=a-b;H=u-b
                weak=[];strong=[]
                for p in range(L):
                    q=rotation(p,L,b,H)
                    x=2*b+2*p+1;y=2*a-2*q-1
                    assert 2*b<x<2*a and 2*b<y<2*a
                    assert x+y>=2*a
                    (weak if x+y<2*S else strong).append((min(x,y),max(x,y)))
                assert len(weak)==weak_min(L,b,H)
                for k in (2,4,8,16):
                    cases+=1
                    assert (len(weak)<=k*H)==(L<=k*u)
                    if len(weak)>k*H:continue
                    constructed+=1
                    for i,(x,y) in enumerate(sorted(weak)):
                        c=2*(b+i//k)+1;h=2*S-c
                        assert c<=x and h>2*a and h<2*(S-b)
                        assert x+h>=2*S and x+y>=2*a
                        matches+=1
                    assert all(x+y>=2*S for x,y in strong)
    print(cases,'corner-bound criteria;',constructed,'tight constructions;',matches,'eligible high-group matches')


if __name__=='__main__':
    check_transport();check_corner()
