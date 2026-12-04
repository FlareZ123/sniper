#!/usr/bin/env python3
"""Integer arithmetic diagnostic for three-star profile exclusions.

This does not enumerate actual graphs or certify feasibility of a survivor.
The analytic proof does not depend on this script.
"""
from itertools import product


def bound(p, e, d, extra, t):
    """Return a rejection reason or None for a surviving aggregate profile."""
    assert 1 <= p and 0 <= e <= d and 0 <= extra <= 3
    k = 3*p + e + d + 3
    s = p + d
    beta = 2*p + e + d + 1
    if not 2*p+6 <= t <= k:
        return 'high-hub count'
    T = k-t
    loss = (d+1)*t-d-6+2*extra
    if loss < 0:
        return 'incidence slots'
    Pmin = (s+3)*(t-1)-loss-min(loss,t-1)
    Qmax = t*t//3-Pmin
    if Qmax < 0:
        return 'pair slots'
    # Extra cross-star edge when all or all but one hub are high.
    if extra and T == 0 and Qmax < 2*p+1:
        return 'cross-edge forbidden pairs'
    if extra and T == 1 and Qmax < p:
        return 'cross-edge forbidden pairs'
    # Markov + local degree capacity; all thresholds up to beta suffice.
    for ell in range(max(0,beta-3-T)+1):
        good = max(0,t-(2*Qmax)//(ell+1))
        J = min(beta,3+T+ell)
        slot_sum = J+max(0,min(J,s+2)-1)+int(J>=3)
        if good*(k-s-extra) > (t-1)*slot_sum:
            return 'missing-pair concentration'
    return None


def main():
    # Check every t in the stated all-order families on a finite sample.
    # These loops are diagnostics, not the proof of the unbounded theorem.
    cases = 0
    for p in range(1,201):
        for extra in range(4):
            k = 3*p+3
            for t in range(1,k+1):
                assert bound(p,0,0,extra,t) is not None, (p,0,0,extra,t)
                cases += 1
    for d in range(1,21):
        p0 = (16*d+32)//3  # ceil((16d+30)/3)
        for p,e,extra in product(range(p0,p0+4),range(d+1),range(4)):
            k=3*p+e+d+3
            for t in range(1,k+1):
                assert bound(p,e,d,extra,t) is not None, (p,e,d,extra,t)
                cases += 1
    print('PASS:',cases,'aggregate high-count cases in the theorem families')
    # Optional sharper finite diagnostic for pure star forests.
    for d in range(1,9):
        p0 = (16*d+32)//3
        max_p = 0
        for p,e in product(range(1,p0),range(d+1)):
            k = 3*p+e+d+3
            if any(bound(p,e,d,0,t) is None for t in range(1,k+1)):
                max_p=max(max_p,p)
        print('d=',d,'largest p surviving aggregate necessary conditions:',max_p)


if __name__ == '__main__':
    main()
