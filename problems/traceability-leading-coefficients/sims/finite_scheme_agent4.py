"""Finite-scheme normalization and rational packing checks for t-TA codes.
Proof is analytic; this is a small-instance diagnostic, not exhaustive over schemes.
A pattern has -1 in each nondistinguished coordinate.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from random import Random


def normalize(code, s, h):
    n = len(s)
    counts = [Counter(x[i] for x in code) for i in range(n)]
    singles = Counter()
    blocks = defaultdict(Counter)
    for x in code:
        p = tuple(x[i] if x[i] < s[i] else -1 for i in range(n))
        outside = [(i, x[i]) for i in range(n) if p[i] == -1 and counts[i][x[i]] > 1]
        assert len(outside) <= 1
        if outside:
            blocks[outside[0]][p] += 1
        else:
            singles[p] += 1
    block_types = Counter((i, tuple(sorted((p, min(h, m)) for p, m in pats.items())))
                          for (i, _), pats in blocks.items())
    return (tuple(sorted((p, min(h, m)) for p, m in singles.items())),
            tuple(sorted((i, pats, min(h, m)) for (i, pats), m in block_types.items())))


def realize(s, singles, blocks):
    """blocks = iterable of (i, tuple((pattern,multiplicity),... ), count)."""
    n = len(s)
    nxt = list(s)
    words = []
    def fresh(i):
        a = nxt[i]
        nxt[i] += 1
        return a
    def emit(p, k, fixed=None):
        for _ in range(k):
            words.append(tuple(p[i] if p[i] >= 0 else
                         fixed[1] if fixed is not None and i == fixed[0] else fresh(i)
                         for i in range(n)))
    for p, k in singles:
        emit(p, k)
    for i, pats, cnt in blocks:
        assert sum(k for p, k in pats) >= 2
        for _ in range(cnt):
            label = fresh(i)
            for p, k in pats:
                assert p[i] == -1
                emit(p, k, (i, label))
    assert len(set(words)) == len(words)
    return tuple(words), tuple(nxt)


def profiles(code, h):
    out = set()
    for k in range(2, min(h, len(code)) + 1):
        for words in permutations(code, k):
            cols = []
            for col in zip(*words):
                d = {}
                cols.append(tuple(d.setdefault(a, len(d)) for a in col))
            out.add(tuple(cols))
    return out


def is_ta(code, t):
    for k in range(1, min(t, len(code)-1) + 1):
        for ys in combinations(code, k):
            for z in product(*(set(col) for col in zip(*ys))):
                best = max(sum(a == b for a,b in zip(y,z)) for y in ys)
                if any(sum(a == b for a,b in zip(x,z)) >= best for x in code if x not in ys):
                    return False
    return True


def columns(s, singles, blocks, h):
    """Return (resource vector, word value) for each unbounded increment."""
    n = len(s)
    out = []
    for p, k in singles:
        if k == h:
            out.append((tuple(int(a == -1) for a in p), 1))
    for i, pats, cnt in blocks:
        if cnt == h:
            out.append((tuple(1 if j == i else sum(k for p,k in pats if p[j] == -1)
                              for j in range(n)), sum(k for p,k in pats)))
        for p,k in pats:
            if k == h:
                out.append((tuple(int(j != i and p[j] == -1) for j in range(n)), 1))
    assert all(any(a) for a,w in out)
    return out


def solve_square(a, b):
    k = len(b)
    m = [[F(x) for x in r] + [F(y)] for r,y in zip(a,b)]
    for j in range(k):
        p = next((p for p in range(j,k) if m[p][j]), None)
        if p is None: return None
        m[j], m[p] = m[p], m[j]
        d = m[j][j]
        m[j] = [x/d for x in m[j]]
        for p in range(k):
            if p != j:
                d = m[p][j]
                m[p] = [x-d*y for x,y in zip(m[p],m[j])]
    return [r[-1] for r in m]


def packing_value(cols, n):
    # Bounded LP: max sum w_j x_j subject to A x <= 1, x >= 0.
    # At a vertex at most n variables are nonzero; choose active resource rows.
    best = F(0)
    for k in range(1, min(n,len(cols))+1):
        for I in combinations(range(len(cols)), k):
            for J in combinations(range(n), k):
                x = solve_square([[cols[i][0][j] for i in I] for j in J], [1]*k)
                if x is None or min(x) < 0: continue
                if any(sum(cols[i][0][j]*v for i,v in zip(I,x)) > 1 for j in range(n)): continue
                best = max(best, sum(cols[i][1]*v for i,v in zip(I,x)))
    return best


def check_instance(s, singles, blocks, h):
    code, r = realize(s,singles,blocks)
    ss, bb = normalize(code,s,h)
    reduced, rr = realize(s,ss,bb)
    assert normalize(reduced,s,h) == (ss,bb)
    assert profiles(code,h) == profiles(reduced,h)
    return len(code), len(reduced)


def main():
    rng = Random(48517)
    cases = 0
    full = red = 0
    # Every test forces at least one of the three overflow kinds.
    for t in (2,3):
        h=t+1
        for trial in range(20):
            n=4
            s=(1,)*n
            p=(-1,)*n
            i=trial%n
            pj=tuple(0 if j==(i+1)%n else -1 for j in range(n))
            choice=trial%3
            if choice==0:
                singles=((pj,h+1+rng.randrange(2)),(p,1))
                blocks=((i,((p,2),),1),)
            elif choice==1:
                singles=((pj,1),)
                blocks=((i,((p,h+1+rng.randrange(2)),(pj,1)),1),)
            else:
                singles=((pj,1),)
                blocks=((i,((p,2),),h+1),)
            a,b=check_instance(s,singles,blocks,h)
            full+=a;red+=b;cases+=1
    # Test formula for known short-length construction; compare actual t-TA.
    lp_cases=0
    for t in range(2,7):
        h=t+1;n=t+1;s=(1,)*n
        single=tuple((tuple(0 if j==i else -1 for j in range(n)),h) for i in range(n))
        assert packing_value(columns(s,single,(),h),n)==F(n,n-1)
        # Append a common fixed coordinate.
        ext=tuple((p+(0,),m) for p,m in single)
        assert packing_value(columns(s+(1,),ext,(),h),n+1)==F(n,n-1)
        lp_cases+=2
    c,_=realize((0,0,0,0),(((-1,)*4,5),),())
    assert is_ta(c,3)
    c,_=realize((0,0,0,0),(),((0,(((-1,)*4,2),),3),))
    assert is_ta(c,3)
    # Literal descendant attack (all symbols distinguished).
    c,_=realize((2,2,2,2),(((0,0,0,0),1),((0,0,1,1),1),((1,1,0,0),1)),())
    assert not is_ta(c,3)
    print(f'PASS: {cases} full/reduced equality-profile tests ({full} -> {red} words total); {lp_cases} exact rational LP checks; 3 literal traceability checks.')

if __name__=='__main__': main()
