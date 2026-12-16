#!/usr/bin/env python3
"""Exact small-field census for symmetric r-1 and zero-containing r-1 cliques.
Run without -O. Fields are explicit quadratic towers; no external packages.
"""
from collections import Counter


def field(p, e, eta):
    r = p**e
    assert e in (1, 2)
    if e == 2:
        assert p == 3  # i^2 = 2, irreducible over F_3
    def add(a, b):
        return (a+b) % p if e == 1 else ((a%p+b%p)%p)+p*((a//p+b//p)%p)
    def neg(a):
        return (-a) % p if e == 1 else (-a%p)%p+p*((- (a//p))%p)
    def mul(a, b):
        if e == 1:
            return a*b % p
        x,y,z,w = a%p,a//p,b%p,b//p
        return (x*z+2*y*w)%p+p*((x*w+y*z)%p)
    sq = {mul(x,x) for x in range(r)}
    assert len(sq) == (r+1)//2 and eta not in sq
    E = [(a,b) for a in range(r) for b in range(r)]
    def plus(x,y):
        return (add(x[0],y[0]),add(x[1],y[1]))
    def minus(x):
        return (neg(x[0]),neg(x[1]))
    def times(x,y):
        a,b=x; c,d=y
        return (add(mul(a,c),mul(eta,mul(b,d))),add(mul(a,d),mul(b,c)))
    Q = {times(x,x) for x in E}
    assert len(Q) == (r*r+1)//2
    return r,E,plus,minus,Q


def cliques(vertices, edge, target):
    n = len(vertices)
    adj = [sum(1<<j for j in range(i+1,n) if edge(vertices[i],vertices[j])) for i in range(n)]
    def go(chosen, left):
        need = target-len(chosen)
        if need == 0:
            yield tuple(vertices[i] for i in chosen)
            return
        while left.bit_count() >= need:
            b = left & -left
            left ^= b
            i = b.bit_length()-1
            yield from go(chosen+[i],left & adj[i])
    yield from go([], (1<<n)-1)


def census(p,e,eta):
    r,E,add,neg,Q = field(p,e,eta)
    zero = (0,0)
    reps = [x for x in E if x < neg(x)]
    sym = Counter()
    witness = None
    for C in cliques(reps, lambda x,y: add(x,y) in Q and add(x,neg(y)) in Q, (r-1)//2):
        h = sum(x not in Q for x in C)*2
        sym[h] += 1
        if h and witness is None:
            witness = C
    with_zero = Counter()
    for C in cliques(sorted(Q-{zero}), lambda x,y: add(x,y) in Q, r-2):
        C = set(C)
        u = sum(neg(x) not in C for x in C)
        with_zero[u] += 1
    zero_free = Counter()
    for C in cliques([x for x in E if x != zero], lambda x,y: add(x,y) in Q, r-1):
        A = set(C)
        zero_free[(sum(neg(x) not in A for x in A),sum(x not in Q for x in A))] += 1
    print(f'r={r} symmetric by h={dict(sorted(sym.items()))}; zero-containing by u={dict(sorted(with_zero.items()))}; zero-free by (u,h)={dict(sorted(zero_free.items()))}; witness={witness}',flush=True)
    assert all(u != 2 for u,h in zero_free)
    assert with_zero == {1: (r+1)//2*(r-1)}
    assert sym[0] == (r+1)//2
    if r == 7:
        assert sym == {0:4,4:12}
    else:
        assert set(sym) == {0}
        assert zero_free == {(0,0):5}


if __name__ == '__main__':
    census(7,1,3)
    census(3,2,4)
