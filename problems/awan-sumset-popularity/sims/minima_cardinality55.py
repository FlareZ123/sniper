"""Exact finite diagnostic for Agent 55's cardinality/minima estimates.

This is not a proof of asymptotic geometry. No third-party dependencies.
"""
from fractions import Fraction
from itertools import combinations, product
from math import comb
from collections import Counter

def comps(h, k):
    if k == 1:
        yield (h,)
    else:
        for i in range(h+1):
            for tail in comps(h-i, k-1):
                yield (i,) + tail

def weight(z):
    return sum(max(0, v) for v in z)

def rank_insert(rows, vec):
    v = list(map(Fraction, vec))
    for j, row in rows:
        a = v[j]
        if a:
            v = [x-a*y for x,y in zip(v,row)]
    for j,a in enumerate(v):
        if a:
            rows.append((j,[x/a for x in v]))
            return True
    return False

def wedge2(d, e):
    return sum((d[i]*e[j]-d[j]*e[i])**2
               for i,j in combinations(range(len(d)),2))

def shell_count(k,m):
    def c(n,r):
        return comb(n,r) if 0 <= r <= n else 0
    return sum(c(k,p)*c(k-p,n)*c(m-1,p-1)*c(m-1,n-1)
               for p in range(1,k) for n in range(1,k-p+1))

def check_sets():
    cases = 0
    wedges = 0
    ratios = {}
    for k in (3,4,5):
        for h in range(2,6):
            cs = list(comps(h,k))
            zs = set(tuple(a-b for a,b in zip(x,y))
                     for x,y in product(cs,repeat=2))
            zs.discard((0,)*k)
            counts = Counter(map(weight,zs))
            assert all(counts[m] == shell_count(k,m) for m in range(1,h+1))
            zs = sorted(zs,key=lambda z:(weight(z),z))
            for A in combinations(range(k+4),k):
                if A[0] != 0:
                    continue
                rows = []
                vs = []
                for z in zs:
                    if sum(a*x for a,x in zip(A,z)) == 0:
                        if rank_insert(rows,z):
                            vs.append(z)
                r = len(vs)
                assert r <= k-2
                ss = list(map(weight,vs))
                assert ss == sorted(ss)
                H = len({sum(a*x for a,x in zip(A,xs)) for xs in cs})
                prod_s = 1
                for m in ss:
                    prod_s *= m
                rat = Fraction(H,h**(k-1-r)*prod_s)
                key = (k,r)
                lo,hi = ratios.get(key,(rat,rat))
                ratios[key] = (min(lo,rat),max(hi,rat))
                if r == 2:
                    d,e = vs
                    s,t = ss
                    assert k*k*wedge2(d,e) >= 4*s*s*t*t
                    wedges += 1
                # Check graph quotient exactly for two primitive unoriented rays,
                # allowing arbitrary nonprimitive multiples.
                if r == 2:
                    from math import gcd
                    from functools import reduce
                    def primitive(z):
                        g = reduce(gcd,map(abs,z))
                        p = tuple(v//g for v in z)
                        return min(p,tuple(-v for v in p))
                    rays = {primitive(z) for z in zs
                            if sum(a*x for a,x in zip(A,z)) == 0}
                    if len(rays) == 2:
                        assert s+t > h
                        assert H == len(cs)-comb(h-s+k-1,k-1)-comb(h-t+k-1,k-1)
                cases += 1
    print("set cases",cases,"rank-two wedge cases",wedges)
    print("observed ratios H/(h^d product s):",
          {k:tuple(map(str,v)) for k,v in sorted(ratios.items())})

def weighted_product_sum(U,r,k):
    if r == 0:
        return 1
    return sum(m**(k-3)*weighted_product_sum(U//m,r-1,k)
               for m in range(1,U+1))

def check_products():
    cases = 0
    for U in range(1,36):
        harmonic = sum((Fraction(1,m) for m in range(1,U+1)),Fraction(0))
        for k,r in product(range(3,8),range(1,5)):
            assert weighted_product_sum(U,r,k) <= U**(k-2)*harmonic**(r-1)
            cases += 1
    print("weighted product sum cases",cases)

def Q2(T,s,t):
    return 4*s*s+6*s*t+4*t*t-6*T*(s+t)+3*T*T-5

def check_ci():
    cases = 0
    for h in range(2,51):
        T = 2*h+5
        for s in range(1,h):
            for t in range(1,h-s+1):
                H=comb(h+4,4)-comb(h-s+4,4)-comb(h-t+4,4)+comb(h-s-t+4,4)
                assert 24*H == s*t*Q2(T,s,t)
                cases += 1
    for T,s,t in product(range(-7,8),repeat=3):
        q = Q2(T,s,t)
        ds = q+s*(8*s+6*t-6*T)
        dt = q+t*(6*s+8*t-6*T)
        assert ds-dt == 2*(s-t)*(4*(s+t)-3*T)
        assert ds-(q-2*s*t) == 2*s*(4*(s+t)-3*T)
        rr = s
        assert (784*rr*rr*Q2(T,rr,rr)
                -2*(18*T**4+75*T*T-175+(18*T**3-840*T)*rr)
                ==(392*rr*rr-84*T*rr-12*T*T-70)
                  *(28*rr*rr-18*T*rr+3*T*T-5))
    print("CI exact integral level cases",cases,"and 3375 polynomial grid cases")

if __name__ == "__main__":
    check_sets()
    check_products()
    check_ci()
    print("ALL CHECKS PASS")
