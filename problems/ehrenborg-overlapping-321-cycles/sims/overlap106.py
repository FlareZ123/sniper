"""Independent diagonal enumeration via observable boards, and neutral formula."""
from itertools import combinations
from math import comb
from functools import lru_cache

@lru_cache(None)
def av321(n):
    if n == 0:
        return ((),)
    out = []
    for p in av321(n - 1):
        for k in range(n):
            if any(p[i] > p[i+1] for i in range(k, n-2)):
                continue
            out.append(p[:k] + (n-1,) + p[k:])
    return tuple(out)


def diagonal_boards(d):
    """Literal shuffles, tested on actual decreasing triples then quotiented."""
    total = neutral = 0
    for p in av321(d):
        tau = tuple(p.index(r) for r in range(d))
        obs = tuple((s,r) for s in range(d) for r in range(d) if tau[s] >= tau[r])
        seen = set()
        for old_places in combinations(range(2*d), d):
            old = old_places
            old_set = set(old)
            new = tuple(j for j in range(2*d) if j not in old_set)
            perm = tuple(old[p[i]] for i in range(d)) + tuple(new[p[i]] for i in range(d))
            if any(perm[i] > perm[j] > perm[k] for i in range(d)
                   for k in range(d, i+d+1) for j in range(i+1, k)):
                continue
            board = sum((old[s] < new[r]) << j for j,(s,r) in enumerate(obs))
            if board in seen:
                continue
            seen.add(board)
            z = [0]*d
            for j,(s,r) in enumerate(obs):
                if (board >> j) & 1:
                    z[r] = max(z[r], s+1)
            for i in range(1,d):
                z[i] = max(z[i],z[i-1])
            assert all((s < z[r]) == bool((board >> j)&1) for j,(s,r) in enumerate(obs))
            assert all(z[r] <= (z[r-1] if r else 0) or tau[z[r]-1] >= tau[r]
                       for r in range(d))
            incident = set()
            for i in range(d):
                for j in range(i+1,i+d+1):
                    if perm[i] > perm[j]:
                        incident.update((i,j%d))
            neutral += len(incident) < d
        total += len(seen)
    return total,neutral


def neutral_formula(d):
    return sum((-1)**j * comb(2*d-2-j,d-1-j) for j in range(d))


def neutral_by_marked_blocks(d):
    b = []
    for n in range(d):
        b.append(sum(not any(all(p[j]<p[i] for j in range(i)) and
                             all(p[j]>p[i] for j in range(i+1,n))
                             for i in range(n)) for p in av321(n)))
    ans = 0
    poly = [1]+[0]*d
    for k in range(1,d+1):
        poly = [sum(poly[i-j]*b[j] for j in range(min(i,len(b)-1)+1))
                for i in range(d+1)]
        numerator = d*poly[d-k]
        assert numerator % k == 0
        ans += numerator//k
    return ans

if __name__ == '__main__':
    diag = [2,9,40,173,726,2980]
    for d,expected in enumerate(diag,1):
        w,neutral = diagonal_boards(d)
        formula = neutral_formula(d)
        assert w == expected and neutral == formula == neutral_by_marked_blocks(d), (d,w,neutral,formula)
        print(f'd={d}: W(d,d)={w}, neutral={neutral}',flush=True)
    for d in range(7,12):
        neutral = neutral_formula(d)
        assert neutral == neutral_by_marked_blocks(d)
        print(f'd={d}: neutral={neutral} (marked-block check)',flush=True)
