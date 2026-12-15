#!/usr/bin/env python3
"""Exact enclosure of b_1 of the unique infinite strip solution.
All arithmetic is integer. The analytic proof establishes the fixed
point and its enclosing box; each interval update is justified by
the decreasing scalar stationarity function and antitone neighbors.
No truncation condition is imposed at the right boundary.
"""
D = 30_000_000_000
N = 30
SWEEPS = 16
MIN, MAX = D // 10, D // 3

def numerator(b, neighbors):
    gaps = [D - b - x for x in neighbors]
    assert 0 < b < D and min(gaps) > 0
    d = b * (D - b)
    if len(gaps) == 1:
        return (D - 2*b)*gaps[0] - d
    assert len(gaps) == 2
    g, h = gaps
    return (D - 2*b)*g*h - d*(g+h)

def root_bracket(neighbors):
    l, h = MIN, MAX
    assert numerator(l, neighbors) > 0
    assert numerator(h, neighbors) < 0
    while h-l > 1:
        m = (l+h)//2
        f = numerator(m, neighbors)
        if f == 0:
            return m, m
        if f > 0:
            l = m
        else:
            h = m
    assert numerator(l, neighbors) >= 0
    assert numerator(h, neighbors) <= 0
    return l, h

def certify():
    lo, hi = [MIN]*(N+1), [MAX]*(N+1)
    for _ in range(SWEEPS):
        nl, nh = [], []
        for i in range(N+1):
            # Unknown coordinate N+1 is always allowed the full input box.
            # Using a fixed endpoint value instead would not be a certificate.
            if i == 0:
                low_neighbors, high_neighbors = [lo[1]], [hi[1]]
            else:
                low_neighbors = [lo[i-1], lo[i+1] if i<N else MIN]
                high_neighbors = [hi[i-1], hi[i+1] if i<N else MAX]
            lower = root_bracket(high_neighbors)[0]
            upper = root_bracket(low_neighbors)[1]
            nl.append(max(lo[i], lower))
            nh.append(min(hi[i], upper))
            assert nl[-1] <= nh[-1]
        lo, hi = nl, nh
    L, U = lo[1], hi[1]
    assert (L, U) == (6065501246, 6065501247)
    # Exact bounds for R*=(1-b1)/b1:
    lower_margin = D*1_000_000 - U*(1_000_000+3_946_005)
    upper_margin = L*(1_000_000+3_946_006) - D*1_000_000
    assert lower_margin > 0 and upper_margin > 0
    print(f"PASS: b1 in [{L}/{D},{U}/{D}] by {SWEEPS} exact interval sweeps")
    print(f"PASS: 3.946005 < R* < 3.946006; integer margins {lower_margin}, {upper_margin}")

if __name__ == "__main__":
    certify()
