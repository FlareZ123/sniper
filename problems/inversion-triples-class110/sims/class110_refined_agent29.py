#!/usr/bin/env python3
"""Exact independent diagnostics for Class 110; no external dependencies."""
from collections import Counter
from itertools import combinations
from math import comb
import sys

A = frozenset(((1, 0, 1), (1, 0, 2), (1, 1, 0)))
B = frozenset(((0, 2, 1), (1, 0, 1), (1, 1, 0)))
D = frozenset(((0, 2, 1), (1, 0, 0), (1, 0, 1)))


def rank3(a, b, c):
    vals = sorted({a, b, c})
    return (vals.index(a), vals.index(b), vals.index(c))


def right_extend(words, forbidden):
    for w in words:
        pairs = tuple(combinations(w, 2))
        for x in range(len(w) + 1):
            if all(rank3(a, b, x) not in forbidden for a, b in pairs):
                yield w + (x,)


def b_to_d(w):
    """Keep the last internal zero; replace earlier internal zeros by the latest positive."""
    last_zero = max((i for i, x in enumerate(w) if x == 0), default=-1)
    prev = 0
    out = []
    for i, x in enumerate(w):
        if x:
            prev = x
        out.append(prev if x == 0 and prev and i != last_zero else x)
    return tuple(out)


def d_to_mark(w):
    """Return the weakly increasing word and marked position, or (w,None)."""
    seen_pos = False
    for i, x in enumerate(w):
        if x == 0 and seen_pos:
            return w[:i] + tuple(y - 1 for y in w[i+1:]), i - 1
        seen_pos |= x > 0
    return w, None


def init_zeros(w):
    return next((i for i, x in enumerate(w) if x), len(w))


def literal(nmax):
    words = [[()] for _ in range(3)]
    for n in range(1, nmax + 1):
        old_a = words[0]
        words = [list(right_extend(ws, p)) for ws, p in zip(words, (A, B, D))]
        # Independently recover the left tree from literal right extensions.
        def label(w):
            h = next((i for i,x in enumerate(reversed(w)) if x), len(w))
            return w.count(0)+h
        child_labels = {}
        for w in words[0]:
            parent = tuple(max(x-1,0) for x in w[1:])
            if any(w):
                child_labels.setdefault(parent, []).append(label(w))
                if any(parent):
                    assert max(w)==max(parent)+1
        for w in old_a:
            upto = label(w)+1 if any(w) else max(0,2*len(w)-1)
            assert sorted(child_labels.get(w,[]))==list(range(1,upto+1)), (n,w)
        ma = Counter(max(w) for w in words[0])
        assert ma == Counter({m:comb(2*n-2,m)-(comb(2*n-2,m-1) if m else 0) for m in range(n)}), n
        expected = comb(2*n-2, n-1)
        assert all(len(ws) == expected for ws in words), n
        image = {b_to_d(w) for w in words[1]}
        assert len(image) == len(words[1]) and image == set(words[2]), n
        for w in words[1]:
            v = b_to_d(w)
            assert max(w) == max(v) and init_zeros(w) == init_zeros(v)
            u, j = d_to_mark(v)
            if j is not None:
                assert tuple(sorted(u)) == u and u[j] > 0
                assert all(0 <= x <= i for i, x in enumerate(u))
                # Dyck adjacent-up pairs among the first j+1 upsteps.
                repeats = sum(u[k] == u[k-1] for k in range(1, j+1))
                assert w.count(0) == 2 + repeats
        if n == nmax:
            print('literal PASS:', n, 'counts', [len(ws) for ws in words], 'B->D bijection and marked repetition identity')
    return [Counter(w.count(0) for w in ws) for ws in words]


def left_step_a(old):
    new = Counter()
    for (a, h), v in old.items():
        k = a + h
        new[(a+1, h) if a else (0, h+1)] += v
        for i in range(1, k+1):
            new[i, 0] += v
        for i in range(max(a, 1), k):
            new[i, k-i] += v
    return new


def left_step_b(old):
    new = Counter()
    for (b, ell), v in old.items():
        new[b+1, ell] += v
        for i in range(1, b+1):
            new[i, b+ell-i] += v
        # When ell=0 these are b children, including i=b; the
        # separate suffix-change choices i<b have ell=0 too.
        if ell == 0:
            for i in range(1, b):
                new[i, 0] += v
    return new


