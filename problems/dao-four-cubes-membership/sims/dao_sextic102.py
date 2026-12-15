"""Finite valuation/degree checks supporting the sextic theorem (not its proof)."""
from itertools import product

PARTITIONS = (((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2)))


def choices(w, partition, cap):
    """Possible orders of a pair sum; retain the maximum in each 0,1,>=2 bin."""
    def orders(pair):
        x, y = sorted(w[i] for i in pair)
        return set(range(x, cap + 1)) if x == y else {x}
    common = orders(partition[0]) & orders(partition[1])
    return sorted((common & {0, 1}) | ({max(common)} if common and max(common) >= 2 else set()))


def audit():
    profiles = states = 0
    max_excess = -100
    for c in range(1, 7):
        for a in product(range(6 // c + 1), repeat=4):
            active = [i for i in range(4) if a[i]]
            if len(active) > 2:
                continue
            for ell in product(range(3 // c + 1), repeat=4):
                if min(ell) != 0:
                    continue
                v = [3*a[i] + ell[i] for i in range(4)]
                if max(v) == 0:
                    continue  # external prime: not in this penalty
                k = min(v)
                w = [x-k for x in v]
                if w.count(0) < 2:
                    continue  # sum zero requires two minima
                if len(active) == 2 and (k == 0 or all(w[i] > 0 for i in active)):
                    continue  # excluded by the complementary ratio on the common curve
                if k and not active:
                    continue  # primitive coefficient tuple
                V = sum(max(2*a[i]-k, 0) for i in active)
                cap = (21-k*c)//c
                possibilities = [choices(w, part, cap) for part in PARTITIONS]
                profiles += 1
                for p in product(*possibilities):
                    sigma = p.count(1)
                    overlap = min(V, sum(max(x-1, 0) for x in p))
                    excess = 3*(k+sigma+2*overlap)-4*sum(ell)
                    assert excess <= 0, (c,a,ell,w,p,excess)
                    max_excess = max(max_excess, excess)
                    states += 1
    assert states > 1000 and max_excess == 0
    print(f"valuation profiles={profiles}, compressed pair-sum states={states}, max excess={max_excess}")
    for d in range(5):
        assert 8*(5-d) > (6-d)**2
    for h in range(3):
        s = 7-h
        for t in range(5-2*h):
            for d in range(1, 30):
                if (s+3)*d <= 2*t*d+2:
                    assert (h,t,s,d) == (0,4,7,1)
        M = 49 if h == 0 else 0
        assert 9*s > 3*(s-3)+M
    print("degree, concurrency, and Fermat-line count checks passed")


if __name__ == "__main__":
    audit()
