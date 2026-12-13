#!/usr/bin/env python3
"""Exact rational test of the tilted increasing-tree EGF including seed boundary.
Not a premise of the analytic asymptotics. No external dependencies.
"""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations


def poly_mul(p,q,n):
    z=[F(0)]*(n+1)
    for i,x in enumerate(p[:n+1]):
        if x:
            for j,y in enumerate(q[:n-i+1]):
                if y: z[i+j]+=x*y
    return z


def powers(p,n):
    z=[[F(1)]+[F(0)]*n]
    for i in range(n): z.append(poly_mul(z[-1],p,n))
    return z


def risew(b,j):
    if b is None: return F(1) # uniform attachment
    w=F(1)
    for i in range(j):w*=b+i
    return w


def local_factor(T, L, b, d0, ext, r, n, jlo=0, jhi=None):
    """Sum unordered child-subtree EGF weights, with leaf status constraints."""
    U=[T[i]-L[i] for i in range(n+1)]
    P,Q=powers(L,n),powers(U,n)
    out=[F(0)]*(n+1)
    for j in range(jlo,min(n,jhi if jhi is not None else n)+1):
        w=risew(b,j)/factorial(j)
        for l in range(j+1):
            v=poly_mul(P[l],Q[j-l],n)
            c=w*comb(j,l)*r.get((d0+j,ext+l),F(1))
            for i,a in enumerate(v):out[i]+=c*a
    return out


def egf(seed,r,delta,n):
    m=len(seed); d=[len(x) for x in seed]
    a=None if delta is None else 1+delta
    L=[F(0),r.get((1,0),F(1))]+[F(0)]*(n-1)
    T=[F(0)]*(n+1)
    for k in range(n):
        h=local_factor(T[:k+1],L[:k+1],a,1,0,r,k)
        T[k+1]=h[k]/(k+1)
    leaves=[v for v in range(m) if d[v]==1]
    out=[F(0)]*(n+1)
    for j in range(len(leaves)+1):
        for C in combinations(leaves,j):
            C=set(C); p=[F(1)]+[F(0)]*n
            for v in range(m):
                ext=sum(w in C for w in seed[v])
                b=None if delta is None else d[v]+delta
                lo=1 if d[v]==1 and v not in C else 0
                hi=0 if v in C else n
                p=poly_mul(p,local_factor(T,L,b,d[v],ext,r,n,lo,hi),n)
            for k,x in enumerate(p):out[k]+=x
    return [out[k]*factorial(k) for k in range(n+1)]


def brute(seed,r,delta,n):
    adj=[list(x) for x in seed]
    N0=len(adj); out=[F(0)]*(n+1)
    def go(k,w):
        val=w
        for v in range(len(adj)):
            typ=(len(adj[v]),sum(len(adj[u])==1 for u in adj[v]))
            val*=r.get(typ,F(1))
        out[k]+=val
        if k==n:return
        j=len(adj)
        for v in range(j):
            b=F(1) if delta is None else len(adj[v])+delta
            adj[v].append(j); adj.append([v])
            go(k+1,w*b)
            adj.pop();adj[v].pop()
    go(0,F(1));return out


def main():
    seeds=[[[1],[0]],[[1,2],[0],[0]],[[1,2,3],[0],[0],[0]],[[1],[0,2],[1,3],[2]]]
    checks=0
    for delta in [F(-1,2),F(0),F(2,3),None]:
        for K in [1,2,4]:
            r={(k,l):F((2*k+3*l)%7+1,(k+2*l)%4+1) for k in range(1,K+1) for l in range(k)}
            for seed in seeds:
                x=egf(seed,r,delta,5);y=brute(seed,r,delta,5)
                assert x==y,(delta,K,seed,x,y)
                checks+=len(x)
    print('PASS',checks,'exact weighted seed coefficients across affine shifts, RRT, cutoffs, seed shapes')
if __name__=='__main__':main()
