"""Exact rational diagnostics for frequency-two star-cover adjunction.
Run without -O. No third-party dependencies. The analytic proof is independent.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import factorial
from random import Random


def subsets(bits):
    s = bits
    while True:
        yield s
        if s == 0:
            break
        s = (s - 1) & bits


def indices(bits):
    while bits:
        b = bits & -bits
        yield b.bit_length() - 1
        bits -= b


def star_covers(B, a):
    """Return a cached enumerator of (weight, center mask, deletable blocks).
    An edge component counts both endpoints as centers; a singleton gives a
    singleton deletable block. A larger star's leaves form a block in which
    deleting all vertices is forbidden. Zero-weight covers can be omitted.
    """
    n = len(a)
    neighbors = [sum(1 << j for j in range(n) if B[i][j]) for i in range(n)]

    @lru_cache(None)
    def covers(mask):
        if mask == 0:
            return ((F(1), 0, ()),)
        v = (mask & -mask).bit_length() - 1
        r = mask ^ (1 << v)
        out = []
        if a[v]:
            for z, centers, blocks in covers(r):
                out.append((a[v]*z, centers, blocks+((1 << v, False),)))
        for S in subsets(r & neighbors[v]):
            if not S:
                continue
            w = F(1)
            for u in indices(S):
                w *= B[v][u]
            c = ((1 << v) | S) if S.bit_count() == 1 else (1 << v)
            block = () if S.bit_count() == 1 else ((S, True),)
            for z, centers, blocks in covers(r ^ S):
                out.append((w*z, centers | c, blocks+block))
        for u in indices(r & neighbors[v]):
            rr = r ^ (1 << u)
            for S in subsets(rr & neighbors[u]):
                if not S:
                    continue
                w = B[v][u]
                for j in indices(S):
                    w *= B[u][j]
                for z, centers, blocks in covers(rr ^ S):
                    out.append((w*z, centers | (1 << u), blocks+((S | (1 << v), True),)))
        return tuple(out)
    return covers


def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p


def check(B, a, w, t):
    n = len(a)
    full = (1 << n) - 1
    assert all(a[i] + w[i] + sum(B[i]) == 1 for i in range(n))
    assert 0 <= sum(w) <= t <= 1
    raw = star_covers(B, a)
    A = sum(z for z, _, _ in raw(full))
    old = sum(z for z, _, _ in star_covers(B, [a[i]+w[i] for i in range(n)])(full))
    newB = [list(B[i])+[w[i]] for i in range(n)] + [list(w)+[F(0)]]
    new = sum(z for z, _, _ in star_covers(newB, list(a)+[t-sum(w)])((1 << (n+1))-1))
    D = sum(z * sum(w[i] for i in indices(full ^ c)) for z,c,_ in raw(full))
    assert new == old - (1-t)*A - D
    expansion = F(0)
    for S in subsets(full):
        restricted = sum(z for z,_,_ in raw(full ^ S))
        removable = sum(z for z,_,blocks in raw(full)
            if not S & ~sum(b for b,_ in blocks)
            and all(not forbidden or S & b != b for b,forbidden in blocks))
        assert removable <= prod(1-w[i] for i in indices(S))*restricted
        expansion += prod(w[i] for i in indices(S))*restricted
    assert expansion == old
    if A and all(x < 1 for x in w):
        lower = F(0)
        for z,c,blocks in raw(full):
            g = F(1)
            for b,forbidden in blocks:
                g *= (1-prod(w[i] for i in indices(b)) if forbidden else 1)/prod(1-w[i] for i in indices(b))
            Y = sum(w[i] for i in indices(full ^ c))
            assert g >= sum(Y**k/F(factorial(k)) for k in range(10))
            lower += z*g
        assert old >= lower
        y = D/A
        assert old >= A*sum(y**k/F(factorial(k)) for k in range(10))
    # Exact rational lower bound on 1-exp(-t) via alternating expansion.
    bound = sum((-1)**(k+1)*t**k/F(factorial(k)) for k in range(1,11))
    assert new >= bound*old


def check_edge(B, a, u, v):
    n=len(a); full=(1<<n)-1; x=B[u][v]
    H=[r[:] for r in B];H[u][v]=H[v][u]=F(0)
    b=list(a);b[u]+=x;b[v]+=x
    W=lambda C,d:sum(z for z,_,_ in star_covers(C,d)(full))
    assert W(B,a)>=(1-x+x*x)*W(H,b)


def main():
    rng=Random(261200371); cases=0; edges=0
    for n in range(1,8):
        for _ in range(80):
            d=rng.randint(2,9)
            B=[[F(0) for _ in range(n)] for _ in range(n)]
            rem=[d]*n
            ij=list(combinations(range(n),2));rng.shuffle(ij)
            for i,j in ij:
                x=rng.randint(0,min(rem[i],rem[j]))
                B[i][j]=B[j][i]=F(x,d);rem[i]-=x;rem[j]-=x
            a0=[F(x,d) for x in rem]
            w=[F(0)]*n; left=d
            for i in rng.sample(range(n),n):
                x=rng.randint(0,min(left,rem[i]));w[i]=F(x,d);left-=x
            t=sum(w)+F(rng.randint(0,left),d)
            a=[a0[i]-w[i] for i in range(n)]
            check(B,a,w,t); cases+=1
            for i,j in ij:
                if B[i][j]:
                    check_edge(B,a0,i,j);edges+=1
    print(f'PASS: {cases} exact adjunction identities and subset-removal bounds; {edges} edge-insertion checks')

if __name__=='__main__':
    main()
