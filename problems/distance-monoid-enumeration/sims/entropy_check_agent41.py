#!/usr/bin/env python3
"""Independent checks for the distance-monoid entropy and cube-zero frontier.

No third-party packages are required for combinatorial checks. Decimal saddle
calculations use ordinary double precision, not a proof of the asymptotic.
"""
from fractions import Fraction
from itertools import combinations_with_replacement, product
from math import exp, lgamma, log, pi, sqrt
from functools import lru_cache


@lru_cache(None)
def spp(g, p):
    z = Fraction(1)
    for i in range(1, g + 1):
        for j in range(i, g + 1):
            z *= Fraction(i + j + p - 1, i + j - 1)
    assert z.denominator == 1
    return z.numerator


@lru_cache(None)
def layer_sum(N):
    return sum(spp(g, N - g) for g in range(N + 1))


def cube_count(n):
    return layer_sum(n - 1) - (layer_sum(n - 2) if n >= 2 else 0)


def monotone_arrays(g, p):
    # symmetric weakly increasing g by g arrays with values 0,...,p
    t = [[0] * g for _ in range(g)]
    cells = [(i, j) for i in range(g) for j in range(i, g)]
    def visit(k):
        if k == len(cells):
            yield tuple(tuple(row) for row in t)
            return
        i, j = cells[k]
        v0 = max(t[i - 1][j] if i else 0,
                 t[i][j - 1] if j else 0)
        for v in range(v0, p + 1):
            t[i][j] = t[j][i] = v
            yield from visit(k + 1)
    yield from visit(0)


def closure(t, n):
    # entries T are actual ranks in [g+1,n]; h[k] is the largest exceptional high rank
    g = len(t)
    h = [g] * g
    h[0] = t[0][0]
    changed = True
    while changed:
        changed = False
        for k in range(g - 2, -1, -1):
            if h[k] < h[k + 1]:
                h[k] = h[k + 1]
                changed = True
        if any(h[k] >= n - 1 or (h[k] > g and t[k][-1] == n)
               for k in range(g)):
            return None
        for i, j, k in product(range(g), repeat=3):
            if t[i][j] <= h[k]:
                if h[i] < t[j][k]:
                    h[i] = t[j][k]
                    changed = True
                if h[j] < t[i][k]:
                    h[j] = t[i][k]
                    changed = True
    return tuple(h)


def table(t, h, n):
    g = len(t)
    s = [[max(i, j) if i == 0 or j == 0 else n
          for j in range(n + 1)] for i in range(n + 1)]
    for i, j in product(range(g), repeat=2):
        s[i+1][j+1] = t[i][j]
    for k in range(g):
        for r in range(g + 1, n + 1):
            if r <= h[k]:
                s[k+1][r] = s[r][k+1] = n-1
    return s


def valid(s):
    n = len(s)-1
    # identity, commutativity, order, monotonicity, associativity, cube/noncube and fourth power
    if any(s[0][i] != i or s[i][0] != i for i in range(n+1)):
        return False
    if any(s[i][j] != s[j][i] or s[i][j] < max(i,j)
           for i,j in product(range(n+1), repeat=2)):
        return False
    if any(s[i][j] > s[i+1][j] for i in range(n) for j in range(n+1)):
        return False
    if any(s[s[i][j]][k] != s[i][s[j][k]] for i,j,k in product(range(n+1), repeat=3)):
        return False
    # monotonicity makes the least positive cube and fourth power decisive
    return s[s[1][1]][1] < n and s[s[s[1][1]][1]][1] == n


def checks():
    arrays = feasible = thresholds = cube_canonical = 0
    for g in range(1,5):
        for p in range(4):
            n = g+p+1
            seen = good = 0
            # If n-2 < g, no nonempty exceptional high interval is possible.
            hh = [tuple(reversed(h)) for h in combinations_with_replacement(range(g,n-1),g)]
            for z in monotone_arrays(g,p):
                seen += 1
                t = tuple(tuple(a+g+1 for a in row) for row in z)
                least = closure(t,n)
                brute = []
                for h in hh:
                    thresholds += 1
                    if h[0] < t[0][0]:
                        continue
                    if valid(table(t,h,n)):
                        brute.append(h)
                assert bool(brute) == (least is not None), (g,p,t,least,brute)
                if least is not None:
                    assert valid(table(t,least,n))
                    assert all(all(a <= b for a,b in zip(least,h)) for h in brute)
                    good += 1
                if t[0][-1] < n:
                    cube_canonical += 1
            assert seen == spp(g,p)
            # last first-row entry n iff the last column is all n
            assert sum(1 for z in monotone_arrays(g,p) if z[0][-1] < p) == spp(g,p)-spp(g-1,p)
            arrays += seen
            feasible += good
            print(f'g={g},p={p}: arrays={seen}, noncube extensions={good}')
    print(f'PASS arrays={arrays}, feasible={feasible}, threshold sequences tried={thresholds}, canonical cube arrays={cube_canonical}')
    print('cube counts n=1..14:', [cube_count(n) for n in range(1,15)])


def f(x):
    return x*x*log(x) if x else 0.


def B(x):
    return (f(1+x)-f(2*x)+2*f(x)+f(1-x))/4


def Bp(x):
    return ((1+x)*log(1+x)-(1-x)*log(1-x))/2-x*log(x)-2*x*log(2)


def Bpp(x):
    return log(sqrt(1-x*x)/(4*x))


def C(x):
    return (Bp(x)+x*log(2))/2


def K(x):
    zp = -0.16542114370045092921  # zeta'(-1)
    return zp/2-log(x*(1-x*x)/2)/24-log(2)/4


def theta(phase, lam):
    return sum(exp(-lam*(m-phase)**2/2) for m in range(round(phase)-25,round(phase)+26))


def logsumexp(xs):
    mx=max(xs)
    return mx+log(sum(exp(x-mx) for x in xs))


def numerics():
    lo,hi=.25,.99999999
    for _ in range(60):
        mid=(lo+hi)/2
        if Bp(mid)>0: lo=mid
        else: hi=mid
    x=(lo+hi)/2
    lam=-Bpp(x)
    cp=(Bpp(x)+log(2))/2
    mu=cp/lam
    k0=exp(K(x)+cp*cp/(2*lam))
    print(f'x*={x:.15g} B*={B(x):.15g} C*={C(x):.15g} lambda={lam:.15g} mu={mu:.15g} K0={k0:.15g}')
    print(f'linear coefficient in n: {C(x)-2*B(x):.15g}')
    M=1000
    G=[0.]*(2*M+2)
    for k in range(1,len(G)):
        G[k]=G[k-1]+lgamma(k)
    for N in [25,50,100,200,500,1000]:
        lp=[]
        for g in range(N+1):
            p=N-g
            full=G[p+2*g]+G[p]+2*G[g]-2*G[p+g]-G[2*g]
            diag=lgamma(g+(p+1)/2)+lgamma(.5)-lgamma((p+1)/2)-lgamma(g+.5)
            lp.append((full+diag)/2)
        for g in [N//3,N//2,round(x*N)]:
            direct=sum(log((i+j+N-g-1)/(i+j-1)) for i in range(1,g+1) for j in range(i,g+1))
            assert abs(direct-lp[g])<1e-5, (N,g,direct,lp[g])
        actual=logsumexp(lp)
        estimate=N*N*B(x)+N*C(x)-log(N)/24+log(k0)+log(theta(x*N+mu,lam))
        print(f'N={N}: S_N/asymptotic={exp(actual-estimate):.10f}, N*logratio={N*(actual-estimate):.7f}')


if __name__=='__main__':
    checks()
    numerics()
