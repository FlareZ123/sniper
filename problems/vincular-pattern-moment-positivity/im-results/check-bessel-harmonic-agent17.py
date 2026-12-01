#!/usr/bin/env python3
"""Exact replay of the harmonic-kernel and radial-power Bessel identities."""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import permutations
from math import comb, factorial, prod

def rising(x, n):
    z = Q(1)
    for i in range(n):
        z *= x + i
    return z

def add(*ps):
    out = defaultdict(Q)
    for p in ps:
        for k, v in p.items():
            out[k] += v
    return {k: v for k, v in out.items() if v}

def mul(p, q):
    out = defaultdict(Q)
    for k, v in p.items():
        for h, w in q.items():
            out[tuple(i + j for i, j in zip(k, h))] += v * w
    return {k: v for k, v in out.items() if v}

def scale(p, c):
    return {k: c * v for k, v in p.items() if c * v}

def pw(p, n, dim):
    out = {(0,) * dim: Q(1)}
    for _ in range(n):
        out = mul(out, p)
    return out

def sign(p):
    return (-1) ** sum(a > b for i, a in enumerate(p) for b in p[i+1:])

def kernel_coeff(d, s, j):
    if s <= 1:
        return Q(1)
    lam = (d - 2) / 2
    c = Q((-1)**j * 2**(s-2*j), factorial(j)*factorial(s-2*j))
    if lam == 0:
        return c * factorial(s-j-1) * Q(s, 2)
    return c * rising(lam, s-j) * factorial(s) / rising(2*lam, s)

@lru_cache(None)
def local(d, s, root, r, c):
    # Exponent order (u,v,g,tau), with x=root^2.
    x = root * root
    U = {(0,0,0,0):Q(x), (1,0,1,0):Q(2*root),
         (2,0,2,0):Q(1), (2,0,0,1):Q(1)}
    V = {(0,0,0,0):Q(x), (0,1,1,0):Q(2*root),
         (0,2,2,0):Q(1), (0,2,0,1):Q(1)}
    D = {(0,0,0,0):Q(x), (1,0,1,0):Q(root), (0,1,1,0):Q(root),
         (1,1,2,0):Q(1), (1,1,0,1):Q(1)}
    U, V, D = ({k:v for k,v in p.items() if v} for p in (U,V,D))
    K = add(*(scale(mul(pw(D, s-2*j, 4),
                            mul(pw(U, j, 4), pw(V, j, 4))),
                    kernel_coeff(d,s,j)) for j in range(s//2+1)))
    P = mul(K, mul(pw(U,r,4),pw(V,c,4)))
    out = defaultdict(Q)
    for (u,v,g,t), w in P.items():
        if g % 2 == 0:
            gm = Q(factorial(g), 2**(g//2)*factorial(g//2))
            tm = 2**t * rising((d-1)/2,t)
            out[u,v] += w * gm * tm
    return {k:v for k,v in out.items() if v}

def bivariate_kernel(d,s,roots):
    m=len(roots); out=defaultdict(Q)
    for r in permutations(range(m)):
        for c in permutations(range(m)):
            z={(0,0):Q(sign(r)*sign(c))}
            for i in range(m):
                z=mul(z,local(d,s,roots[i],r[i],c[i]))
            for k,v in z.items():out[k]+=v
    return {k:v for k,v in out.items() if v}

@lru_cache(None)
def moment(d,n,x):
    # E polynomial at heat time a=2*u^2, variable index = power of u^2.
    return {(n-j,): Q(comb(n,j)*2**(n-j)*x**j)*rising(d/2+j,n-j)
            for j in range(n+1)}

def compositions(n,m):
    if m==1:
        yield (n,);return
    for k in range(n+1):
        for r in compositions(n-k,m-1):yield (k,)+r

def radial_direct(d,s,p,roots):
    m=len(roots); out=defaultdict(Q)
    for r in permutations(range(m)):
        for c in permutations(range(m)):
            for t in compositions(p,m):
                w=Q(sign(r)*sign(c)*factorial(p),prod(factorial(i) for i in t))
                z={(0,):w}
                for i in range(m):
                    z=mul(z,moment(d,r[i]+c[i]+s+t[i],roots[i]**2))
                for k,v in z.items():out[k]+=v
    return {k:v for k,v in out.items() if v}

def main():
    kernels=radials=0
    for d in map(Q,['1','3/2','2','5/2','3','7/2','6']):
        ss=range(2) if d<2 else range(4)
        for s in ss:
            for roots in [(0,1),(1,1),(1,3),(0,1,2),(1,1,2)]:
                K=bivariate_kernel(d,s,roots)
                assert all(i==j for i,j in K), (d,s,roots,K)
                assert all(v>=0 for v in K.values()), (d,s,roots,K)
                M=radial_direct(d,s,0,roots)
                assert K=={(i,i):v for (i,),v in M.items()},(d,s,roots)
                kernels+=1
                for p in (1,2,3):
                    assert all(v>=0 for v in radial_direct(d,s,p,roots).values()),(d,s,p,roots)
                    radials+=1
    print(f'PASS: {kernels} exact bivariate harmonic-kernel identities; {radials} exact radial-power cases')

if __name__=='__main__':main()
