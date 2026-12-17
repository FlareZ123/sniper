#!/usr/bin/env python3
"""Exact regressions and finite bound evaluator for the crown witness-conflict theorem.

No numerical square roots or floating-point exclusion decisions. The graph
tests plant the required deletion witnesses (not necessarily H-free hosts);
the analytic manuscript proves necessity for saturated hosts.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb
from random import Random


def stats(M):
    k, x = len(M), len(M[0])
    rows = list(M)
    cols = list(zip(*M))
    dot = lambda a, b: sum(v*w for v, w in zip(a, b))
    R = [[dot(a, b) for b in rows] for a in rows]
    G = [[dot(a, b) for b in cols] for a in cols]
    u = [sum(a) for a in cols]
    U = Q(sum(map(sum, R)), k*k*x)
    C = Q(sum(v*v for row in R for v in row), k*k*x*x)
    assert 0 <= U <= 1 and U*U <= C <= 1
    assert sum(v*v for v in u) == U*k*k*x
    assert sum(v*v for row in G for v in row) == C*k*k*x*x
    centered = sum((Q(G[v][w])-Q(u[v]*u[w], k))**2
                   for v in range(x) for w in range(x))
    assert centered <= k*k*x*x*(C-U*U)
    min_total = 0
    for v, w in combinations(range(x), 2):
        a,b,c,d = [sum(M[i][v] == av and M[i][w] == aw for i in range(k))
                   for av,aw in [(-1,-1),(-1,1),(1,-1),(1,1)]]
        assert a*d*16 == (k+G[v][w])**2-(u[v]+u[w])**2
        assert b*c*16 == (k-G[v][w])**2-(u[v]-u[w])**2
        z = k*k+G[v][w]**2-u[v]**2-u[w]**2-2*abs(k*G[v][w]-u[v]*u[w])
        assert z == 16*min(a*d,b*c)
        min_total += min(a*d,b*c)
    gap = 1+C-2*U-Q(32*min_total,k*k*x*x)
    if gap > 0:
        assert gap*gap <= 4*(C-U*U)
    pairs = list(combinations(range(k), 2))
    distances = [(x-R[i][j])//2 for i,j in pairs]
    assert sum(distances) == Q(k*k*x,4)*(1-U)
    assert sum(comb(d,2) for d in distances) == (
        Q(k*k*x*x,16)*(1-2*U+C)-Q(k*k*x,8)*(1-U))
    s = min(distances)
    alpha = max(0,x-2*s)
    for p in (1,3,5,7,9):
        moment_sum = sum(v**p for row in R for v in row)
        assert moment_sum >= 0
        abs_sum = sum(abs(v)**p for row in R for v in row)
        assert abs_sum <= 2*(k*x**p+k*(k-1)*alpha**p)
        if p >= 3:
            assert C**p <= Q(abs_sum,k*k*x**p)**2
        # Independently replay the square expansion on small instances.
        if x <= 5 and p <= 3:
            rhs = 0
            for coords in product(range(x), repeat=p):
                signed = 0
                for row in M:
                    val = 1
                    for v in coords:
                        val *= row[v]
                    signed += val
                rhs += signed*signed
            assert rhs == moment_sum
    return U,C,min_total,distances


def planted(m, rng):
    """Plant every ordinary-clique deletion witness on its own exterior."""
    pairs = list(combinations(range(2,m),2))
    witnesses = []
    n = 2*m
    for t,(i,j) in enumerate(pairs):
        use_b = bool(t%2)
        q = m-1-use_b
        P,Q_ = list(range(n,n+q)),list(range(n+q,n+2*q))
        n += 2*q
        L = [i]+([m+i] if use_b else [])+P
        R = [j]+([m+j] if use_b else [])+Q_
        match = [(i,Q_[0]),(j,P[0])]+list(zip(P[1:],Q_[1:]))
        if use_b:
            match.append((m+i,m+j))
        assert len(L)==len(R)==len(match)==m
        wanted = {tuple(sorted(e)) for e in match}
        wanted.update(combinations(sorted(L),2))
        wanted.update(combinations(sorted(R),2))
        witnesses.append((i,j,L,R,P+Q_,wanted))
    edges = {e for e in combinations(range(n),2) if e[1]>=2*m and rng.randrange(2)}
    edges.update(combinations(range(m),2))
    edges.update(combinations(range(m,2*m),2))
    edges.update((i,m+i) for i in range(m))
    edges.add((0,m+1))
    for i,j,L,R,ext,wanted in witnesses:
        for e in combinations(sorted(L+R),2):
            if e[1] >= 2*m:
                if e in wanted:
                    edges.add(e)
                else:
                    edges.discard(e)
            elif e != (i,j):
                assert (e in edges)==(e in wanted)
        assert (i,j) in edges and (i,j) not in wanted
    X = list(range(2*m,n))
    M = [[1 if (i,v) in edges else -1 for v in X] for i in range(2,m)]
    U,C,min_total,_ = stats(M)
    s = 2*m-6
    total_conflicts = 0
    upper = 0
    for i,j,L,R,ext,wanted in witnesses:
        assert {e for e in combinations(sorted(L+R),2)
                if e in edges and e!=(i,j)} == wanted
        diff = [v for v in X if ((i,v) in edges) != ((j,v) in edges)]
        chosen = set(ext).intersection(diff)
        assert len(chosen)>=s
        conf = 0
        for v,w in combinations(diff,2):
            same = ((i,v) in edges)==((i,w) in edges)
            conf += same != ((v,w) in edges)
        total_conflicts += conf
        bnd = comb(len(diff),2)-comb(s,2)+m
        assert conf <= bnd
        upper += bnd
    assert min_total <= total_conflicts <= upper
    k,x = m-2,len(X)
    assert x*(k*k//4) >= comb(k,2)*s
    lhs = Q(k-1,k)*(8*s*(s-1)-16*m)
    gap = lhs/(x*x)-1-C
    if gap > 0:
        assert gap*gap <= 4*C


def root_upper(a,p,scale=10**6):
    if a>=1:
        return Q(1)
    lo,hi=0,scale
    target=a.numerator*scale**p
    while lo<hi:
        mid=(lo+hi)//2
        if mid**p*a.denominator>=target:
            hi=mid
        else:
            lo=mid+1
    return Q(lo,scale)


def bound(m):
    k,s=m-2,2*m-6
    F=k*k//4
    lo=(comb(k,2)*s+F-1)//F
    hi=6*m
    L=Q(k-1,k)*(8*s*(s-1)-16*m)
    def impossible(x):
        beta=max(Q(0),1-Q(2*s,x))
        u=min(root_upper(Q(2,k)+2*Q(k-1,k)*beta**p,p)
              for p in range(3,62,2))
        return x*x*(1+u)**2<L
    assert not impossible(hi)
    while lo<hi:
        mid=(lo+hi)//2
        if impossible(mid):
            lo=mid+1
        else:
            hi=mid
    return 2*m+lo


def main():
    rng=Random(301215)
    for k in range(2,10):
        for x in range(2,15):
            for _ in range(3):
                stats([[rng.choice((-1,1)) for _ in range(x)] for _ in range(k)])
    for m in range(4,9):
        planted(m,rng)
    print("PASS exact Gram/min-conflict identities, centered bound, odd moments,")
    print("power means, and all planted deletion witnesses (312 matrices + 5 graphs).")
    print("m, certified necessary host order (integer interval evaluation):")
    for m in (5,10,20,50,100,1000,10000,1000000,100000000):
        print(m,bound(m))
    assert (Q(6828,1000)-4)**2<8<(Q(6829,1000)-4)**2
    print("Analytic asymptotic constant 4+2*sqrt(2) lies in (6.828,6.829).")


if __name__=="__main__":
    main()
