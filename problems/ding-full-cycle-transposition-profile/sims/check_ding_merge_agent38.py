"""Exact small-n check, not a premise of the analytic theorems."""
from collections import Counter
from fractions import Fraction
from math import comb, factorial, prod


def parts(n, least=1):
    if n == 0:
        yield ()
    else:
        for a in range(least, n+1):
            for b in parts(n-a, a):
                yield (a,)+b


def representative(lam):
    p = []
    for a in lam:
        s = len(p)
        p.extend(range(s+1, s+a))
        p.append(s)
    return p


def cycle_type(p):
    seen = set()
    ls = []
    for a in range(len(p)):
        if a in seen:
            continue
        j, k = a, 0
        while j not in seen:
            seen.add(j)
            k += 1
            j = p[j]
        ls.append(k)
    return tuple(sorted(ls))


def transitions(lam):
    p = representative(lam)
    ans = Counter()
    for a in range(len(p)):
        for b in range(a+1, len(p)):
            p[a], p[b] = p[b], p[a]
            ans[cycle_type(p)] += 1
            p[a], p[b] = p[b], p[a]
    return ans


def hooks(lam):
    # Product (1-(-x)^l)/(1+x).
    v = [1]
    for l in lam:
        w = v+[0]*l
        for i, a in enumerate(v):
            w[i+l] -= (-1)**l*a
        v = w
    out = []
    for a in v[:-1]:
        out.append(a-(out[-1] if out else 0))
    assert v[-1] == out[-1]
    return out


def hook_density(lam, t):
    n = sum(lam)
    return Fraction(sum((-1)**j*(n-1-2*j)**t*a for j,a in enumerate(hooks(lam))),2*(n-1)**t)


def multinomial_odd_count(lam, m):
    # Count assignments of m labelled draws to n letters, with odd counts
    # in every cycle. Sequential binomial choices; all integer arithmetic.
    v = [1]+[0]*m
    for a in lam:
        w = [0]*(m+1)
        for j in range(m+1):
            w[j] = sum(comb(j,k)*a**k*v[j-k] for k in range(1,j+1,2))
        v = w
    return v[m]


def verify(nmax=14, tmax=12):
    all_checks = top_checks = coef_checks = 0
    for n in range(2,nmax+1):
        ps = list(parts(n)); T = {p:transitions(p) for p in ps}
        M=comb(n,2); N=n-1
        # Number of paths from a representative of p to an n-cycle.
        ways = {p:int(p==(n,)) for p in ps}
        previous = {p:[] for p in ps}
        for t in range(tmax+1):
            for p in ps:
                h=hook_density(p,t)
                d=Fraction(n*ways[p],2*M**t)
                assert d == h,(n,p,t,d,h)
                assert d >= 0
                all_checks += 1
                previous[p].append(d)
                if len(p)==t+1 and t>=1:
                    assert ways[p] == factorial(t)*n**(t-1)*prod(p)
                    assert d == Fraction(2**(t-1)*factorial(t)*prod(p),N**t)
                    top_checks += 1
                # B_t = N t! / 2 * [z^(t+1)] 2^(K-1) prod sinh(l z/N).
                B = Fraction(2**len(p)*multinomial_odd_count(p,t+1),4*(t+1)*N**t)
                rhs = sum(Fraction(factorial(t),factorial(t-2*r)*factorial(2*r+1)*N**(2*r))*previous[p][t-2*r]
                          for r in range(t//2+1))
                assert B == rhs,(n,p,t,B,rhs)
                coef_checks += 1
            ways={p:sum(c*ways[q] for q,c in T[p].items()) for p in ps}
    print(f'PASS {all_checks} literal partition-walk vs hook checks; {top_checks} shortest-path merge formulas; {coef_checks} positive-coefficient identities')

if __name__ == '__main__':
    verify()
