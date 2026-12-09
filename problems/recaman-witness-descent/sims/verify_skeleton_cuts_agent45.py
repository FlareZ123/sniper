#!/usr/bin/env python3
"""Exact chronological obstruction verifier; Python 3 standard library only."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, prod
import sys


def paths(ds):
    n = len(ds)
    us, ds = [d+1 for d in ds], list(ds)
    v = [0]
    L = 1 + sum(2*d+1 for d in ds)
    def go(x):
        if len(v) == L:
            if x == n:
                yield tuple(v)
            return
        if x < n and us[x]:
            us[x] -= 1; v.append(x+1)
            yield from go(x+1)
            v.pop(); us[x] += 1
        if x and ds[x-1]:
            ds[x-1] -= 1; v.append(x-1)
            yield from go(x-1)
            v.pop(); ds[x-1] += 1
    yield from go(0)


def feasible_cone(rows, n):
    """Solve Ax=b,x>=0 exactly; verify primal or Farkas certificate."""
    if not rows:
        return True
    m = len(rows); N = n+m
    A, b = [], []
    for a, rhs in rows.items():
        sign = 1 if rhs >= 0 else -1
        A.append([Q(sign*x) for x in a]); b.append(Q(sign*rhs))
    T = [A[i] + [Q(j == i) for j in range(m)] + [b[i]] for i in range(m)]
    basic = list(range(n, N))
    rc = [Q(0)]*n + [Q(-1)]*m
    z = Q(0)
    for row in T:
        z -= row[-1]
        for j in range(N):
            rc[j] += row[j]
    while True:
        ent = next((j for j in range(N) if rc[j] > 0), None)
        if ent is None:
            assert all(row[-1] >= 0 for row in T)
            assert all(rc[j] == 0 for j in basic)
            assert z == -sum(T[i][-1] for i,j in enumerate(basic) if j >= n)
            if z == 0:
                x = [Q(0)]*n
                for i,j in enumerate(basic):
                    if j < n:
                        x[j] = T[i][-1]
                assert all(t >= 0 for t in x)
                assert all(sum(a[j]*x[j] for j in range(n)) == rhs for a,rhs in zip(A,b))
                return True
            # c_art=-1, art columns form I; rc_art=-1-y_i.
            y = [-1-rc[n+i] for i in range(m)]
            assert sum(y[i]*b[i] for i in range(m)) < 0
            assert all(sum(y[i]*A[i][j] for i in range(m)) >= 0 for j in range(n))
            return False
        choices = [(row[-1]/row[ent],basic[i],i) for i,row in enumerate(T) if row[ent] > 0]
        assert choices
        _,_,leave = min(choices)  # Bland rule among ratio ties
        pivot = T[leave][ent]; row = [x/pivot for x in T[leave]]
        T[leave] = row; basic[leave] = ent
        for i in range(m):
            if i != leave and T[i][ent]:
                v = T[i][ent]; T[i] = [x-v*y for x,y in zip(T[i],row)]
        v = rc[ent]; rc = [x-v*y for x,y in zip(rc,row[:-1])]; z += v*row[-1]


def feasible(v, ws):
    n = max(v); F = [0]
    for x in v:
        F.append(F[-1]+x)
    gaps = [j for j in range(1,len(v)-1) if v[j] in (0,n)]
    starts = [[] for _ in range(n+1)]
    opts = [[] for _ in range(n)]
    for t,q in enumerate(v[:-1]):
        if q >= 2 and v[t+1] == q+1:
            cand = set(); r = q-1
            for s in starts[r]:
                val = F[t]-F[s]-r*(t-s); row = []
                for g in gaps:
                    if s <= g < t:
                        row += [-2*r-1,-1] if v[g] == 0 else [2*(n-r)+1,1]
                    else:
                        row += [0,0]
                rhs = -1-val
                if rhs > 0 and not any(a > 0 for a in row):
                    continue
                if rhs < 0 and not any(a < 0 for a in row):
                    continue
                cand.add((tuple(row),rhs))
            opts[q].append(tuple(sorted(cand)))
        starts[q].append(t)
    choices = []
    for q in range(2,n):
        possible = [x for x in opts[q] if x]
        if len(possible) < ws[q]:
            return False
        choices.append(combinations(possible,ws[q]))
    k = 2*len(gaps)
    for select in product(*choices):
        eqchoices = sum((list(x) for x in select),[])
        eqchoices.sort(key=len)
        rows = {}
        def go(i):
            if i == len(eqchoices):
                return feasible_cone(rows,k)
            for row,rhs in eqchoices[i]:
                if row in rows:
                    if rows[row] == rhs and go(i+1):
                        return True
                elif not any(row):
                    if rhs == 0 and go(i+1):
                        return True
                else:
                    rows[row] = rhs
                    if go(i+1):
                        return True
                    del rows[row]
            return False
        if go(0):
            return True
    return False


def main(path):
    total = count = 0
    for line in open(path):
        if not line.strip():
            continue
        L,*z = map(int,line.split())
        assert len(z) == 2*L and L >= 3
        ds,ws = z[:L],z[L:]
        assert ws[:2] == [0,0]
        assert all(d >= 0 and 0 <= w <= d+1 for d,w in zip(ds,ws))
        n = 0
        for v in paths(ds):
            n += 1
            assert not feasible(v,ws), (ds,ws,v)
        assert n == prod(comb(a+b,a) for a,b in zip(ds,ds[1:]))
        print('IMPOSSIBLE',ds,ws,'skeletons',n,flush=True)
        total += n; count += 1
    print('PASS',count,'cuts;',total,'exact skeletons')

if __name__ == '__main__':
    main(sys.argv[1])
