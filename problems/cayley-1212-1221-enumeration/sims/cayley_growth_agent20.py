"""Finite diagnostics for the analytic 1212/1221 growth proof (not its proof)."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb, factorial


def avoiding(w, p):
    # Literal subsequence test specialized only to the pattern's equality/order.
    from itertools import combinations
    return not any((a == c and b == d and a < b) if p == '1212' else
                   (a == d and b == c and a < b)
                   for a, b, c, d in combinations(w, 4))


def words(multiplicities):
    if not any(multiplicities):
        yield ()
    else:
        for a, c in enumerate(multiplicities):
            if c:
                m = list(multiplicities)
                m[a] -= 1
                for tail in words(tuple(m)):
                    yield (a,) + tail


def packed(n):
    for k in range(1, n+1):
        for w in product(range(k), repeat=n):
            if len(set(w)) == k:
                yield w
    if n == 0:
        yield ()


def core_counts(nmax, p):
    full, prim, core = Counter(), Counter(), Counter()
    for n in range(nmax+1):
        for w in packed(n):
            if not avoiding(w, p):
                continue
            k = len(set(w))
            full[n,k] += 1
            a = sum(x == y for x,y in zip(w,w[1:]))
            if not a:
                prim[n,k] += 1
            if all(v >= 2 for v in Counter(w).values()):
                core[n,k,a] += 1
    rec, recprim = Counter(), Counter()
    for (ell,r,a), count in core.items():
        for s in range(nmax-ell+1):
            n,k = ell+s,r+s
            lab = comb(k,r)*factorial(s)
            rec[n,k] += count*lab*comb(n,ell)
            if s >= a:
                recprim[n,k] += count*lab*comb(n-a,ell)
    assert full == rec and prim == recprim
    return [sum(full[n,k] for k in range(n+1)) for n in range(nmax+1)]


def double_counts(rmax):
    out = defaultdict(list)
    for r in range(1,rmax+1):
        full = Counter()
        for w in words((2,)*r):
            for p in ('1212','1221'):
                full[p] += avoiding(w,p)
        weak = 0
        for L in permutations(range(r)):
            for R in permutations(range(r)):
                left = {a:i for i,a in enumerate(L)}
                right = {a:i for i,a in enumerate(R)}
                anti = not any(left[a] < left[b] and right[a] < right[b]
                               for a in range(r) for b in range(a+1,r))
                invL = {(a,b) for a in range(r) for b in range(a+1,r) if left[a]>left[b]}
                inv_revR = {(a,b) for a in range(r) for b in range(a+1,r) if right[a]<right[b]}
                assert anti == (inv_revR <= invL)
                assert avoiding(L+R,'1212') == anti
                assert avoiding(L+R[::-1],'1221') == anti
                weak += anti
        for p in ('1212','1221'):
            assert full[p] >= weak
            out[p].append(full[p])
        out['weak'].append(weak)
    return dict(out)


def boundary_ideals(b):
    # Every weak order ideal in [b]^3 represented by nonincreasing heights.
    grids = [row for row in product(range(b+1),repeat=b)
             if all(x>=y for x,y in zip(row,row[1:]))]
    def extend(rows):
        if len(rows) == b:
            yield rows
            return
        for row in grids:
            if not rows or all(x>=y for x,y in zip(rows[-1],row)):
                yield from extend(rows+[row])
    count=0
    for rows in extend([]):
        D={(i,j,k) for i in range(b) for j in range(b) for k in range(rows[i][j])}
        S={x for x in D if tuple(t+1 for t in x) not in D}
        assert len(S) <= (2*b-1)**2
        assert len({(i-j,i-k) for i,j,k in S}) == len(S)
        count+=1
    assert count <= 4**(b*b)
    return count


if __name__ == '__main__':
    print('double-word counts:',double_counts(5))
    for p in ('1212','1221'):
        print(p,'singleton-core transforms:',core_counts(7,p))
    print('grid order ideals:',[boundary_ideals(b) for b in range(1,5)])
    print('PASS: literal patterns, weak-order equivalence, singleton transforms, grid-boundary diagnostics')
