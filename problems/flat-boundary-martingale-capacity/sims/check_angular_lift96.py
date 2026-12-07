"""Exact rational diagnostic for finite angular transport lifting.

This checks the finite transportation mixture, greedy direct radial allocation,
and support/marginal identities. It does not replace the analytic proof of
Choquet, measurable parametrization, or the stationary coding theorem.
"""
from fractions import Fraction as F
from random import Random
from collections import defaultdict, deque


def cycle(M):
    n, m = len(M), len(M[0])
    adj = defaultdict(list)
    for i in range(n):
        for j in range(m):
            if not M[i][j]:
                continue
            u, v = i, n + j
            pred = {u: None}
            q = deque([u])
            while q and v not in pred:
                x = q.popleft()
                for y in adj[x]:
                    if y not in pred:
                        pred[y] = x
                        q.append(y)
            if v in pred:
                seq = [v]
                while seq[-1] != u:
                    seq.append(pred[seq[-1]])
                out = [(i, j, 1)]
                sign = -1
                for a, b in zip(seq, seq[1:]):
                    ii, jj = (a, b-n) if a < n else (b, a-n)
                    out.append((ii, jj, sign))
                    sign = -sign
                assert sign == 1
                return out
            adj[u].append(v)
            adj[v].append(u)
    return None


def decompose(M):
    C = cycle(M)
    if C is None:
        return [(F(1), M)]
    a = min(M[i][j] for i, j, s in C if s == -1)
    b = min(M[i][j] for i, j, s in C if s == 1)
    assert a > 0 and b > 0
    plus = [row[:] for row in M]
    minus = [row[:] for row in M]
    for i, j, s in C:
        plus[i][j] += a*s
        minus[i][j] -= b*s
    assert sum(x > 0 for row in plus for x in row) < sum(x > 0 for row in M for x in row)
    assert sum(x > 0 for row in minus for x in row) < sum(x > 0 for row in M for x in row)
    return [(b/(a+b)*w, L) for w,L in decompose(plus)] + [
        (a/(a+b)*w, L) for w,L in decompose(minus)]


def normalize(xs):
    s = sum(xs)
    return [F(x, s) for x in xs]


def check(weights, radii, s, v):
    k, jn = len(weights), len(v)
    total = sum(w*r for w,r in zip(weights,radii))
    assert 0 <= s <= total
    d = []
    remaining = s
    for w,r in zip(weights,radii):
        x = min(remaining, w*r)
        d.append(x/r if r else F(0))
        remaining -= x
    assert remaining == 0
    assert sum(r*x for r,x in zip(radii,d)) == s
    assert sum(0 < x < w for x,w in zip(d,weights)) <= 1
    rows = [i for i in range(k) if radii[i]*(weights[i]-d[i]) > 0]
    direct = sum(x > 0 for x in d)
    apex = sum(r == 0 for r in radii)
    residual = total-s
    if not residual:
        assert direct + apex <= k
        return 0
    p = [radii[i]*(weights[i]-d[i])/residual for i in rows]
    M = [[a*b for b in v] for a in p]
    leaves = decompose(M)
    assert sum(w for w,_ in leaves) == 1
    avg = [[F(0) for _ in v] for _ in rows]
    for w,L in leaves:
        assert w > 0
        assert all(x >= 0 for row in L for x in row)
        assert [sum(row) for row in L] == p
        assert [sum(row[j] for row in L) for j in range(jn)] == v
        support = sum(x > 0 for row in L for x in row)
        assert support <= len(rows)+jn-1
        assert direct+apex+support <= k+jn
        X = [[residual*x/radii[i] for x in row] for i,row in zip(rows,L)]
        assert [sum(row) for row in X] == [weights[i]-d[i] for i in rows]
        assert [sum(radii[i]*X[a][j] for a,i in enumerate(rows)) for j in range(jn)] == [residual*x for x in v]
        for a,row in enumerate(L):
            for b,x in enumerate(row):
                avg[a][b] += w*x
    assert avg == M
    return len(leaves)


def main():
    rng = Random(9604066)
    cases = 0
    leaves = 0
    for k in range(1,4):
        for j in range(1,7):
            for trial in range(30):
                w = normalize([rng.randint(1,20) for _ in range(k)])
                r = [F(rng.randint(0,20), rng.randint(1,20)) for _ in range(k)]
                total = sum(a*b for a,b in zip(w,r))
                v = normalize([rng.randint(1,20) for _ in range(j)])
                frac = F(rng.randint(0,20),20)
                for s in (F(0), total*frac, total):
                    leaves += check(w,r,s,v)
                    cases += 1
    print(f'PASS {cases} exact rational cases, {leaves} forest mixture leaves')

if __name__ == '__main__':
    main()
