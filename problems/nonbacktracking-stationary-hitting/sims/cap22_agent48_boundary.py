"""Independent labelled K=2 profile census and exact nine-vertex shore repair.

The source directory argument must be the cap22_agent109 modules at the
pinned manuscript revision dcd5c6890da655660e0c3984af6f4dd100e1c547.
All acceptance arithmetic is exact Fraction; no topology enumeration of
the order-13 shore is needed.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(sys.argv[1]).resolve()))
from cap22_profiles109 import profiles, target3
from cut2_analytic109 import pair, special, terms

def hh(ds):
    """Independent Havel-Hakimi realization criterion."""
    ds = list(ds)
    while ds:
        ds.sort(reverse=True)
        a = ds.pop(0)
        if a < 0 or a > len(ds) or any(x < 0 for x in ds):
            return False
        if a == 0:
            return True
        ds = [x - int(i < a) for i, x in enumerate(ds)]
    return True

def key(bs, flags, b0):
    return b0, tuple(sorted(zip(bs, flags), reverse=True))

def independent_profiles(s, k, a):
    """Enumerate the two cut incidences as labelled unordered port slots.

    Root neighbors are independently enumerated as subsets; only after
    checking degrees are ordinary-vertex relabelings collapsed.
    """
    m = s - bool(k)
    out = set()
    # Removing a vertex leaves a nontrivial shore. If its smaller side
    # has order 8 it needs >=8 cut edges; if smaller than the selected
    # minimum shore it needs >=4; otherwise >=2 suffices.
    smaller = min(s - 1, 23 - s)
    lower = 8 if smaller == 8 else 4 if smaller < a else 2
    for ports in combinations_with_replacement(range(s), 2):
        c = Counter(ports)
        b0 = c[m] if k else 0
        if k and k - b0 <= 0:
            continue
        bs = tuple(c[i] for i in range(m))
        if any(2 + 8 - 2*b < lower for b in bs):
            continue
        if k and 2 + k - 2*b0 < lower:
            continue
        for ns in combinations(range(m), k - b0 if k else 0):
            ns = set(ns)
            flags = tuple(int(i in ns) for i in range(m))
            z = key(bs, flags, b0)
            if z in out:
                continue
            # Ordinary core degrees are 8-b_i-flag_i; its missing
            # degree sequence is m-1 minus the core degree.
            d = tuple(m-1-(8-b-r) for b,r in zip(bs,flags))
            if hh(d):
                out.add(z)
    return out

def skey(S):
    return key(S.bs, S.flags, S.b0)

def invert(M):
    n = len(M)
    X = [[F(x) for x in row] + [F(i == j) for j in range(n)]
         for i,row in enumerate(M)]
    for j in range(n):
        i = next(i for i in range(j,n) if X[i][j])
        X[i],X[j] = X[j],X[i]
        q = X[j][j]
        X[j] = [x/q for x in X[j]]
        for i in range(n):
            if i != j:
                q = X[i][j]
                X[i] = [x-q*y for x,y in zip(X[i],X[j])]
    return [row[n:] for row in X]

def exact_coeff(n, edges, ports):
    """Ground at the second port and reconstruct J0,R,C1,C2 directly."""
    L = [[0]*n for _ in range(n)]
    adj = [[] for _ in range(n)]
    for i,j in edges:
        L[i][i] += 1
        L[j][j] += 1
        L[i][j] -= 1
        L[j][i] -= 1
        adj[i].append(j)
        adj[j].append(i)
    p,q = ports
    ix = [i for i in range(n) if i != q]
    V = invert([[L[i][j] for j in ix] for i in ix])
    U = [[F(0)]*n for _ in range(n)]
    for i,v in enumerate(ix):
        for j,w in enumerate(ix):
            U[v][w] = V[i][j]
    t = [U[i][p] for i in range(n)]
    R = t[p]
    J = sum((U[v][v]-U[w][v])**2 for v in range(n) for w in adj[v])
    C1 = sum(t[v]*(U[v][v]-U[w][v])*(t[v]-t[w])
             for v in range(n) for w in adj[v])
    C2 = sum(t[v]**2*(sum((t[v]-t[w])**2 for w in adj[v])
                     +ports.count(v)) for v in range(n))
    return J,R,C1,C2

ROOTED9 = exact_coeff(9, list(combinations(range(8),2))+
                     [(8,i) for i in range(2,8)], (0,1))
FREE9 = exact_coeff(9, [e for e in combinations(range(9),2)
                       if e != (0,1)], (0,1))
assert ROOTED9 == (F(6029,5184), F(1,4), F(13,256), F(77,1024))
assert FREE9 == (F(212,189), F(2,7), F(3,49), F(34,343))

def exact9_pair(A,B):
    """Strengthened bound using exact size-9 transport coefficients.

    Retain the degree-only bounds on the opposite shore. Handle its
    degree-one bridge directly in the *unexpanded* symmetric identity,
    rather than using the earlier cancellation and 8x8 grid.
    """
    S,T = (A,B) if A.s == 9 else (B,A)
    assert S.s == 9 and T.s == 13
    J,r,c1,c2 = ROOTED9 if S.k else FREE9
    jt,lo,hi,neg,ell,bridge = terms(T)
    best = None
    for i in range(128):
        b = lo + (hi-lo)*F(i,128)
        bb = lo + (hi-lo)*F(i+1,128)
        c,cc = (b-1,bb-1) if bridge else (b,bb)
        def lower_c1(c,cc):
            z = ell*c/2 + (1-neg)*(c*c if neg <= 1 else cc*cc)/4
            return z + 1+c if bridge else z
        c1lo = c1 + lower_c1(c,cc)
        c2hi = (2+4*cc+3*cc*cc+cc**3 if bridge
                else bb*bb+bb**3)
        D,DD = 2+r+b,2+r+bb
        z = ((1+r)**2 + (1+bb)**2 + c2 + c2hi)/(D*D)
        z -= 2*c1lo/(DD if c1lo >= 0 else D)
        best = z if best is None else max(best,z)
    return J+jt+best

def main():
    pairs = 0
    boundary = 0
    min_old = None
    min_new = None
    for k,nr in product((2,4,6), range(9,14)):
        a = min(nr,22-nr)
        AA = profiles(nr,k,2,a)
        BB = profiles(22-nr,0,2,a)
        assert set(map(skey,AA)) == independent_profiles(nr,k,a), (k,nr,"A")
        assert set(map(skey,BB)) == independent_profiles(22-nr,0,a), (k,nr,"B")
        local_count = 0
        target = target3(k)/3
        for A,B in product(AA,BB):
            if len(A.ports) == len(B.ports) == 1:
                continue
            pairs += 1
            local_count += 1
            if a != 9:
                continue
            boundary += 1
            z = special(A,B)
            old = z[1] if z else pair(A,B)
            assert old <= target, (A.data(),B.data(),old-target)
            if z:
                new = old
            else:
                new = exact9_pair(A,B)
                # The exact-coefficient repair need not dominate every
                # unrelated coarse bound; retain the better one.
                assert new < target, (A.data(),B.data(),new-target)
            min_old = target-old if min_old is None else min(min_old,target-old)
            min_new = target-new if min_new is None else min(min_new,target-new)
            print("BOUNDARY",k,nr,A.data(),B.data(),
                  "special",None if z is None else z[0],
                  "old_margin",str(target-old),"exact9_margin",str(target-new),
                  flush=True)
        print("ROW", k,nr,len(AA),len(BB),local_count,flush=True)
    assert pairs == 126, pairs
    assert boundary > 0
    print("EXACT_COEFFICIENTS",ROOTED9,FREE9)
    print("PASS", "all_pairs",pairs,"boundary_pairs",boundary,
          "min_old",min_old,"min_exact9",min_new,flush=True)

if __name__ == "__main__":
    main()
