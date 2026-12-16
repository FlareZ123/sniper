#!/usr/bin/env python3
"""Exact threshold decision for fixed large-event/singleton parameters.

Uses timing_classes115.count. No heuristic or probabilistic prune.
`check` runs only small independent completeness diagnostics, not the
full high-order three-exception frontier.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import factorial
from timing_classes115 import carries, large_layouts, count, literal_words


def compact(c):
    """Remove initially unoccupied slots; preserve the complete fiber language."""
    q = 0
    out = []
    for a in c:
        if q + a:
            out.append(a)
        q = max(0, q + a - 1)
    return tuple(out)


def adjusted(c):
    n = len(c)
    q = carries(c)
    O = {j for j, a in enumerate(c) if a == 2 or (a == 1 and q[j] % 2)}
    return tuple(q[j] - (j in O) for j in range(sum(c)))


def reconstruct(R, singletons, t, e):
    """Unique initially full padded ternary state with prescribed odd shift."""
    N = len(R)
    n = N-e
    if e < 0 or n < 0 or any(j >= n or j < 0 for j in singletons):
        return None
    q = 0
    c = []
    for j, Rj in enumerate(R):
        if j in singletons:
            a = 1
            if Rj != q - q % 2:
                return None
        elif Rj == q:
            a = 2
        elif q > 0 and Rj == q-1:
            a = 0
        else:
            return None
        if j >= n and a:
            return None
        c.append(a)
        q += a-1
    if q != 0 or c.count(2) != t:
        return None
    return tuple(c[:n])


def cover_state_candidates(t, r, L, e):
    """Enumerate all compact states admitting at least one L-large word.

    Superset: intervals have distinct ends and even positive lengths, but
    stack/chronology constraints are postponed to exact large_layouts/count.
    """
    N = 2*t+r
    n = N-e
    if e > L+1 or n < 0 or r > n or min(t,r,L,e) < 0:
        return
    seen = set()
    # Each endpoint is in the padded occupied range; starts are shifted labels.
    for ends in combinations(range(2,N),L):
        for starts in product(*(range(b % 2, min(b-2,n)+1, 2) for b in ends)):
            R = [0]*N
            for a,b in zip(starts,ends):
                for j in range(a,b):
                    R[j] += 1
            for ones in combinations(range(n),r):
                c = reconstruct(R,set(ones),t,e)
                if c is not None and c not in seen:
                    seen.add(c)
                    yield c


def compositions(n,k):
    if k == 1:
        yield (n,)
    else:
        for x in range(n+1):
            for tail in compositions(n-x,k-1):
                yield (x,)+tail


def skeletons(v,a,b):
    """Interleave prescribed ordered large events with a zeros and b ones."""
    L = len(v)
    slots = a+b+L
    for lp in combinations(range(slots),L):
        lp = set(lp)
        free = [j for j in range(slots) if j not in lp]
        for zp in combinations(free,a):
            zp = set(zp)
            it = iter(v)
            yield tuple(next(it) if j in lp else 0 if j in zp else 1
                        for j in range(slots))


def pairs(w):
    return sum(a==1 and b==0 for a,b in zip(w,w[1:]))


def runs_excess(w,d):
    return sum(a==b==d for a,b in zip(w,w[1:]))


def binary_counts(c,v):
    q = carries(c)
    t = c.count(2)
    odd = t + sum(a == 1 and q[j] % 2 == 1 for j,a in enumerate(c))
    even = sum(c)-odd
    return even-sum(d%2==0 for d in v), odd-sum(d%2==1 for d in v)


def caps(c,v,H=None):
    """Return z,o,A0,A1 with N(w)<=A0/2^excess00 and <=A1/2^excess11.

    In either parity, a run is determined by its set of labels: zeros
    descend; ones have descending known closes then ascending binary opens.
    """
    if H is None:
        H = large_layouts(c,v)
    z,o = binary_counts(c,v)
    if min(z,o)<0 or not H:
        return z,o,0,0
    return z,o,len(H)*factorial(z),len(H)*factorial(o)


def run_product(w,d):
    """Product of factorials of maximal consecutive d-run lengths."""
    a = 1
    run = 0
    for x in w+(2,):
        if x==d:
            run += 1
        elif run:
            a *= factorial(run)
            run = 0
    return a


def high_words(c,v,T=None):
    """Every realized w with large-only word v and exact count > T is output.

    By default T is ceil(p/2)!. T can be any nonnegative integer for small
    diagnostic checks. For T=0 every word is generated (no complexity claim).
    """
    c,v = tuple(c),tuple(v)
    if T is None:
        p = sum(c)-carries(c)[len(c)-1]
        T = factorial((p+1)//2)
    if T < 0:
        raise ValueError('negative threshold')
    L = len(v)
    z,o,A0,A1 = caps(c,v)
    if min(z,o)<0 or min(A0,A1)<=T:
        return
    if T == 0:
        C0,C1 = z,o
    else:
        C0 = ((A0-1)//T).bit_length()-1
        C1 = ((A1-1)//T).bit_length()-1
    pmin = max(0,z-C0-L-1,o-C1-L-1)
    for P in range(pmin,min(z,o)+1):
        for s in skeletons(v,z-P,o-P):
            for gap in compositions(P,len(s)+1):
                w = []
                for k,d in zip(gap,s):
                    w.extend((1,0)*k)
                    w.append(d)
                w.extend((1,0)*gap[-1])
                w = tuple(w)
                if pairs(w) != P:
                    continue   # canonical tokenization; all actual pairs retained
                if runs_excess(w,0)>C0 or runs_excess(w,1)>C1:
                    continue
                if min(A0//run_product(w,0),A1//run_product(w,1))<=T:
                    continue
                yield w


def large_words(c,L):
    """Direct normalized recursion, not a literal small-history enumeration."""
    from timing_classes115 import normalize, moves
    def go(c,L):
        c = normalize(c)
        if not L:
            if not any(c):
                yield ()
            return
        for d,j,u in moves(c):
            if d >= 2:
                for v in go(u,L-1):
                    yield (d,)+v
    return set(go(c,L))


def counterexample(t,r,L,e):
    """Return an exact witness, or None after exhausting the complete search."""
    for c in cover_state_candidates(t,r,L,e):
        for v in large_words(c,L):
            for w in high_words(c,v):
                p = sum(c)-e
                f = count(c,w)
                if f > factorial((p+1)//2):
                    return c,w,f
    return None


def check():
    # Independent literal histories test compression, reconstruction, run caps,
    # and inclusion of all words exceeding several nontrivial thresholds.
    cases = 0
    histories = 0
    tested = 0
    thresholds = 0
    state_groups = {}
    for n in range(6):
        for c in product(range(3),repeat=n):
            cp = compact(c)
            W = Counter(literal_words(c))
            Wp = Counter(literal_words(cp))
            assert W==Wp,(c,cp,W,Wp)
            q = carries(cp)
            e = q[len(cp)-1]
            t,r = cp.count(2),cp.count(1)
            assert reconstruct(adjusted(cp),{i for i,a in enumerate(cp) if a==1},t,e)==cp
            cases += 1
            histories += sum(W.values())
            by_v = {}
            for w,f in W.items():
                v = tuple(d for d in w if d>=2)
                by_v.setdefault(v,{})[w] = f
                state_groups.setdefault((t,r,len(v),e),set()).add(cp)
            for v,Wv in by_v.items():
                z,o,A0,A1 = caps(cp,v)
                assert min(A0,A1)>0
                for w,f in Wv.items():
                    assert f*run_product(w,0)<=A0
                    assert f*run_product(w,1)<=A1
                    assert f*2**runs_excess(w,0)<=A0
                    assert f*2**runs_excess(w,1)<=A1
                    tested += 1
                Tlist={0,1,max(Wv.values())//2,max(Wv.values()),factorial((sum(cp)-e+1)//2)}
                for T in Tlist:
                    G = list(high_words(cp,v,T))
                    assert len(G)==len(set(G)),(cp,v,T)
                    assert {w for w,f in Wv.items() if f>T}<=set(G),(cp,v,T,Wv,G)
                    thresholds += 1
    # Test the constructive state enumeration against every observed group,
    # including mixed initial singletons, with intentionally small t,r,L.
    groups=0
    for (t,r,L,e),C in state_groups.items():
        if 2*t+r>7 or L>3:
            continue
        G=set(cover_state_candidates(t,r,L,e))
        assert C<=G,((t,r,L,e),C-G)
        groups+=1
    print('PASS compact states',cases,'histories',histories,'word caps',tested,
          'threshold completeness',thresholds,'cover state groups',groups)

if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--check',action='store_true')
    p.add_argument('--search',nargs=4,type=int,metavar=('T','R','L','E'))
    a=p.parse_args()
    if a.check: check()
    if a.search: print(counterexample(*a.search))
