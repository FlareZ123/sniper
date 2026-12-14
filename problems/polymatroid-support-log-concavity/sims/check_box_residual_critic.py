"""Exact local complementary Hessian certificates, d=0,1,2.

Python 3 + SymPy 1.14.0. All arithmetic is integer polynomial arithmetic.
Run `python check_box_residual_critic.py d` for each d=0,1,2.
Optional second argument restricts the number of present types (1..d+3),
optional third argument restricts the principal-minor size. These allow
bounded-time replay of the five-type case. No multiplicities are bounded.
"""
from itertools import combinations
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
import sys

SPLITS = {
    0: {},
    1: {(1,):(1,2), (2,):(2,2), (0,1):(1,2),
        (0,2):(2,2), (0,1,3):(1,2)},
    2: {(1,):(1,2), (2,):(2,2), (3,):(3,2), (0,1):(1,2),
        (0,2):(2,2), (0,3):(3,2), (0,1,3):(1,2), (0,1,4):(1,3)}
}


def verify(d, group_size=None, minor_size=None):
    R, *x = ring(','.join('x%d' % i for i in range(d+3)), ZZ)
    types = tuple(range(d+3))  # type g: clipped cap g+1

    def count(n,t):
        # 24 times cumulative count of excess <= t, valid for t<=4.
        h,j,k,l = [sum(n[i:]) for i in range(1,5)]
        q = R(24)
        if t>=1: q += 24*h
        if t>=2: q += 12*h*(h-1)+24*j
        if t>=3: q += 4*h*(h-1)*(h-2)+24*j*(h-1)+24*k
        if t>=4: q += (h*(h-1)*(h-2)*(h-3)+12*j*(h-1)*(h-2)
                       +12*j*(j-1)+24*k*(h-1)+24*l)
        return q

    def drop(n,*groups):
        a = n[:]
        for g in groups: a[g] -= 1
        return a

    def detdual(C,E):
        # det(C+u E) modulo u^2, by the signed subset/permutation DP.
        z = len(C)
        dp = {0:(R.one,R.zero)}
        for i in range(z):
            nxt = {}
            for mask,(a,b) in dp.items():
                for j in range(z):
                    if (mask>>j)&1: continue
                    nm = mask|(1<<j)
                    sign = (-1)**((mask>>(j+1)).bit_count())
                    A,B = nxt.get(nm,(R.zero,R.zero))
                    nxt[nm] = (A+sign*a*C[i][j],
                               B+sign*(b*C[i][j]+a*E[i][j]))
            dp = nxt
        return dp[(1<<z)-1]

    def cert(n,I):
        m = sum(n); F = count(n,d)
        b = {g:count(drop(n,g),d+1) for g in I}
        B = {(g,f):count(drop(n,g,f),d+2) for g in I for f in I}
        C = [[(B[g,g] if g==f else 0)-n[f]*B[g,f] for f in I] for g in I]
        E = [[n[f]*b[g]*b[f] for f in I] for g in I]
        A,L = detdual(C,E)
        return m*F*A+(m-1)*L

    branches = minors = terms = 0
    for size in range(1,len(types)+1):
        if group_size is not None and size != group_size: continue
        for G in combinations(types,size):
            n = [x[i]+1 if i in G else R.zero for i in types]
            plans = [n]
            if G in SPLITS[d]:
                i,q = SPLITS[d][G]
                plans = []
                for v in range(1,q):
                    a = n[:]; a[i] = R(v); plans.append(a)
                a = n[:]; a[i] = x[i]+q; plans.append(a)
            for n in plans:
                branches += 1
                for z in range(1,len(G)+1):
                    if minor_size is not None and z != minor_size: continue
                    for I in combinations(G,z):
                        p = cert(n,I)
                        neg = [(mon,c) for mon,c in p.items() if c<0]
                        assert not neg, (d,G,I,neg[:10])
                        minors += 1; terms += len(p)
    print(f'd={d}, groups={group_size}, minor_size={minor_size}: '
          f'{branches} branches, {minors} minors, {terms} nonzero coefficients; PASS')
    return branches,minors,terms

if __name__ == '__main__':
    args = list(map(int,sys.argv[1:]))
    assert 1 <= len(args) <= 3 and args[0] in SPLITS
    verify(*args)
