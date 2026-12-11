"""Exact rank-two Farey-Euler checks (Python 3 standard library only)."""
from itertools import combinations, product
from math import gcd, comb
from random import Random


def det(p, q):
    return p[0]*q[1]-p[1]*q[0]


def edges_triangles(P):
    P = sorted(set(P))
    E = [(p,q) for p,q in combinations(P,2) if abs(det(p,q)) == 1]
    ES = {frozenset(e) for e in E}
    PS = set(P)
    T = set()
    for p,q in E:
        for a,b in product((-1,1), repeat=2):
            r = (a*p[0]+b*q[0], a*p[1]+b*q[1])
            if r in PS and r != p and r != q:
                assert frozenset((p,r)) in ES and frozenset((q,r)) in ES
                T.add(frozenset((p,q,r)))
    return E, T


def component_count(P,E):
    g = {p:set() for p in P}
    for p,q in E:
        g[p].add(q); g[q].add(p)
    todo = set(P); c = 0
    while todo:
        c += 1
        stack = [todo.pop()]
        while stack:
            p = stack.pop()
            for q in g[p] & todo:
                todo.remove(q); stack.append(q)
    return c


def compositions(h,k):
    if k == 1:
        yield (h,)
    else:
        for i in range(h+1):
            for z in compositions(h-i,k-1):
                yield (i,)+z


def egcd(a,b):
    if b == 0:
        return a,1,0
    g,u,v = egcd(b,a%b)
    return g,v,u-(a//b)*v


def full_relations(h):
    D = []
    for x,y,z in product(range(-h,h+1),repeat=3):
        d = (-x-y-z,x,y,z)
        if gcd(*d) != 1 or next(i for i in d if i) < 0:
            continue
        if sum(max(i,0) for i in d) <= h:
            D.append(d)
    return D


def rank_two_check(A,h,D,check_fibers=False):
    # Full kernel basis: u=(b/g,-a/g,0), v=(-c*r,-c*s,g).
    a,b,c = A[1:]
    delta = gcd(a,b,c)
    a,b,c = a//delta,b//delta,c//delta
    g,r,s = egcd(a,b)
    P = {}
    for d in D:
        _,x,y,z = d
        if a*x+b*y+c*z != 0:
            continue
        assert z%g == 0
        j = z//g
        assert (x+c*r*j)%(b//g) == 0
        i = (x+c*r*j)//(b//g)
        assert (x,y,z) == (i*(b//g)-c*r*j,-i*(a//g)-c*s*j,g*j)
        assert gcd(i,j) == 1
        P[i,j] = tuple(max(x,0) for x in d)
    E,T = edges_triangles(P)
    def contribution(S):
        m = sum(max(P[p][i] for p in S) for i in range(4))
        return comb(h-m+3,3) if m <= h else 0
    deficit = (sum(contribution((p,)) for p in P)
               -sum(contribution(S) for S in E)
               +sum(contribution(S) for S in T))
    X = list(compositions(h,4))
    literal = len(X)-len({sum(x*a for x,a in zip(v,A)) for v in X})
    assert deficit == literal,(A,h,deficit,literal)
    fibers = 0
    if check_fibers:
        count = 0
        for x in X:
            S = {p for p,v in P.items() if all(a<=b for a,b in zip(v,x))}
            SE = [e for e in E if set(e)<=S]
            ST = [t for t in T if t<=S]
            assert component_count(S,SE) == bool(S)
            assert len(S)-len(SE)+len(ST) == bool(S)
            count += bool(S); fibers += 1
        assert count == literal
    return fibers


def main():
    rng = Random(20261211)
    P = [(a,b) for a in range(1,13) for b in range(-20,21) if gcd(a,b)==1]
    trials = 0
    for _ in range(1500):
        S = rng.sample(P,rng.randrange(0,55))
        E,T = edges_triangles(S)
        assert len(S)-len(E)+len(T)==component_count(S,E)
        trials += 1
    box = 0
    for R,S in product(range(1,13),repeat=2):
        P = [(a,b) for a in range(-R,R+1) for b in range(-S,S+1) if gcd(a,b)==1]
        E,T = edges_triangles(P)
        assert len(E)<=64*R*S and len(T)<=4*len(E)
        box += 1
    profiles = fibers = 0
    for h in range(1,10):
        D = full_relations(h)
        for a,b,c in combinations(range(1,13),3):
            fibers += rank_two_check((0,a,b,c),h,D,h<=4)
            profiles += 1
        for _ in range(120):
            A=(0,)+tuple(sorted(rng.sample(range(1,120),3)))
            fibers += rank_two_check(A,h,D,h<=4)
            profiles += 1
    print(f'PASS {trials} arbitrary Farey induced graphs, {box} coefficient boxes, '
          f'{profiles} literal sumsets, {fibers} individual composition fibers')

if __name__ == '__main__':
    main()
