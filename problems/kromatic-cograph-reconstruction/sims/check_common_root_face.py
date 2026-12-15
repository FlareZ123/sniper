"""Exact small-graph checks for the common-root Newton face theorem.

This is a finite independent diagnostic, not a proof of the theorem.
All graph profiles are enumerated by the independent-set deletion recurrence;
all root tests are rational polynomial arithmetic (no floating point).
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import comb


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return tuple(out)


def divmod_monic(p, q):
    assert q[-1] == 1
    p = list(p)
    quot = [0] * max(0, len(p)-len(q)+1)
    while len(p) >= len(q):
        s, c = len(p)-len(q), p[-1]
        quot[s] = c
        for i, a in enumerate(q):
            p[s+i] -= c*a
        while p and p[-1] == 0:
            p.pop()
    return tuple(quot), tuple(p)


def order(p, q):
    # q is a monic minimal polynomial of the designated root.
    k = 0
    while True:
        quo, rem = divmod_monic(p, q)
        if rem:
            return k
        assert quo, (p, q)
        p = quo
        k += 1


def value(p, x):
    r = Fraction(0)
    for a in reversed(p):
        r = r*x + a
    return r


def sign_at_root(p, q, lo, hi):
    """The supplied bracket isolates a simple sign-changing root of q.
    Rational interval Horner evaluation of the remainder proves its sign.
    All fixtures use a monic irreducible q of degree 1 or 2.
    """
    _, p = divmod_monic(p, q)
    if not p:
        return 0
    lo, hi = Fraction(lo), Fraction(hi)
    assert value(q, lo)*value(q, hi) <= 0
    for _ in range(120):
        a = b = Fraction(0)
        for c in reversed(p):
            xs = [a*lo, a*hi, b*lo, b*hi]
            a, b = min(xs)+c, max(xs)+c
        if a > 0:
            return 1
        if b < 0:
            return -1
        mid = (lo+hi)/2
        vm = value(q, mid)
        if vm == 0:
            v = value(p, mid)
            return (v > 0)-(v < 0)
        if value(q, lo)*vm < 0:
            hi = mid
        else:
            lo = mid
    raise AssertionError(('unresolved exact sign', p, q, lo, hi))


def graph(n, edges, complement=False):
    es = {tuple(sorted(e)) for e in edges}
    return tuple(sum(1 << j for j in range(n) if j != i and
                     ((tuple(sorted((i, j))) in es) != complement))
                 for i in range(n))


def profiles(adj):
    n = len(adj)
    @lru_cache(None)
    def ip(s):
        if not s:
            return (1,)
        v = (s & -s).bit_length()-1
        a = ip(s ^ (1 << v))
        b = ip(s & ~(adj[v] | (1 << v)))
        out = [0]*max(len(a), len(b)+1)
        for i, c in enumerate(a): out[i] += c
        for i, c in enumerate(b): out[i+1] += c
        return tuple(out)
    return [ip(s) for s in range(1 << n)]


def coefficient(p, j):
    return p[j] if j < len(p) else 0


def check_common(adjs, q, bracket):
    ps = [profiles(g) for g in adjs]
    m = len(ps)
    sizes = [len(g) for g in adjs]
    N = sum(sizes)
    for p in ps:
        assert order(p[-1], q) == 1
        deriv = tuple(i*c for i,c in enumerate(p[-1]) if i)
        assert sign_at_root(deriv, q, *bracket) > 0
        assert all(sign_at_root(f, q, *bracket) > 0 for f in p[:-1])
    d = sum(len(p[-1])-1 for p in ps)
    R = max(len(p[-1])-1 for p in ps)
    j = d-R+1
    axis = Counter()
    full = []
    fmin, fmax, gmax = float('inf'), -1, -1
    top = 0
    nseen = 0
    for ss in product(*(range(len(p)) for p in ps)):
        f = (1,)
        for p,s in zip(ps,ss):
            f = mul(f,p[s])
        fullcount = sum(s == len(p)-1 for p,s in zip(ps,ss))
        assert order(f,q) == fullcount
        gmax = max(gmax, coefficient(f,j))
        nseen += 1
        if fullcount >= m-1:
            axis[f[1]] += 1
            fmin = min(fmin, coefficient(f,j))
            fmax = max(fmax, coefficient(f,j))
        if fullcount == m:
            full = f
    expected = Counter()
    for n in sizes:
        for k in range(n+1):
            expected[N-n+k] += comb(n,k)
    expected[N] -= m-1
    assert axis == expected
    assert fmin == 0 and fmax == gmax == full[j]
    for ss in product(*(range(len(p)) for p in ps)):
        f = (1,)
        for p,s in zip(ps,ss): f = mul(f,p[s])
        top += coefficient(f,j) == gmax
    assert top == 1
    print('common root:', sizes, 'full subsets:', nseen,
          'face subsets:', sum(axis.values()), 'coverage coordinate:', j)


def check_lift(A, B, q, bracket):
    # One earlier group A and later group B, each connected.
    # Verify the exposed full-A face and its exact polynomial convolution.
    pa = [profiles(g) for g in A]
    pb = [profiles(g) for g in B]
    for p in pa:
        assert order(p[-1],q) == 1
        assert all(sign_at_root(f,q,*bracket)>0 for f in p[:-1])
    for p in pb:
        assert all(sign_at_root(f,q,*bracket)>0 for f in p)
    nA = len(pa)
    fixed = (1,)
    for p in pa: fixed = mul(fixed,p[-1])
    j = len(fixed)
    max_all = -1
    top_count = 0
    face = Counter()
    for ss in product(*(range(len(p)) for p in pa+pb)):
        f = (1,)
        for p,s in zip(pa+pb,ss): f=mul(f,p[s])
        k = sum(s == len(p)-1 for p,s in zip(pa,ss[:nA]))
        assert order(f,q)==k
        c = coefficient(f,j)
        if c>max_all: max_all,top_count=c,1
        elif c==max_all: top_count+=1
        if k==nA: face[f]+=1
    expected=Counter()
    for ss in product(*(range(len(p)) for p in pb)):
        f=fixed
        for p,s in zip(pb,ss): f=mul(f,p[s])
        expected[f]+=1
    assert face==expected and top_count==1
    assert min(coefficient(f,j) for f in face)==0
    assert max(coefficient(f,j) for f in face)==max_all
    print('lift:', [len(g) for g in A], '->', [len(g) for g in B],
          'face subsets:', sum(face.values()), 'coverage coordinate:', j)


def clique(n):
    return graph(n, [], complement=True)


if __name__ == '__main__':
    p3=graph(3,[(0,1),(1,2)])
    # minimal polynomial X^2+3X+1; first negative root in (-1/2,-1/3)
    check_common([p3,p3,p3,p3],(1,3,1),('-1/2','-1/3'))
    # Distinct connected cographs with identical independence polynomial.
    a=graph(7,[(0,i) for i in range(1,5)]+[(5,6)],complement=True)
    b=graph(7,[(i,j) for i in (0,1) for j in (2,3)]+[(4,5)],complement=True)
    assert sorted(x.bit_count() for x in a)!=sorted(x.bit_count() for x in b)
    # For 1+7X+5X^2, use the monic minimal polynomial over Q.
    q=(Fraction(1,5),Fraction(7,5),1)
    check_common([a,b],q,('-1/5','-1/7'))
    check_common([clique(3)]*3,(Fraction(1,3),1),('-2/5','-1/4'))
    check_lift([clique(4),clique(4)],[p3,p3],(Fraction(1,4),1),('-3/10','-1/5'))
    print('PASS: all exact small-graph diagnostics')
