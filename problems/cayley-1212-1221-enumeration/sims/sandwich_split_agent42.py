"""Exact first-coefficient diagnostics for 1^a 2^h 1^b, no dependencies."""
from collections import Counter
from itertools import combinations, product
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def H(a, b, h):
    s = a + b
    return C(2*s, s) - sum(
        C(2*a-i-1, a-1)*C(2*b+r-1, b-1)
        + C(2*b-i-1, b-1)*C(2*a+r-1, a-1)
        for i in range(1, h) for r in range(1, i+1))


def adj(w):
    return sum(x == y for x, y in zip(w, w[1:]))


def literal_bad(w, a, b, h):
    """Independent greedy ordered-subsequence oracle."""
    for x in set(w):
        for y in set(w):
            if x >= y:
                continue
            p = (x,)*a+(y,)*h+(x,)*b
            j = 0
            for z in w:
                if z == p[j]:
                    j += 1
                    if j == len(p):
                        return True
    return False


def insertion(a, b, h):
    s = a+b
    base = (1,)*a+(2,)*h+(1,)*b
    hist = Counter()
    for inds in combinations(range(2*s+h), s):
        it = iter(base)
        I = set(inds)
        w = tuple(0 if i in I else next(it) for i in range(2*s+h))
        # B is automatically bad, all C occur in its selected gap.
        # Check A by independent greedy subsequence on each possible target.
        if any(literal_bad(tuple(x for x in w if x != 3-y), a, b, h)
               for y in (1, 2)):
            hist[adj(w)] += 1
    return hist


def poly(a, b, h):
    # Central A-gap is base[l:r], with l,r occupied A insertion slots.
    base = (1,)*a+(2,)*h+(1,)*b
    L = len(base)
    s = a+b
    M = {i for i in range(1,L) if base[i-1] == base[i]}
    O = set(range(L+1))-M
    hist = Counter()
    for l in range(L):
        for r in range(l+1,L+1):
            if max(base[l:r].count(1), base[l:r].count(2)) < h:
                continue
            lm = len(M & set(range(l)))
            lo = len(O & set(range(l)))
            rm = len(M & set(range(r+1,L+1)))
            ro = len(O & set(range(r+1,L+1)))
            for ml, ol, mr, orr in product(range(lm+1), range(lo+1), range(rm+1), range(ro+1)):
                dl, dr = ml+ol+1, mr+orr+1
                if dl > a or dr > b:
                    continue
                mu = ml+mr+(l in M)+(r in M)
                j = s-dl-dr+len(M)-mu
                ways = (C(lm,ml)*C(lo,ol)*C(rm,mr)*C(ro,orr)
                        *C(a-1,dl-1)*C(b-1,dr-1))
                if ways:
                    hist[j] += ways
    return hist


def check():
    pairs = 0
    tuples = 0
    for s in range(2,8):
        for a in range(1,s):
            b = s-a
            for h in range(1,5):
                p = poly(a,b,h)
                q = insertion(a,b,h)
                assert p == q and sum(p.values()) == H(a,b,h), (a,b,h,p,q)
                if h >= s:
                    assert H(a,b,h) == C(2*a,a)*C(2*b,b)
                if h >= 2:
                    assert min(p) == h-1 and p[h-1] == 4
                    assert max(p) == 2*s+h-5 and p[max(p)] == 4+(a>=h)+(b>=h)
                pairs += 1
                tuples += C(2*s+h,s)
    cases = 0
    words = 0
    for s in range(3,5):
        h = 2
        for n in range(1,2*s+h+1):
            # Include nonpacked words and every adjacency count.
            counts = {a: Counter() for a in range(1,s)}
            for w in product(range(3), repeat=n):
                words += 1
                for a in counts:
                    if not literal_bad(w,a,s-a,h):
                        counts[a][adj(w)] += 1
            for a in counts:
                p = poly(a,s-a,h) if n == 2*s+h else Counter()
                q = poly(1,s-1,h) if n == 2*s+h else Counter()
                for j in range(n):
                    assert counts[a][j]-counts[1][j] == p[j]-q[j]
                cases += 1
    print(f'PASS {pairs} exact intersection polynomials, {tuples:,} literal insertions; '
          f'{cases} all-word coefficient comparisons, {words:,} words')

if __name__ == '__main__':
    check()
