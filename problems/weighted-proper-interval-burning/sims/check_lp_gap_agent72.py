#!/usr/bin/env python3
"""Exact diagnostics for the alternating-band path LP gap.

No numerical LP solver is used. Fractional feasibility is checked after
multiplication by 2, the explicit integer schedules by literal path balls,
and small-parameter optima by independent reverse active-mask DP.
"""
from collections import Counter
from random import Random


def params(J, R):
    assert J >= 1 and R >= 2 and R % 2 == 0
    T = J * R
    return T, T + 1, 2 * T + 1, 4 * T + 1


def weights(J, R):
    T, K, B, N = params(J, R)
    w = [N] * N
    for p in range(T):
        j = p // R
        lo = K + j * R
        hi = lo + R // 2
        w[4*p + 1], w[4*p + 3] = (lo, hi) if j % 2 == 0 else (hi, lo)
    return w


def gap(J, R):
    return min((J + 1) // 4, (R + 1) // 3)


def demand_hist(J, R, phase):
    # All selected connector triples are disjoint, with one endpoint singleton.
    T, K, B, N = params(J, R)
    w = weights(J, R)
    h = Counter({0: K})
    for i in range(phase, 2*T, 2):
        h[w[2*i+1]] += 1
    assert sum(h.values()) == B
    return h


def verify_fractional(J, R):
    T, K, B, N = params(J, R)
    h = demand_hist(J, R, 0) + demand_hist(J, R, 1)
    assert sum(h.values()) == 2*B
    load = sum(h.values())
    for r in range(B):
        assert load <= 2*(B-r), (J, R, r, load)
        load -= h[r]
    assert load == 0


def active_mask(J, R, C):
    T, K, B, N = params(J, R)
    if (J+1)//4 <= C:
        # Every pair activates its low connector. Repair distinct 00 boundaries.
        a = [int((i % 2) == ((i//2)//R % 2)) for i in range(2*T)]
        z = sum(x == y == 1 for x, y in zip(a, a[1:]))
        q = max(0, z-C)
        bad = [i for i in range(1, 2*T) if a[i-1] == a[i] == 0]
        assert len(bad) >= q and q <= C
        for i in bad[:q]:
            a[i] = 1
        return a
    assert (R+1)//3 <= C
    g = max(0, R//2-C)
    if 3*C >= R:
        a = [int(i%2 == 0) for i in range(2*T)]
    else:
        # Critical case R=3C+1: no unhit endpoint before omissions.
        assert R == 3*C+1 and C % 2 == 1 and J >= 2
        a = [int(i%2 == (0 if i < 2*R else 1)) for i in range(2*T)]
        a[2*R-1] = 1
    last = [i for i in range(2*(T-R), 2*T) if a[i]]
    assert len(last) >= g
    for i in last[:g]:
        a[i] = 0
    return a


def verify_integer(J, R):
    T, K, B, N = params(J, R)
    C = gap(J, R)
    H = B+C
    w = weights(J, R)
    a = active_mask(J, R, C)
    padded = [0] + a + [0]
    unhit = [i for i in range(2*T+1) if padded[i] == padded[i+1] == 0]
    # A connector's demand is its weight if active, otherwise zero.
    demands = [(w[2*i+1] if a[i] else 0, 2*i+1) for i in range(2*T)]
    demands += [(0, 2*i) for i in unhit]
    demands.sort(reverse=True)
    assert len(demands) <= H < N
    covered = set()
    for k, (d, v) in enumerate(demands):
        r = H-1-k
        assert d <= r, (J, R, C, d, r)
        # Compute literal departure-weight ball, without using mask coverage.
        covered.add(v)
        rem = r
        for u in range(v-1, -1, -1):
            rem -= w[u+1]
            if rem < 0: break
            covered.add(u)
        rem = r
        for u in range(v+1, N):
            rem -= w[u-1]
            if rem < 0: break
            covered.add(u)
    assert len(covered) == N, (J, R, C, len(covered), N)


def exact_dp(J, R, C):
    """Independent exact reverse DP, tracking all suffix radius inequalities.

    State (A,P,b) at a block boundary records actual active connectors in
    the processed suffix, unhit markers strictly to its right (including
    right endpoint), and leftmost connector activation. Scan the next block
    right-to-left with an added count of its active high connectors.
    """
    T, K, B, N = params(J, R)
    if B+C >= N:
        return True
    states = {(0, 0, 0)}  # fictitious right connector is inactive
    for j in range(J-1, -1, -1):
        high_limit = (J-j)*R - R//2 + C
        low_limit = (J-j)*R + C
        states4 = {(A, P, b, A) for A, P, b in states}
        # fourth coordinate = previous suffix A + high actives in new block
        for i in range(2*R-1, -1, -1):
            is_high = (i%2 != j%2)
            nxt = set()
            for A, P, b, high in states4:
                for a in (0, 1):
                    Ap = A+a
                    Pp = P+(a == b == 0)
                    hp = high + (a if is_high else 0)
                    if Ap <= low_limit and Pp <= C+1 and hp <= high_limit:
                        nxt.add((Ap,Pp,a,hp))
            states4 = nxt
            if not states4:
                return False
        states = {(A,P,b) for A,P,b,_ in states4}
    return any(P+(b==0) <= C+1 for A,P,b in states)


def main():
    tests = 0
    for J in range(1, 21):
        for R in range(2, 22, 2):
            verify_fractional(J, R)
            verify_integer(J, R)
            c = gap(J, R)
            assert exact_dp(J,R,c), (J,R,c)
            if c:
                assert not exact_dp(J,R,c-1), (J,R,c-1)
            tests += 1
    rng = Random(720406)
    large = [(4*g-1, 2*((3*g)//2)) for g in range(1, 101)]
    large += [(rng.randrange(1,81),2*rng.randrange(1,81)) for _ in range(100)]
    for J,R in large:
        verify_fractional(J,R)
        verify_integer(J,R)
    print(f"PASS {tests} exact optimum DP comparisons; {len(large)} larger explicit fractional/integer schedules")
    print("All arithmetic integral; no floating LP or numerical approximation.")

if __name__ == '__main__':
    main()
