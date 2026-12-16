#!/usr/bin/env python3
"""Exact finite diagnostics for the two Schur-content growth strips.
The manuscript and Lean algebra, not the finite diagnostic, prove all m,n.
Requires Python 3 and SymPy only for the independent determinant comparison.
"""
from fractions import Fraction as Q
from math import factorial, prod, comb
from collections import defaultdict
from itertools import product
import sympy as sp

def weights(lam):
    m=len(lam); L=[v+m-i-1 for i,v in enumerate(lam)]
    return [prod((Q(L[i]+1-L[j],L[i]-L[j]) for j in range(m) if j!=i),start=Q(1)) for i in range(m)]

def coeffs(m,n,reciprocal=False):
    D=2*m-1; M=m+n-1; d=m*n
    q={(0,)*m:Q(1)}; result=[Q(1)]
    for k in range(d):
        nxt=defaultdict(Q)
        for lam,b in q.items():
            c=[lam[i]-i for i in range(m)]
            w=weights(lam)
            C=sum(lam[i]*(lam[i]-1-2*i)//2 for i in range(m))
            assert sum(w)==m and sum(w[i]*c[i] for i in range(m))==k
            assert sum(w[i]*c[i]**2 for i in range(m))==m*k+2*C
            G=sum(w[i]*(n-c[i])*(M-c[i]) if reciprocal else w[i]*Q(n-c[i],D+c[i]) for i in range(m))
            if reciprocal:
                assert G==m*n*M-(2*n-1)*k+2*C <= m*n*M-k
            else:
                P=prod((1-Q(1,D+c[i]) for i in range(m)),start=Q(1))
                assert G==(n+D)*(1-P)-m <= Q(m*n,D)
                if k: assert G<Q(m*n,D)
            for i in range(m):
                if not w[i] or c[i]==n: continue
                assert i==0 or lam[i]<lam[i-1]
                assert lam[i]<n and w[i]>0
                mu=lam[:i]+(lam[i]+1,)+lam[i+1:]
                r=(n-c[i])*(M-c[i]) if reciprocal else Q(n-c[i],D+c[i])
                nxt[mu]+=b*w[i]*r
        q=nxt
        result.append(sum(q.values())/factorial(k+1))
    return result

def wronskian(m,n):
    x=sp.Symbol('x')
    def p(i):
        N=n+i
        return sp.Poly(sum(comb(N+m-1,N-j)*(factorial(N)//factorial(j))*x**j for j in range(N+1)),x)
    polys=[p(i) for i in range(m)]
    f=sp.Poly(sp.Matrix([[p.diff((x,j)).as_expr() for p in polys] for j in range(m)]).det(method='domain-ge'),x)
    c=list(reversed(f.all_coeffs()))
    return [Q(t,c[0]) for t in c]

def symmetric_coeffs(a):
    # H(u,v)=f(x)f(y), with x+y=u and xy=v.
    d=len(a)-1
    S=[{(0,0):2},{(1,0):1}]
    for i in range(2,d+1):
        t=defaultdict(int)
        for (u,v),z in S[-1].items(): t[u+1,v]+=z
        for (u,v),z in S[-2].items(): t[u,v+1]-=z
        S.append(t)
    H=defaultdict(Q)
    for j in range(d+1):
        H[0,j]+=a[j]**2
        for k in range(j+1,d+1):
            for (u,v),z in S[k-j].items(): H[u,v+j]+=a[j]*a[k]*z
    return H

if __name__=='__main__':
    for m,n in product(range(1,9),repeat=2):
        a=coeffs(m,n); b=coeffs(m,n,True); d=m*n
        assert a==wronskian(m,n)
        assert b==[v/a[-1] for v in reversed(a)]
        H=symmetric_coeffs(a); Hstar=symmetric_coeffs(b)
        for l in range(d):
            e=a[1]*a[l+1]-(l+2)*(a[l+2] if l+2<=d else 0)
            es=b[1]*b[l+1]-(l+2)*(b[l+2] if l+2<=d else 0)
            assert H[l,1]==e>0 and Hstar[l,1]==es>0
            assert H[l,d-l-1]==a[-1]**2*es
        assert all(z>=0 for z in H.values())  # finite experimental fact only
        print(f'PASS m={m} n={n} degree={d} nonnegative H terms={sum(z>0 for z in H.values())}',flush=True)
