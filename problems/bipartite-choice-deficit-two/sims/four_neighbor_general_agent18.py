#!/usr/bin/env python3
"""Exact Bernstein certificates for arbitrary four-mark retention >=13/20.
Run with Python 3 and SymPy. All subdivision coefficients are integers.
"""
import sympy as S
from itertools import product
from math import comb, lcm
from collections import Counter

def bernstein(expr, variables):
    P = S.Poly(expr, *variables)
    deg = P.degree_list()
    co = dict(P.terms())
    inds = product(*(range(n+1) for n in deg))
    vals = []
    for i in inds:
        vals.append(sum(c*S.prod(S.Rational(comb(k,j),comb(n,j)) if j<=k else 0
                                 for k,j,n in zip(i,jj,deg))
                        for jj,c in co.items()))
    den = lcm(*(int(v.q) for v in vals))
    return deg, [int(v*den) for v in vals]

def halves(B, deg, axis):
    # de Casteljau split at 1/2, common scale 2**deg[axis]
    n = deg[axis]
    stride = 1
    for d in deg[axis+1:]:
        stride *= d+1
    block = stride*(n+1)
    L = [0]*len(B)
    R = L.copy()
    for start in range(0,len(B),block):
        for off in range(stride):
            z = start+off
            row = [B[z+j*stride] for j in range(n+1)]
            L[z] = row[0]<<n
            R[z+n*stride] = row[n]<<n
            for j in range(1,n+1):
                row = [a+b for a,b in zip(row,row[1:])]
                L[z+j*stride] = row[0]<<(n-j)
                R[z+(n-j)*stride] = row[-1]<<(n-j)
    return L,R

def cert(expr, variables, name, expected):
    deg,B = bernstein(expr,variables)
    stack = [(B,(0,)*len(deg))]
    counts = Counter()
    depth = 0
    while stack:
        b,k = stack.pop()
        counts["visited"] += 1
        depth = max(depth,sum(k))
        if min(b)>=0:
            counts["certified"] += 1
            continue
        axis = min((i for i,n in enumerate(deg) if n), key=lambda i:k[i])
        kk = list(k)
        kk[axis] += 1
        assert sum(k)<90, (name,k,min(b))
        stack.extend((bb,tuple(kk)) for bb in halves(b,deg,axis))
    assert counts["certified"]==expected, (name,counts)
    print(name,deg,dict(counts),"depth",depth)

def main():
    s,u,p,q,t,z,v,x = S.symbols("s u p q t z v x")
    lam = S.Rational(20,7)
    B,A,C = 1-u+q,1-s+p,2-3*s+4*p
    P1 = S.Rational(11,10)*p*C*B-2*(lam*(s+u)*A*B-(1-p))
    P2 = S.Rational(11,10)*v/4*C*B*(s*s+u*u)-2*(lam*(s+u)*A*B-(1-p)*(1-q))
    for j,(P,expected) in enumerate([(P1,2),(P2,13)],1):
        P = S.factor(P.subs(q,u*u/4).subs(p,s*s*v/4).subs({s:t*z,u:t*(1-z)}))
        cert(P,(t,z,v),"cap"+str(j),expected)
    Z = S.symbols("Z")
    P3 = (1-lam*Z)*(3-Z)**2+(S.Rational(9,20)+S.Rational(11,20)*Z)*3*Z*(3-Z)+3*Z**2
    cert(P3,(Z,),"triple",3)
    M = 1-q-lam*(u+x)*(1-x)*B
    P4 = C*M-(lam*(s+u)*A*B-(1-p))
    P5 = C*M*(s*s+u*u)-s*s*(lam*(s+u)*A*B-(1-p)*(1-q))
    for j,(P,expected) in enumerate([(P4,5),(P5,8)]):
        P = S.factor(P.subs(q,u*u/4).subs(p,s*s*v*(1-v)).subs(x,s*v)
                     .subs({s:t*z,u:t*(1-z)}))
        if j:
            P = S.cancel(P/t**2)
        cert(P,(t,z,v),"badpair"+str(j+1),expected)
    print("PASS 5 exact polynomial certificates, 31 terminal boxes")

if __name__=="__main__":
    main()
