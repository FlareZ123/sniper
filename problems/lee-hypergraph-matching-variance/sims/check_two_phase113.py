#!/usr/bin/env python3
"""Finite exact scalar recurrence and constructive STS exchange obstructions.
Synthetic coefficient tests use rational phase degrees and mixture weights;
no claim of matching-count realizability or asymptotic proof from these tests.
"""
from fractions import Fraction as F
from math import prod
from collections import defaultdict, deque

def linear_L(k):
    return (k-1)+(k-1)**2*(k-2)//2

def check_recurrence(k, d, N, Dplus, Dminus):
    assert Dminus < d < Dplus
    c = (d-Dminus)/(Dplus-Dminus)
    ratio = Dminus/Dplus
    w = Dplus / N**(k-1)
    r = k-1
    L = linear_L(k)
    base = [w*(N-m)**k for m in range(N+1)] + [F(0)]*r
    mixed = []
    W = F(1)
    prev_gamma = F(0)
    for m in range(N):
        gamma = (c+(1-c)*W*ratio)/(c+(1-c)*W)
        assert 0 < gamma <= 1 and gamma >= prev_gamma
        mixed.append(base[m]*gamma)
        prev_gamma = gamma
        W *= ratio
    mixed += [F(0)]*(r+1)
    assert mixed[0] == N*d
    for ratios in (base, mixed):
        for m in range(N+1):
            x = N-m
            lhs = max(F(0), ratios[m]-L*x)**k
            rhs = (F(d*x**(k-1)*max(0,x-r), prod(m+j for j in range(1,r+1)))
                   *prod(ratios[m:m+r]))
            assert lhs <= rhs, (k,d,N,m,lhs,rhs)
    return 2*(N+1)

def mul_alpha(x, h):
    result = 0
    for i in range(h):
        result |= (0,2,3,1)[(x >> (2*i)) & 3] << (2*i)
    return result

def sts_obstruction(h):
    n = 4**h-1
    d = (n-1)//2
    mu = n*d**(-1/3)
    # The cap merely makes the greedy proof valid in the smallest test cases.
    B = max(1,min(int(mu**.75), n//24))
    adj = defaultdict(list)
    def join(u,v):
        adj[u].append(v); adj[v].append(u)
    next_red = B
    for j in range(B-1):
        join(j,next_red); join(j+1,next_red); next_red += 1
    for j in range(B):
        while len(adj[j]) < 3:
            join(j,next_red); next_red += 1
    assert next_red == 3*B+1
    triples = {0:(1,2,3)}
    used = {1,2,3}
    todo = deque([(0,None,None)])
    while todo:
        u,parent,parent_pivot = todo.popleft()
        children = [v for v in adj[u] if v != parent]
        pivots = [v for v in triples[u] if v != parent_pivot]
        assert len(children) <= len(pivots)
        for child,v in zip(children,pivots):
            x = next(x for x in range(1,n+1)
                     if x not in used and x^v not in used and x != v)
            triples[child] = (v,x,x^v)
            used.update([x,x^v])
            todo.append((child,u,v))
    assert len(used) == 6*B+3
    assert len(triples) == 3*B+1
    for v,e in triples.items():
        assert e[0]^e[1]^e[2] == 0
        for w in range(v):
            assert len(set(e)&set(triples[w])) == (w in adj[v])
    spread = []
    unseen = set(range(1,n+1))
    while unseen:
        x = min(unseen)
        a = mul_alpha(x,h)
        e = (x,a,x^a)
        assert set(e) <= unseen
        unseen.difference_update(e)
        spread.append(e)
    bad = [e for e in spread if used.intersection(e)]
    good = [e for e in spread if not used.intersection(e)]
    R = max(len(bad),2*B+1+int(mu/3))
    assert R <= n//3
    common = good[R-len(bad):]
    red = common + [triples[i] for i in range(B,3*B+1)]
    blue = common + [triples[i] for i in range(B)]
    for M in (red,blue):
        assert len({v for e in M for v in e}) == 3*len(M)
    Ured = n-3*len(red); Ublue = n-3*len(blue)
    assert Ublue-Ured == 3*(B+1)
    return n,B,Ured,Ublue,(B+1)**2

if __name__ == '__main__':
    rows = 0
    for k in range(3,8):
        for d in (3,4,5):
            N = d**3
            # Rational perturbation with a nontrivial exact first-coefficient blend.
            Dplus = d+F(1,d*d)
            Dminus = d-F(1,2*d*d)
            rows += check_recurrence(k,d,N,Dplus,Dminus)
    print('Exact recurrence checks:', rows)
    for h in range(3,9):
        print('STS n,B,Ured,Ublue,S2:', *sts_obstruction(h))
