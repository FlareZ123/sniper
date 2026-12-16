#!/usr/bin/env python3
"""Independent exact checks of the Critic weighted-reversal / packed formula."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations
from math import comb, factorial, prod


def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for i in range(lo, n + 1):
            for tail in partitions(n - i, i):
                yield (i,) + tail


def cycles(support, n):
    for tail in permutations(support[1:]):
        seq = support[:1] + tail
        p = list(range(n))
        for x, y in zip(seq, seq[1:] + seq[:1]):
            p[x] = y
        yield p


def cycle_type(p):
    seen = set()
    lengths = []
    for x in range(len(p)):
        if x not in seen:
            y, length = x, 0
            while y not in seen:
                seen.add(y)
                length += 1
                y = p[y]
            lengths.append(length)
    return tuple(sorted(lengths))


def direct(k, l, m):
    n = k + l - m
    aa = tuple(range(k))
    bb = tuple(range(k - m, n))
    return Counter(cycle_type([s[t[x]] for x in range(n)])
                   for s in cycles(aa, n) for t in cycles(bb, n))


def s_power(L, h, p):
    # Trace of the quadratic companion matrix, simple recurrence.
    a, b = 2, h
    if L == 0:
        return a
    for _ in range(1, L):
        a, b = b, h * b - p * a
    return b


def packed(k, l, m, nu):
    n, r = k + l - m, len(nu)
    if m == 0:
        return Fraction(nu == tuple(sorted((k, l))))
    g, a, b = m-r, k-m, l-m
    if g < 0 or g % 2:
        return Fraction(0)
    B, V = n-r, min(a,b)
    R = B+1
    E = R*(B//2+1)
    bits = 4*n+2
    M = 1 << bits
    p = 1 << (bits*R)
    G = prod((s_power(L, 1+M, p) - s_power(L, 1, p))//M for L in nu)
    Z = G + (M//2)*((1 << (bits*E))-1)//(M-1)
    total = Fraction(0)
    for v in range(V+1):
        d = a+b-2*v
        for j in range(g+1):
            w = g-j
            c = ((Z >> (bits*(j+R*v))) & (M-1)) - M//2
            total += Fraction((-1)**w * comb(d+w,d)*comb(d,a-v)*c, w+1)
    norm = comb(a+m-1,m-1)*comb(b+m-1,m-1)
    znu = prod(L**mult*factorial(mult) for L,mult in Counter(nu).items())
    return m*total/(norm*znu)


def pmul(p,q,G,V):
    """Schoolbook reference, not the fast bit-complexity implementation."""
    ans = defaultdict(int)
    for (i,j), x in p.items():
        for (u,v), y in q.items():
            if i+u <= G and j+v <= V:
                ans[i+u,j+v] += x*y
    return {key: value for key,value in ans.items() if value}


def psub(p,q):
    ans = defaultdict(int,p)
    for key,value in q.items():
        ans[key] -= value
    return {key:value for key,value in ans.items() if value}


def trunc_factor(L,g,V):
    h = {(0,0):1,(1,0):1}
    p = {(0,1):1}
    a,b = {(0,0):2},h
    for _ in range(1,L):
        a,b = b,psub(pmul(h,b,g+1,V),pmul(p,a,g+1,V))
    return {(i-1,j):c for (i,j),c in b.items() if i>=1}


def truncated(k,l,m,nu):
    n,r = k+l-m,len(nu)
    if m == 0:
        return Fraction(nu == tuple(sorted((k,l))))
    a,b,g = k-m,l-m,m-r
    if g < 0 or g % 2:
        return Fraction(0)
    V = min(a,b)
    G = {(0,0):1}
    for L in nu:
        G = pmul(G,trunc_factor(L,g,V),g,V)
    total = Fraction(0)
    for v in range(V+1):
        d = a+b-2*v
        for j in range(g+1):
            w = g-j
            total += Fraction((-1)**w*comb(d+w,d)*comb(d,a-v)*G.get((j,v),0),w+1)
    norm = comb(a+m-1,m-1)*comb(b+m-1,m-1)
    znu = prod(L**mult*factorial(mult) for L,mult in Counter(nu).items())
    return m*total/(norm*znu)


def compositions(n, r):
    if r == 1:
        yield (n,)
    else:
        for x in range(n+1):
            for tail in compositions(n-x,r-1):
                yield (x,)+tail


def core_law(k,l,m):
    # Independent direct enumeration on the intersection, then *ordered*
    # compressed-cycle insertions using stars and bars; no Boccara integral.
    assert m>0
    a,b = k-m,l-m
    ds = direct(m,m,m) if m>1 else Counter({(1,):1})
    out = Counter()
    for d,count in ds.items():
        r = len(d)
        for aa in compositions(a,r):
            wa = prod(comb(x+y-1,y) for x,y in zip(d,aa))
            for bb in compositions(b,r):
                wb = prod(comb(x+y-1,y) for x,y in zip(d,bb))
                out[tuple(sorted(x+y+z for x,y,z in zip(d,aa,bb)))] += count*wa*wb
    den = factorial(m-1)**2 * comb(a+m-1,m-1)*comb(b+m-1,m-1)
    assert sum(out.values())==den
    return {nu:Fraction(val,den) for nu,val in out.items()}


def all_twos(k,l,m):
    n = k+l-m
    assert n%2==0 and m>0
    r,a,b = n//2,k-m,l-m
    g=m-r
    if g<0 or g>r or g%2:
        return Fraction(0)
    return Fraction(m*comb(r,g)*comb(a+b,a),
                    comb(a+m-1,m-1)*comb(b+m-1,m-1)*factorial(r)*2**g*(g+1))


def main():
    instances,parts,pairs = 0,0,0
    for k in range(2,7):
        for l in range(2,k+1):
            for m in range(l+1):
                counts = direct(k,l,m)
                den = factorial(k-1)*factorial(l-1)
                assert sum(counts.values())==den
                for nu in partitions(k+l-m):
                    exact=Fraction(counts[nu],den)
                    assert packed(k,l,m,nu)==truncated(k,l,m,nu)==exact,(k,l,m,nu)
                    if m:
                        assert bool(exact)==(len(nu)<=m and (m-len(nu))%2==0)
                        if all(L==2 for L in nu):
                            assert all_twos(k,l,m)==exact
                    parts+=1
                pairs+=den
                instances+=1
    print('direct PASS:',instances,'instances,',parts,'partition probabilities,',pairs,'ordered pairs')
    extra=0
    for k,l,m in [(8,8,4),(9,9,6),(10,7,4),(12,5,5),(12,10,3),(10,10,8)]:
        # Avoid factorial explosion for m=8; use the other five core tests.
        if m>6:
            continue
        law=core_law(k,l,m)
        for nu in partitions(k+l-m):
            exact=law.get(nu,Fraction(0))
            assert packed(k,l,m,nu)==truncated(k,l,m,nu)==exact,(k,l,m,nu)
            assert bool(exact)==(len(nu)<=m and (m-len(nu))%2==0)
            if all(L==2 for L in nu):
                assert all_twos(k,l,m)==exact
            extra+=1
    print('independent core enumeration PASS:',extra,'additional partition probabilities')
    for k in [6,8]:
        law=core_law(k,k,4)
        n=2*k-4
        vals=[law[(i,n-i)] for i in range(1,n//2+1)]
        print('m=4, k=',k,':',','.join(str(v) for v in vals),'sum=',sum(vals))
    for k,m in [(6,4),(9,6)]:
        print('all twos',k,m,all_twos(k,k,m))
    for k,l,m in [(100,85,40),(80,50,45),(60,60,60),(100,2,2)]:
        n=k+l-m
        r=m if m<10 else m-4
        nu=(1,)*(r-1)+(n-r+1,)
        assert packed(k,l,m,nu)==truncated(k,l,m,nu)
    print('large single-long-part checks PASS')


if __name__=='__main__':
    main()
