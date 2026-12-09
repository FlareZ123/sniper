"""Exact rank-four/five linear-band certificates. Python 3 + SymPy.
No sampling: variables encode arbitrary nonnegative integer gaps.
"""
from functools import lru_cache, reduce
from itertools import combinations
import sympy as S

x = S.Symbol('x')


def checked(p):
    assert all(c >= 0 for c in p.coeffs()), p
    return len(p.terms())


def grid(l, h, t, individual=False):
    """l signed levels, h high nodes, t ordinary positive levels."""
    bs = S.symbols('b:'+str(l))
    es = S.symbols('e:'+str(h))
    vs = (x,) + bs + es
    d = [i+1+sum(bs[:i+1]) for i in range(l)]
    e = [i+sum(es[:i+1]) for i in range(h)]
    levels = [v-x for v in d] + list(range(1, t+1))
    p = lambda a: S.Poly(a, vs, domain=S.ZZ)

    @lru_cache(None)
    def fac(j,k):
        return p(x+e[j]+levels[k-1])

    @lru_cache(None)
    def N(j,k):
        if j < 0:
            return p(1)
        if k == 0:
            return p(0)
        a = N(j-1,k)
        for i in range(1,k):
            a *= fac(j,i)
        b = N(j,k-1)*p(levels[k-1])
        for i in range(j):
            b *= fac(i,k)
        return a+b

    k = l+t
    common = p(0)
    counts = []
    for j in range(h):
        a = N(j,k)
        if individual:
            counts.append(checked(a))
        for i in range(j):
            a *= p(x+e[i])
        for i in range(j+1,h):
            for k0 in range(1,k+1):
                a *= fac(i,k0)
        common += a
    return checked(common), counts


def smallcuts(low, high, Q):
    """V times first Q cuts, divided by common positive rising factors."""
    r = len(low)+high
    es = S.symbols('e:'+str(high))
    vs = (x,)+es
    M = list(low)+[Q+i+sum(es[:i+1]) for i in range(high)]
    bases = [0]*len(low)+[m-Q for m in M[len(low):]]
    p = lambda a: S.Poly(a, vs, domain=S.ZZ)
    def prod(seq):
        return reduce(lambda a,b:a*b,seq,p(1))
    def V(nodes):
        return prod(p(b-a) for i,a in enumerate(nodes) for b in nodes[i+1:])
    F = [list(range(m)) if i<len(low) else [bases[i]+j for j in range(Q)]
         for i,m in enumerate(M)]
    pol = [prod(p(x+h) for h in hs) for hs in F]
    total = p(0)
    for q in range(1,Q+1):
        for j,m in enumerate(M):
            if j<len(low) and m<q:
                continue
            H = prod(v for i,v in enumerate(pol) if i!=j)
            pp = prod(p(x+h) for i,h in enumerate(F[j]) if i!=len(F[j])-q)
            bb = prod(p(x+h) for h in F[j][:-q])
            lag = prod(p(q-m0-x) for i,m0 in enumerate(M) if i!=j)
            total += H*(V(M)*pp-(-1)**(r-1-j)*S.factorial(q-1)*V(M[:j]+M[j+1:])*bb*lag)
    return checked(total)


if __name__ == '__main__':
    # q=r aggregate; q=r+1 individual starts, hence all q>=r+1 by recurrence.
    for l,h,t,individual in [(2,2,3,False),(2,2,4,True),
                             (2,3,4,False),(2,3,5,True),(3,2,4,True)]:
        print('grid', l,h,t,individual,grid(l,h,t,individual),flush=True)
    for r in (4,5):
        for l in range(2,r):
            for low in combinations(range(r-1),l):
                print('small',r,low,smallcuts(low,r-l,r-1),flush=True)
