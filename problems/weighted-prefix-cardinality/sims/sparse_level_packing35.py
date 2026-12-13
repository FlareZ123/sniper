"""Exact constructions for sparse-level weighted profiles; Python stdlib only.

Input P is a literal feasible prefix code, not necessarily a cardinality optimum.
Both routines preserve all level-weight sums. Run this file for diagnostics.
"""
from collections import Counter, defaultdict
from itertools import product
import random


def rank(w):
    return w.count('a')


def profile(P):
    W = Counter()
    for w in P:
        W[len(w)] += 1 << rank(w)
    return W


def prefix(P):
    S = sorted(P)
    return len(S) == len(set(S)) and all(not y.startswith(x) for x, y in zip(S, S[1:]))


def capped_terms(W, k):
    """Exponents of the minimum-size dyadic representation with cap k."""
    top, rest = divmod(W, 1 << k)
    return [k] * top + [j for j in range(k) if (rest >> j) & 1]


def residue(P, r, h):
    """Select literal coins with total sum(P) mod 2**(r+h)."""
    bins = defaultdict(list)
    for w in P:
        a = rank(w)
        assert a >= r
        if a < r + h:
            bins[a].append([w])
    out = []
    for a in range(r, r + h):
        rows = bins[a]
        if len(rows) & 1:
            out.extend(rows.pop())
        if a + 1 < r + h:
            for i in range(0, len(rows), 2):
                bins[a+1].append(rows[i] + rows[i+1])
    assert sum(1 << rank(w) for w in out) == sum(1 << rank(w) for w in P) % (1 << (r+h))
    return out


def complete(header, k, A):
    """Realize one power 2**A in a fixed subtree by <= 3**deficit leaves."""
    u = k - len(header)
    a = rank(header)
    assert 0 <= u and a <= A <= k
    if A <= a+u:
        return [header + 'a' * (A-a) + 'b' * (u-A+a)]
    d = A - a-u
    assert u >= 2*d
    return [header + ''.join(v) + 'a' * (u-2*d) for v in product(('aa','ab','ba'), repeat=d)]


def split_head(P, L):
    early = [w for w in P if len(w) <= L]
    late = defaultdict(list)
    for w in P:
        if len(w) > L:
            late[len(w)].append(w)
    if not late:
        return early, late, '', 0
    v = min((w[:L] for ws in late.values() for w in ws), key=lambda x: (rank(x), x))
    return early, late, v, rank(v)


def balanced_repack(P, L, h):
    """Require every late length > 3L+4h and <=2**h late high terms."""
    early, late, v, r = split_head(P, L)
    if not late:
        return early
    tags = iter(product(('ab','ba'), repeat=h))
    out = early[:]
    for k, ws in sorted(late.items()):
        assert k > 3*L + 4*h
        W = sum(1 << rank(w) for w in ws)
        out.extend(residue(ws, r, h))
        for A in capped_terms(W, k):
            if A >= r+h:
                tag = v + ''.join(next(tags))
                out.extend(complete(tag, k, A))
    assert prefix(out) and profile(out) == profile(P)
    return out


def sparse_levels(P):
    W = profile(P)
    if not W:
        return []
    if 0 in W:
        assert P == ['']
        return P[:]
    q = sum(len(capped_terms(w, k)) for k, w in W.items())
    h = max(1, (q-1).bit_length())
    L = 0
    for _ in range(len(W)+1):
        R = 3*L + 4*h
        if not any(L < k <= R for k in W):
            return balanced_repack(P, L, h)
        L = R
    raise AssertionError('pigeonhole')


def ladder_repack(P, L):
    """Linear tail for sufficiently long gap; choose a different ladder tag per term."""
    early, late, v, r = split_head(P, L)
    if not late:
        return early
    B0 = L-r
    out = early[:]
    terms = []
    for k, ws in sorted(late.items()):
        W = sum(1 << rank(w) for w in ws)
        out.extend(residue(ws, r, 1))
        terms.extend((k,A) for A in capped_terms(W,k) if A >= r+1)
    q = len(terms)
    used = set()
    for k, A in terms:
        t, a = k-L, A-r
        b = t-a
        assert t >= q+2*B0+3
        options = []
        if b >= 1:
            options = ['b'*j+'a' for j in range(1,min(b,q)+1)]
            options += ['a'*j+'b' for j in range(1,min(a,q)+1)]
        else:
            d = 1-b
            options = ['a'*j+'b' for j in range(1,min(q,t-1-2*d)+1)]
        tag = next(x for x in options if x not in used)
        used.add(tag)
        out.extend(complete(v+tag, k, A))
    assert prefix(out) and profile(out) == profile(P)
    return out


def mixed_ladder(types):
    """Every mixed multiset with all lengths >= its size has a Parikh-equivalent prefix code."""
    n = len(types)
    used = set()
    out = []
    for a,b in types:
        assert a >= 1 and b >= 1 and a+b >= n
        options = ['b'*j+'a' for j in range(1,min(b,n)+1)]
        options += ['a'*j+'b' for j in range(1,min(a,n)+1)]
        tag = next(x for x in options if x not in used)
        used.add(tag)
        out.extend(complete(tag,a+b,a))
    assert prefix(out)
    assert Counter((rank(w),len(w)-rank(w)) for w in out) == Counter(types)
    return out


def random_prefix(rng, n, maxlen):
    pool = ['']
    for _ in range(n*2):
        opts = [w for w in pool if len(w) < maxlen]
        if not opts:
            break
        w = rng.choice(opts)
        pool.remove(w)
        pool.extend((w+'a',w+'b'))
    return rng.sample(pool, min(n,len(pool)))


def run():
    rng = random.Random(3504203)
    for _ in range(3000):
        P = random_prefix(rng, rng.randint(1, 25), rng.randint(2, 20))
        Q = sparse_levels(P)
        assert prefix(Q) and profile(Q) == profile(P)
    for _ in range(1500):
        L = rng.randint(0, 5)
        head = []
        roots = [''.join(v) for v in product('ab', repeat=L)]
        rng.shuffle(roots)
        nhead = rng.randrange(len(roots))
        head = roots[:nhead]
        late = []
        for v in roots[nhead:nhead+rng.randint(1, min(5,len(roots)-nhead))]:
            for w in random_prefix(rng, rng.randint(1,8), 6):
                late.append(v+w+'a'*rng.randint(40,70))
        P = head+late
        q = sum(len(capped_terms(w,k)) for k,w in profile(late).items())
        h = max(1,(q-1).bit_length())
        pad = max(0,3*L+4*h+1-min(map(len,late)),L+q+2*L+3-min(map(len,late)))
        late = [w+'a'*pad for w in late]
        P = head+late
        Q = balanced_repack(P,L,h)
        R = ladder_repack(P,L)
        assert prefix(Q) and profile(Q) == profile(P)
        assert prefix(R) and profile(R) == profile(P)
    for _ in range(3000):
        n = rng.randint(1,35)
        types = []
        for i in range(n):
            k = rng.randint(max(2,n), max(2,n)+100)
            a = rng.randint(1,k-1)
            types.append((a,k-a))
        mixed_ladder(types)
    for d in range(1,11):
        for u in (2*d,2*d+2):
            W = complete('b'*d, d+u, d+u)
            assert len(W) == 3**d and profile(W) == {d+u: 1 << (d+u)}
    print('PASS: 3000 sparse-level, 1500 balanced+ladder, 3000 mixed-type, 20 overflow diagnostics')


if __name__ == '__main__':
    run()
