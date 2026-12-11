#!/usr/bin/env python3
"""Exact all-orders reduction certificate for a four-vertex cover.
No external packages. The graph-theoretic lifting and the two infinite
rays are proved in the accompanying manuscript, not inferred from samples.
"""
from itertools import combinations
from fractions import Fraction
from collections import Counter

E = list(combinations(range(4), 2))
T = tuple(range(1, 16))
D = [s.bit_count() for s in range(16)]
F = (4, 2, 1)


def robust(a, b, c):
    t = abs(a-b)
    return min(a, b) > 0 and 5*min(a, b)-2*c >= (F[t] if t < 3 else 0)


def cuts(h, x, hub_masks=range(8)):
    """For every feasible side volume, return the least crossing count.
    O(m^2) integer DP per hub split; other cuts at the same volume
    cannot improve either the robust margin or the conductance.
    """
    m = h.bit_count() + sum(x[s]*D[s] for s in T)
    for A in hub_masks:
        a = b = c = 0
        for i, (u, v) in enumerate(E):
            if h >> i & 1:
                p, q = A >> u & 1, A >> v & 1
                a += p*q
                b += (1-p)*(1-q)
                c += p ^ q
        V, C = 2*a+c, c
        jobs = []
        for s in T:
            if x[s]:
                k = (A&s).bit_count()
                l = D[s]-k
                V += k*x[s]
                C += k*x[s]
                jobs.append((D[s], l-k, x[s]))
        dp = {V: C}
        for d, e, n in jobs:
            nxt = {}
            for v, c in dp.items():
                for j in range(n+1):
                    w, k = v+d*j, c+e*j
                    if k < nxt.get(w, m+1):
                        nxt[w] = k
            dp = nxt
        for v, c in dp.items():
            t = abs(v-m)
            den = m-t
            assert den >= c and (den-c) % 2 == 0
            a = (den-c)//2
            yield a, a+t, c


def has_robust(h, x, hub_masks=range(8)):
    return any(robust(*g) for g in cuts(h, x, hub_masks))


def ratio(h, x):
    return min(Fraction(c, c+2*min(a,b)) for a,b,c in cuts(h,x) if c+2*min(a,b)>0)


def triangle(s):
    return sum(1 << i for i,(u,v) in enumerate(E) if s >> u & 1 and s >> v & 1)


def progression(r):
    for g,d in ((1,5),(2,1),(3,6),(4,11),(5,16)):
        q = Fraction(2*g, 9)/(r-Fraction(5,9))
        if q.denominator == 1 and q >= d and (q.numerator-d) % 9 == 0:
            return True
    return False


def ray_formula(m):
    return Fraction(5,9) + {1:Fraction(0),4:Fraction(-2,9*m),7:Fraction(2,9*(m-2))}[m%9]


def main():
    # Four-hub full-tail base at both parities, always split 2/2.
    for h in range(64):
        for z in (8,9):
            x=[0]*16; x[15]=z
            assert has_robust(h,x,(3,5,6))
    stats=Counter(); values=Counter(); rays=[]
    for h in range(64):
        for z in range(1,8):
            x=[0]*16; x[15]=z
            if has_robust(h,x):
                stats['base_robust']+=1
                continue
            def dfs(s):
                stats['nodes']+=1
                if s==15:
                    stats['leaves']+=1
                    if 4 in x[1:15]:
                        stats['rays']+=1
                        k=x.index(4)
                        assert D[k]==3 and z==1 and h in (triangle(k),63)
                        assert all(x[j]==0 for j in range(1,15) if j!=k)
                        rays.append((h,x.copy(),k))
                    else:
                        r=ratio(h,x)
                        if r>Fraction(5,9):
                            assert r in (Fraction(3,4),Fraction(5,7)) or progression(r)
                            values[r]+=1
                    return
                for n in range(5):
                    x[s]=n
                    if has_robust(h,x):
                        stats['pruned']+=1
                        break
                    dfs(s+1)
                x[s]=0
            dfs(1)
    expected={Fraction(9,16),Fraction(13,23),Fraction(4,7),Fraction(7,12),Fraction(3,5),Fraction(5,8),Fraction(2,3),Fraction(5,7),Fraction(3,4),Fraction(1)}
    assert set(values)==expected
    # Diagnostic checks of the analytically proved ray formula.
    for h,x,s in rays:
        for t in range(4,51):
            x[s]=t
            m=h.bit_count()+4+3*t
            assert ratio(h,x)==ray_formula(m)
    print(dict(stats)); print('finite high ratios:',sorted(map(str,values)))
    print('ray formula checks:',len(rays)*47)

if __name__=='__main__': main()
