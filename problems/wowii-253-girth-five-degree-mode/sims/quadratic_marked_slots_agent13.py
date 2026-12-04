"""Exact arithmetic companions for quadratic marked-slot inequalities.

No finite scan is used as the proof of the balanced-star theorem.
Caps are indexed by j=1,...,B and include 0 at index 0.
"""
import random


def marginal(k, j, m):
    return j - 1 + 2 * (k - 2) * (m - 1)


def slot_minimum(k, t, caps, demand):
    """Exact optimum in the relaxed independent-slot problem, or None."""
    vals = sorted(marginal(k, j, m) for j in range(1, len(caps))
                  for m in range(1, caps[j] + 1))
    h = t - 1
    if demand > h * len(vals):
        return None
    u, r = divmod(demand, h)
    return h * sum(vals[:u]) + (r * vals[u] if r else 0)


def slot_dual(k, t, caps, demand, lam, blocker_caps=()):
    """Lower bound with mandatory distinct vertices unavailable to marks.

    Each blocker has positive degree at most its supplied cap <= B.
    Caller must establish the graph-theoretic hypotheses in the proof.
    """
    B = len(caps) - 1
    assert k >= 3 and t >= 2 and demand >= 0 and lam >= 0
    assert caps[0] == 0 and all(0 <= caps[j] <= j for j in range(1, B + 1))
    phi = [0] + [sum(max(0, lam - marginal(k, j, m))
                    for m in range(1, caps[j] + 1)) for j in range(1, B + 1)]
    assert all(1 <= c <= B for c in blocker_caps)
    return lam * demand - (t - 1) * sum(phi) + sum(min(phi[1:c+1]) for c in blocker_caps)


def reference(k, b):
    B = k - b
    assert 1 <= b <= B
    A = B * (B - 1) // 2 + 2 * (k - 2) * (b - 1) + b * (b - 1) // 2
    return A, 2 * (k - 2) + b


def diff4(p, x, ell, t, gain=0):
    k = 4*p + x + 4
    A, lam = reference(k, p + 3)
    return (t-1)*A + lam*(7-2*ell) - (k-1)*(t*(k-p-1)-gain)


def main():
    rng = random.Random(25313)
    tests = 0
    for _ in range(400):
        k = rng.randrange(3, 10); t = rng.randrange(2, 5)
        B = rng.randrange(1, k)
        caps = [0] + [rng.randrange(min(j, 3)+1) for j in range(1, B+1)]
        # Independent exact dynamic program, not the marginal sorting method.
        dp = {0: 0}
        for j in range(1, B+1):
            for _ in range(t-1):
                nd = {}
                for d, v in dp.items():
                    for m in range(caps[j]+1):
                        u = d+m
                        cost = v+m*(j-1)+(k-2)*m*(m-1)
                        nd[u] = min(nd.get(u, 10**30), cost)
                dp = nd
        for d, val in dp.items():
            assert slot_minimum(k,t,caps,d) == val
            assert slot_dual(k,t,caps,d,rng.randrange(10*k)) <= val
            tests += 1
    # Verify the exact displayed polynomials and the balanced theorem's arithmetic.
    for p in range(2, 101):
        k = 4*p+4
        for ell in range(7):
            t = 2*p+8
            gain = ell*max(0,5-p)
            actual = diff4(p,0,ell,t,gain)
            formula = 2*p**3+p*p+67*p+54-2*ell*(9*p+7)+(k-1)*gain
            assert actual == formula and actual > 0
            assert diff4(p,0,ell,k,gain) >= actual
        for x in range(p//4+1):
            t = 2*p+8
            actual = diff4(p,x,6,t)
            formula2 = 4*p**3-8*p*p*x+2*p*p-2*p*x*x-48*p*x-82*p-9*x*x-53*x-60
            assert 2*actual == formula2
            if p >= 11:
                assert actual > 0 and diff4(p,x,6,4*p+x+4) >= actual
    print('PASS: %d relaxed-slot DP/dual states; balanced and near-balanced polynomial identities' % tests)


if __name__ == '__main__':
    main()
