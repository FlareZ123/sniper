"""Exact enumeration of the connected ordinary-domination packing family."""
import itertools as it
import math
from collections import defaultdict

def allocations(vals, counts):
    if len(counts) == 1:
        yield (tuple(vals),)
        return
    for a in it.combinations(vals, counts[0]):
        aset = set(a)
        for b in allocations([v for v in vals if v not in aset], counts[1:]):
            yield (a,) + b

def gaps(totals):
    positions, witnesses, c = [], [], 0
    for i, t in enumerate(totals):
        positions.append(tuple(range(c, c+t)))
        c += t
        if i+1 < len(totals):
            witnesses.append(c)
            c += 1
    return positions, witnesses

def group_alloc(groups, gaplist, masses):
    choices = []
    for group, cells in sorted(groups.items()):
        choices.append([dict(zip(cells, a)) for a in
                        allocations(gaplist[group], [masses[c] for c in cells])])
    for comb in it.product(*choices):
        yield {c: v for d in comb for c, v in d.items()}

def masks(p):
    n = len(p)
    closed = [1 << i for i in range(n)]
    for i in range(n):
        for j in range(i+1, n):
            if p[i] > p[j]:
                closed[i] |= 1 << j
                closed[j] |= 1 << i
    return closed

def connected(p):
    largest = 0
    for i, v in enumerate(p[:-1], 1):
        largest = max(largest, v)
        if largest == i-1:
            return False
    return True

def choose(n, r):
    return math.comb(n,r) if 0 <= r <= n else 0

def test(k, n, j=2):
    assert 2 <= j <= k-2
    S = n-2*k+2
    if S < 2:
        return (0,0)
    # Cells 1..k; cell k+1 is the central diagonal.
    cells = {i: (i, i-1) if (i-j)%2 == 0 else (i-1, i)
             for i in range(1,k+1)}
    cells[k+1] = (j,j)
    rg, cg = defaultdict(list), defaultdict(list)
    for c, (a,b) in cells.items():
        rg[a].append(c)
        cg[b].append(c)
    tail, exact, seen = 0, 0, set()
    for u in range(1,S):
        for v in range(1,S-u+1):
            masses = {i: 1 for i in range(1,k+1)}
            masses.update({j:u, j+1:v, k+1:S-u-v})
            rt = [sum(masses[c] for c in rg[a]) for a in range(k+1)]
            ct = [sum(masses[c] for c in cg[a]) for a in range(k+1)]
            rp, wp = gaps(rt)
            cp, wc = gaps(ct)
            # Ignore groups with no cells; each nonempty group has positive
            # or zero mass assigned exactly.
            ra = list(group_alloc({a:c for a,c in rg.items() if c}, rp, masses))
            ca = list(group_alloc({a:c for a,c in cg.items() if c}, cp, masses))
            raw = math.prod(math.factorial(m) for m in masses.values())
            assert len(ra)*len(ca)*raw == 2**(k-4)*(u+1)*(v+1)*math.factorial(S)
            pair_tail, pair_exact = 0, 0
            for rows in ra:
                # For pairs sharing a row, existence of cross inversion iff
                # at least one later-label point precedes an earlier-label one.
                if any(cells[i][0] == cells[i+1][0] and
                       min(rows[i+1]) > max(rows[i]) for i in range(1,k)):
                    continue
                chosen = (min(rows[j+1]) == min(rp[j]) and
                          max(rows[j]) == max(rp[j]))
                for cols in ca:
                    if any(cells[i][1] == cells[i+1][1] and
                           max(cols[i]) < min(cols[i+1]) for i in range(1,k)):
                        continue
                    for orders in it.product(*(it.permutations(cols[c]) for c in cells)):
                        p = [-1]*n
                        for a,b in zip(wp,wc):
                            p[a] = b
                        for c,order in zip(cells,orders):
                            for a,b in zip(rows[c],order):
                                p[a] = b
                        assert tuple(p) not in seen
                        seen.add(tuple(p))
                        assert connected(p)
                        N = masks(p)
                        assert all(not N[a]&N[b] for a,b in it.combinations(wp,2))
                        pair_tail += 1
                        if chosen:
                            centers = [rows[i][0] for i in range(1,k+1)
                                       if i not in (j,j+1)]
                            centers += [min(rows[j+1]), max(rows[j])]
                            dominated = 0
                            for a in centers:
                                dominated |= N[a]
                            assert dominated == (1<<n)-1
                            pair_exact += 1
            expect = math.factorial(S)*u*v
            assert pair_tail == expect-expect//math.comb(u+v,u)
            assert pair_exact == math.factorial(S-2)*u*u*v*v
            tail += pair_tail
            exact += pair_exact
    assert exact == math.factorial(S-2)*(choose(S+4,6)+2*choose(S+3,6)+choose(S+2,6))
    return tail, exact

if __name__ == "__main__":
    for k,j in [(4,2),(5,2),(5,3),(6,2),(6,3),(6,4)]:
        for n in range(2*k,2*k+4):
            print(k,j,n,*test(k,n,j))
