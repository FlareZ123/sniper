"""Exact rational regression of the geometric-bin and scalar proof ingredients.
Not a proof of the asymptotic matrix theorem. Uses only Python stdlib.
"""
from collections import defaultdict
from fractions import Fraction as F
from random import Random


def bins(z, eps):
    groups = defaultdict(list)
    for i, x in enumerate(z):
        if x:
            groups[(eps[i], 1 if eps[i]*x > 0 else -1)].append(i)
    result = []
    for (sgn, tsgn), inds in groups.items():
        upper = max(abs(z[i]) for i in inds)
        assigned = defaultdict(list)
        for i in inds:
            u = upper
            while abs(z[i]) <= u/4:
                u /= 4
            assigned[u].append(i)
        for u, ids in assigned.items():
            result.append((sgn, tsgn, u, ids))
    return result


def check(z, eps, selected):
    assert sum(z) == 0
    assert len(z) == len(eps)
    V = sum(x*x for x in z)
    assert 0 < V <= F(1,8)
    h = abs(sum(eps[i] for i in selected))
    assert sum(eps[i]*(1+z[i]) for i in selected) == 0
    all_bins = bins(z, eps)
    total = F(0)
    variance = F(0)
    upper_by_sign = defaultdict(F)
    for _, tsgn, upper, ids in all_bins:
        x = [abs(z[i]) for i in ids]
        v, s, t = sum(a*a for a in x), sum(x), sum(a*a*a for a in x)
        assert all(upper/4 < a <= upper for a in x)
        assert 16*s*t <= 25*v*v
        assert all(2*a*(s-a) <= 8*v for a in x)
        variance += 2*(s*t-v*v)/v
        p = sum(abs(z[i]) for i in ids if i in selected)
        q = sum(z[i]**2 for i in ids if i in selected)
        pair_weight = (p*p-q)/v
        assert pair_weight >= max(F(0), p-upper)**2/v
        total += pair_weight
        upper_by_sign[tsgn] += upper
    assert variance <= F(9,8)*V
    for u in upper_by_sign.values():
        assert u*u <= F(32,9)*V
        assert u <= F(2,3)
    if h:
        tsgn = -1 if sum(eps[i] for i in selected) > 0 else 1
        u = upper_by_sign[tsgn]
        assert total >= (h-u)**2/V >= h*(1-u)**2/V >= F(h,9)/V
    else:
        assert total >= 0
    return len(all_bins)


def main():
    rng = Random(11020261215)
    count = 0
    total_bins = 0
    for n in (9,17,33,65,129,257):
        z = [F(1,n)]*((n-1)//2)+[-F(1,n)]*((n+1)//2)+[F(1,n)]
        eps = [1]*((n-1)//2)+[-1]*((n+1)//2)+[1]
        total_bins += check(z,eps,set(range(n)))
        count += 1
    for h in (1,2,3):
        for case in range(40):
            n = 48*h*h + 1
            if (n-h)%2: n += 1
            eps = [1]*((n-h)//2)+[-1]*((n+h)//2)
            rng.shuffle(eps)
            # Include several very different scales in each selected sign class.
            xs = [F(rng.randint(1,8),4**rng.randrange(4)) for _ in range(n)]
            denom = sum(xs)
            z = [eps[i]*h*xs[i]/denom for i in range(n)]
            adjust = -sum(z)/n
            z.extend([adjust]*n)
            eps.extend(rng.choice((-1,1)) for _ in range(n))
            # Extra balanced deviations exercise bins far below selected scales.
            for k in range(1,8):
                tiny = F(1,1000*4**k)
                z.extend((tiny,-tiny)); eps.extend((1,-1))
            if sum(x*x for x in z)>F(1,8):
                continue
            total_bins += check(z,eps,set(range(n)))
            count += 1
    assert count >= 110
    # Strict scalar cross-multiplied comparison, exact sampled rationals.
    for k in range(10001):
        s = F(k,20000); u=F(1,2)-s
        p=(1-3*s/4)*(1-4*s/3)**2-s*s*(F(67,32)-s*s-F(10,3)*s)
        lower=(4820*u*u-308*u+29)/1152
        assert p>=lower>0
    print(f"PASS: {count} rational balanced profiles, {total_bins} geometric bins, 10001 strict polynomial samples")

if __name__ == '__main__':
    main()
