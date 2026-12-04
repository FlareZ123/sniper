"""Exact diagnostic for the single-negative c=4 theorem.

The proof is analytic; this finite replay is not a completeness argument.
All coefficient evaluations use arbitrary-precision integers and the exact
first-difference Mahler recurrence.
"""
from collections import Counter
from functools import lru_cache


def valuation(n, L):
    v = 0
    while n % L == 0:
        v += 1
        n //= L
    return v, n


def witness(L, e, j, a, b, kind):
    T = L ** (j + 1)
    v, h = valuation(e, L)
    r = j + 1 - v
    if kind == 1:
        if v == 0 or r < 1 or h != a or (e == L and b == L - 1):
            return e * (T*T + 2*T), 'I-primary'
        R = L**r
        if e == L and b == L - 2:
            return e * (T*T + 2*T + R), 'I-tertiary'
        return e * (T*T + T - R), 'I-secondary'
    if e == b*T:
        if j == 0 and b == 1 and a == L-1:
            return e * (3*L*L + 2*L + 1), 'II-special'
        return e * (T*T + 2*T + 2), 'II-right'
    if v >= 1 and r >= 1 and h == a:
        R = L**r
        if a == b:
            return e * (T*T + 2*T + 1 - R), 'II-symmetric'
        return e * (T*T + T + 1 + R), 'II-asymmetric'
    return e * (T*T + T + 1), 'II-primary'


def value(L, terms, n):
    groups = [[] for _ in range(L)]
    for i, c in terms.items():
        groups[i % L].append((i // L, c))
    @lru_cache(None)
    def b(n):
        if n < 0:
            return 0
        if n == 0:
            return 1
        return sum(c*b(n//L-s) for s,c in groups[n%L] if n//L >= s)
    return b(n)


def replay():
    hits = Counter()
    for L in range(5, 10):
        es = set(range(L, 3*L+1))
        es.update(L**v*h for v in range(1,4) for h in range(1,L))
        for e in sorted(es):
            for j in range(4):
                T = L**(j+1)
                for a in range(1,L):
                    for bb in range(1,L-a+1):
                        for kind in (1,2):
                            d = e*(T+(kind==2))
                            f = d+e*T
                            terms = {0:1,e:1,d-a:1,d:-1,d+bb:1,f:1}
                            assert len(terms)==6
                            n, name = witness(L,e,j,a,bb,kind)
                            val = value(L,terms,n)
                            assert val < 0, (L,e,j,a,bb,kind,n,val)
                            hits[name,val] += 1
    for k,v in sorted(hits.items()):
        print(k,v)
    print('PASS',sum(hits.values()),'explicit signed coefficient witnesses')


def mul(A,B):
    out = Counter()
    for a,c in A.items():
        for b,d in B.items():
            out[a+b] += c*d
    return {i:c for i,c in out.items() if c}


def gauges():
    count=0
    for k in range(2,7):
        for L in range(3*k+1,3*k+7):
            for t in (2*L,2*L+1,3*L+7):
                B=L*t
                R={i*t:1 for i in range(k)}
                M={i*B:1 for i in range(k)}
                W={0:1,B:-1,k*B:1,B-1:1,B+L-1:1}
                U=mul(R,W); V=mul(M,W)
                p=mul({i:1 for i in range(L)},U)
                assert U[B]==-1
                assert set(p.values())=={1} and len(p)==3*k*L and p[0]==1
                assert set(V.values())=={1} and len(V)==3*k and V[0]==1
                assert mul(U,M)==mul(R,V)
                count+=1
    print('PASS',count,'geometric-gauge constructions')

if __name__=='__main__':
    replay()
    gauges()
