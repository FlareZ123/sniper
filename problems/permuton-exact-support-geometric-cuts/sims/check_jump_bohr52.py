#!/usr/bin/env python3
"""Exact diagnostics for compact phase cuts and signed-digit density/gadgets."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, gcd
from random import Random


def digits(n, b):
    e = (b-1)//2
    out = []
    while n:
        d = (n+e)%b-e
        out.append(d)
        n = (n-d)//b
    return out


def changes(word):
    signs = [d>0 for d in word if d]
    return sum(a != b for a,b in zip(signs, signs[1:]))


def check_histograms():
    blocks = values = 0
    for b in (3,5,7):
        e = (b-1)//2
        for L in range(0,6):
            bound = (b**L-1)//2
            lows = [digits(n,b) for n in range(-bound,bound+1)]
            for h in range(-3,4):
                high = digits(h,b)
                exact = Counter()
                for low in lows:
                    assert len(low)<=L
                    word = low+[0]*(L-len(low))+high
                    exact[changes(word)] += 1
                pred = Counter()
                zh = changes(high)
                for q in range(L+1):
                    factor = comb(L,q)*e**q
                    if high:
                        for t in range(q+1):
                            pred[zh+t] += factor*comb(q,t)
                    elif q:
                        for t in range(q):
                            pred[t] += factor*2*comb(q-1,t)
                    else:
                        pred[0] += 1
                assert exact == pred
                blocks += 1
                values += sum(exact.values())
    return blocks, values


def check_gadget():
    rng=Random(520712)
    cases = residues = tails = 0
    for b in (3,5,7):
        e=(b-1)//2
        for M in (3,5,7,9,11):
            for s in (-1,1):
                for _ in range(20):
                    m=rng.randint(-b**4//2,b**4//2)
                    L=6
                    blocks=[]
                    for i in range(2*M+3):
                        w=[s*rng.randint(1,e),rng.randint(-e,e),rng.randint(-e,e),rng.randint(1,e)]
                        blocks.append(sum(d*b**(L+j) for j,d in enumerate(w)))
                        L+=6
                    prefix=blocks[:2*M+1]
                    high=blocks[-2:]
                    got=[]
                    for j in range(M):
                        v=m+sum((-w if i%2==1 and i<=2*j-1 else w) for i,w in enumerate(prefix))+sum(high)
                        assert v>0
                        got.append(changes(digits(v,b))%M)
                        # Disjoint high words are untouched by sign changes below them.
                        word=digits(v,b)
                        for x in high:
                            dx=digits(x,b)
                            assert all(not d or word[i]==d for i,d in enumerate(dx))
                            tails+=1
                    assert set(got)==set(range(M))
                    delta=2 if s==1 else -2
                    assert all((got[j+1]-got[j])%M==delta%M for j in range(M-1))
                    cases+=1
                    residues+=M
    return cases,residues,tails


def dist(x):
    x %= 1
    return min(x,1-x)


def check_circle():
    cases = edges = 0
    for q in range(3,60):
        for p in range(1,(q+1)//2):
            if gcd(p,q)!=1:
                continue
            t=F(p,q)
            # Rational eps not at a phase boundary in the finite cyclic test.
            for E in range(5,20,2):
                for e in range(1,(E+1)//2):
                    eps=F(e,E)
                    if not t<eps or any(dist(j*t)==eps for j in range(q)):
                        continue
                    exits=[j for j in range(1,q) if dist(j*t)>eps]
                    if not exits:
                        continue
                    L=exits[0]
                    assert L>=2
                    pos=[j*t%1 for j in range(L+1)]
                    assert len(set(pos))==L+1
                    graph=[[dist(a-b)<eps for b in pos] for a in pos]
                    assert all(graph[i][j] for i in range(L) for j in range(L))
                    assert not graph[0][L] and not graph[L][0]
                    # Sharp finite-cell completion at alpha=(L-1)/L.
                    flow=Counter({(i,i+1):L-1 for i in range(L)})
                    for i in range(L):
                        flow[i,0]+=1
                    for j in range(1,L+1):
                        flow[L,j]+=1
                    assert all(graph[i][j] for i,j in flow if flow[i,j])
                    assert all(sum(flow[i,j] for j in range(L+1))==L for i in range(L+1))
                    assert all(sum(flow[i,j] for i in range(L+1))==L for j in range(L+1))
                    c=F(L-1,L)
                    assert c==(L-1)*(1-c)
                    assert c+F(1,100*L)>(L-1)*(1-c-F(1,100*L))
                    cases+=1
                    edges+=sum(map(sum,graph))
    return cases,edges


def check_two_label():
    cases=0
    for q in range(3,100):
        # Every symmetric neighborhood of zero in this family has the
        # half-retention obstruction when not additively closed.
        for R in range(1,(q+1)//2):
            V={a%q for a in range(-R,R+1)}
            for a,b in product(V,repeat=2):
                c=(a+b)%q
                if c in V:
                    continue
                assert a!=0 and b!=0 and c!=0 and a!=c
                assert (-a)%q in V and (-b)%q in V and (-c)%q not in V
                cases+=1
    return cases


if __name__=='__main__':
    print('balanced digit blocks / words:', *check_histograms())
    print('signed prefix gadgets / residue visits / unchanged high blocks:', *check_gadget())
    print('sharp circle first-exit cases / allowed edges:', *check_circle())
    print('two-label half-retention obstructions:',check_two_label())
    print('PASS')