def by_zeros(labels):
    ans = Counter()
    for (a, h), v in labels.items():
        ans[a+h] += v
    return ans


def add(p, q):
    r = p.copy()
    for i, v in q.items():
        r[i] += v
        if r[i] == 0:
            del r[i]
    return r


def mul(p, q):
    r = Counter()
    for i, v in p.items():
        for j, w in q.items():
            r[i+j] += v*w
    return +r if all(v >= 0 for v in r.values()) else Counter({i:v for i,v in r.items() if v})


def neg(p):
    return Counter({i:-v for i,v in p.items()})


def closed_b_series(nmax):
    """X=z+t X(X+1-z); G=1+t C z/(1-t C X).
    Coefficients computed using signed polynomial convolution, independent of labels.
    """
    one, z = Counter({0:1}), Counter({1:1})
    c = [comb(2*k, k)//(k+1) for k in range(nmax+1)]
    X = [z]
    for n in range(1, nmax+1):
        v = mul(X[n-1], Counter({0:1, 1:-1}))
        for i in range(n):
            v = add(v, mul(X[i], X[n-1-i]))
        X.append(v)
    CX = [Counter() for _ in range(nmax)]
    for n in range(nmax):
        for i in range(n+1):
            CX[n] = add(CX[n], Counter({j:c[i]*v for j,v in X[n-i].items()}))
    G = [one]
    for n in range(1,nmax+1):
        # H=G-1, H=t C z+t C X H.
        v = Counter({1:c[n-1]})
        for i in range(n-1):
            v = add(v, mul(CX[i], G[n-1-i]))
        G.append(v)
    return G


def d_counts(n):
    """Ballot counts of Dyck paths with initial ascent a plus a marked positive."""
    def run(m, a):
        if not 1 <= a <= m:
            return 0
        return a*comb(2*m-a, m)//(2*m-a)
    out = Counter()
    for a in range(1, n+1):
        out[a] += run(n,a)
        if a <= n-1:
            out[a+1] += (n-1-a)*run(n-1,a)
    return +out


def main():
    lmax = int(sys.argv[1]) if len(sys.argv)>1 else 9
    nmax = int(sys.argv[2]) if len(sys.argv)>2 else 40
    empirical = literal(lmax)
    bclosed = closed_b_series(nmax)
    a = b = Counter({(0,0):1})
    # R=1/((1-tz)^2-t), coefficient recurrence in t.
    R = [Counter({0:1})]
    for i in range(1,nmax+1):
        r = mul(R[-1],Counter({0:1,1:2}))
        if i>=2:
            r=add(r,neg(mul(R[-2],Counter({2:1}))))
        R.append(r)
    prev_a=Counter({0:1})
    prev_g=1
    for n in range(1,nmax+1):
        a, b = left_step_a(a), left_step_b(b)
        av, bv, dv = by_zeros(a), by_zeros(b), d_counts(n)
        expected = comb(2*n-2, n-1)
        assert sum(av.values()) == sum(bv.values()) == sum(dv.values()) == expected, n
        assert bv == bclosed[n], (n, bv, bclosed[n])
        lhs=add(mul(av,Counter({0:1,1:-1})),mul(prev_a,Counter({2:1})))
        rhs=Counter({1:prev_g})
        if n>=3:
            rhs=add(rhs,mul(R[n-3],Counter({2:1,3:-1})))
        assert lhs==rhs,(n,lhs,rhs)
        if n>=2:
            assert 4*sum(k*v for k,v in bv.items())==(n+3)*expected+2*4**(n-2)
        prev_a,prev_g=av,expected
        if n == lmax:
            assert [av,bv,dv] == empirical, n
        if n in (10,20,40,80):
            means = [sum(k*v for k,v in w.items())/expected for w in (av,bv,dv)]
            print('n',n,'means A,B,D',*(round(x,8) for x in means), 'B/n',round(means[1]/n,8))
    print('refined DP/closed-series PASS through', nmax)


if __name__ == '__main__':
    main()
