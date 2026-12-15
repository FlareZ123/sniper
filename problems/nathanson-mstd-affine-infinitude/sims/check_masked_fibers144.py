#!/usr/bin/env python3
"""Exact finite regression for dependent symmetric fiber masking (not the proof)."""
from itertools import product
import random


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def neg(a):
    return tuple(-x for x in a)


def sub(a,b):
    return add(a,neg(b))


def pair_sum(A,B):
    return {add(a,b) for a in A for b in B}


def exhaustive_masks():
    cases = 0
    for signs in product((-1,0,1), repeat=5):
        E = {s*i for i,s in enumerate(signs,1) if s}
        e = len(E)
        W = sorted(E | {-x for x in E})
        for bits in product((False,True),repeat=len(W)):
            Q = {x for x,b in zip(W,bits) if b}
            Z = {x-y for x in Q for y in Q}
            U = {x+y for x in E for y in E} - Z
            mp = E-Q
            mn = {x for x in E if -x not in Q}
            B = mp & mn
            X = mp-mn
            Y = mn-mp
            C = ({x+y for x in B for y in E} |
                 {x+y for x in X for y in X} |
                 {x+y for x in Y for y in Y})
            b,x,y = map(len,(B,X,Y))
            m = len(set(W)-Q)
            assert U <= C
            assert m == 2*b+x+y
            assert 2*len(U) <= 2*e*b+x*(x+1)+y*(y+1) <= (e+1)*m
            cases += 1
    assert cases == 9**5
    return cases


def verify(A, reps, return_details=False):
    d = len(next(iter(A)))
    q = len(next(iter(reps)))
    zero = (0,)*q
    P = dict(reps)
    for t,p in reps.items():
        assert t != zero and neg(t) not in reps and p
        P[neg(t)] = {neg(x) for x in p}
    F = {x+t for t,p in P.items() for x in p}
    X = {x+zero for x in A} | F
    S = pair_sum(X,X)
    D = pair_sum(X,{neg(x) for x in X})
    delta = len(S)-len(D)
    R = {}
    for f in pair_sum(F,F):
        R.setdefault(f[d:],set()).add(f[:d])
    Z = R[zero]
    assert Z == set.union(*(pair_sum(p,{neg(x) for x in p}) for p in P.values()))
    AS = pair_sum(A,A)
    AD = pair_sum(A,{neg(x) for x in A})
    U = AS-AD
    c = len(AS|Z)-len(AD|Z)
    E = A-{neg(x) for x in A}
    e = len(E)
    W = E|{neg(x) for x in E}
    penalties = []
    shared = []
    for t,p in reps.items():
        mask = R.get(t,set())
        eta = len((pair_sum(A,p)^pair_sum({neg(x) for x in A},p))-mask)
        penalties.append(eta)
        if len(p)==1:
            Q = {sub(x,next(iter(p))) for x in mask}
            assert eta == len(W-Q)
            if pair_sum(Q,{neg(x) for x in Q}) <= Z:
                assert 2*len(U-Z) <= (e+1)*eta
                shared.append(eta)
    assert delta == c-sum(penalties)
    if delta>0:
        assert e>=2*len(shared)
    if return_details:
        return delta,c,penalties,e,len(X)
    return delta


def book(r,p,offsets):
    # root vectors for vertices 0,...,r+1 with vertex 0 fixed at the origin.
    q=r+1
    base=(1,)+(0,)*r
    reps={base:p}
    for i,(a,b) in enumerate(offsets,1):
        v=tuple(int(j==i) for j in range(q))
        reps[v]={a}
        reps[sub(v,base)]={b}
    return reps


def regression():
    rng=random.Random(144)
    samples=0; positives=0
    labels=[(1,0),(0,1),(1,1),(1,-1),(2,0),(0,2)]
    for _ in range(1200):
        A={(x,) for x in rng.sample(range(-8,9),rng.randrange(1,11))}
        reps={t:{(x,) for x in rng.sample(range(-5,6),rng.randrange(1,5))}
              for t in rng.sample(labels,rng.randrange(1,len(labels)+1))}
        positives += verify(A,reps)>0
        samples+=1
    for r in range(1,5):
        for _ in range(200):
            A={(x,) for x in rng.sample(range(-10,11),rng.randrange(1,16))}
            P={(x,) for x in rng.sample(range(-5,6),rng.randrange(1,7))}
            offsets=[((rng.randrange(-5,6),),(rng.randrange(-5,6),)) for i in range(r)]
            delta,c,eta,e,k=verify(A,book(r,P,offsets),True)
            if delta>0:
                assert e>=4*r and k>=12*r+1
                positives+=1
            samples+=1
    A={(x,) for x in (-7,-5,-4,-3,0,4,5,7)}
    assert verify(A,{(1,):{(0,),(1,),(3,)}})==1
    positives+=1; samples+=1
    A=set(product((-7,-5,-4,-3,0,4,5,7),repeat=3))
    for r,expected in [(1,937),(2,261),(3,-415)]:
        delta,c,eta,e,k=verify(A,book(r,{(0,0,0)},[((0,0,0),(0,0,0))]*r),True)
        assert (delta,c,e)==(expected,1951,169)
        if delta>0:
            assert e>=4*r and k>=12*r+1
            positives+=1
        samples+=1
    return samples,positives


if __name__=='__main__':
    masks=exhaustive_masks()
    layers,positives=regression()
    print(f'PASS {masks} exact mask cases; {layers} literal layer cases; {positives} positive controls/cases')
