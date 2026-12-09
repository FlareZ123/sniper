"""Integer-only certificate for the fourth support weight, dimensions 18--21."""
from functools import lru_cache
from math import comb


def C(a, b):
    return comb(a, b) if a >= b >= 0 else 0


def harper(n, t):
    if t == 0:
        return 0
    if t <= n:
        return n*t - C(t+1, 2) + 1
    s = t-n
    assert s <= n-2
    return 1+C(n, 2)+s*(n-3)-C(s, 2)


def cross(p, x):
    return min(3*x, 2*x+C(p, 3), x+C(p, 2)*(p-2)) if p >= 2 else 0


@lru_cache(None)
def local(n, d, p):
    # Relaxed nonincreasing degree lists of a coordinate graph with d edges.
    # Prefix of k entries has sum <= d + C(k,2).
    @lru_cache(None)
    def dp(k, S, last):
        if S == 2*d:
            return 0
        if k == n or S+last*(n-k) < 2*d:
            return -10**6
        return max((C(a, 2)+dp(k+1, S+a, a)
                    for a in range(min(last, 2*d-S, d+C(k+1, 2)-S), 0, -1)),
                   default=-10**6)
    return dp(0, 0, min(p-1, n-1, d))


@lru_cache(None)
def hull(n, u, p, typ):
    points = []
    for d in range(min(u-1, n*(p-1)//2)+1):
        h = local(n, d, p)
        if h < 0:
            continue
        val = (d*d if typ == 0 else C(d, 2))-h
        while len(points) >= 2:
            x, y = points[-1]
            a, b = points[-2]
            if (y-b)*(d-x) >= (val-y)*(x-a):
                points.pop()
            else:
                break
        points.append((d, val))
    return points


def admissible(n, u, p, m):
    for typ in (0, 1):
        points = hull(n, u, p, typ)
        if 2*m > u*points[-1][0]:
            return False
        for (x,y),(xx,yy) in zip(points, points[1:]):
            if u*x <= 2*m <= u*xx:
                lb = u*y*(xx-x)+(2*m-u*x)*(yy-y)
                ub = (u*m if typ == 0 else 6*(C(u, 2)-m))*(xx-x)
                if lb > ub:
                    return False
                break
    return True


@lru_cache(None)
def edge_bound(n, u, p):
    if p <= 1 or u <= 1:
        return 0
    return next(m for m in range(C(u, 2), -1, -1) if admissible(n, u, p, m))


def unequal(n, p, cap):
    return C(n, 2)-C(n-p, 2)-(p//cap)*C(cap, 2)-C(p%cap, 2)


def excludes(n, t, p):
    limit = 4*n-5
    # No star in a minimum-support space implies all nonzero label classes
    # have size at most n-p+1.
    if unequal(n, p, n-p+1) > limit+2*t-3*p:
        return True
    u, x = t-4, t-p
    m = edge_bound(n, u, p)
    nn = max(harper(n,t), harper(n,p)+harper(n,x)-3*x)
    while True:
        if nn+4-m > limit:
            return True
        if p <= 1:
            return False
        need = max(0, nn+4-limit-C(p,2)-cross(p,x))
        deficit = min(B+(2*max(0, need-B*x+C(B+1,2))+p-2)//(p-1)
                      for B in range(x+1))
        new = max(nn,harper(n,p)+harper(n,x)-min(3*x-deficit,harper(n,p)-1))
        if new == nn:
            return False
        nn = new


def main():
    total = 0
    for n in range(18,22):
        count = 0
        for t in range(n, (4*n-5)//2+1):
            for p in range(1,n+1):
                assert excludes(n,t,p), (n,t,p)
                count += 1
        # Once a star is present, let M be the largest label class.
        B = 5*n-11
        assert unequal(n,n,n//2) > B
        ell = max(i for i in range((n-1)//2+1) if i*(n-i) <= B)
        assert ell <= 8
        print(f'n={n}: {count} star-free cases excluded; residual ell <= {ell}')
        total += count
    print(f'PASS: {total} integer parameter cases')


if __name__ == '__main__':
    main()
