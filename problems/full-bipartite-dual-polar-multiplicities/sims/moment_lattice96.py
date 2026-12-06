#!/usr/bin/env python3
"""Exact scalar regression for Agent96's moment-polynomial/lattice theorem.
No finite tests are used as premises of the infinite analytic statements.
"""
from fractions import Fraction as F
from math import comb, prod


def mul(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out


def linprod(cs):
    out = [F(1)]
    for c in cs:
        out = mul(out, [F(1), c])
    return out


def evaluate(p, x):
    out = F(0)
    for c in reversed(p):
        out = out*x + c
    return out


def moment_poly(Q, a, m):
    ej = linprod(a*Q**(-r) for r in range(1, m+1))
    K = prod(1+a*Q**r for r in range(m))
    out = [F(0)] * (m+1)
    for j in range(m+1):
        p = linprod([-Q**(-r) for r in range(j)] +
                    [a*Q**r for r in range(m-j)])
        for i, c in enumerate(p):
            out[i] += ej[j]*c/K
    return out


def rank_polys(q, E, maxD):
    old, cur = [1], [1, E-1, 1]
    yield old
    yield cur
    for D in range(2, maxD+1):
        p = [0]*(2*D+1)
        for i,c in enumerate(cur):
            p[i] += c
            p[i+1] += (E-1)*q**(D-1)*c
            p[i+2] += c
        for i,c in enumerate(old):
            p[i+2] += (q**(D-1)-1)*(1+E*q**(D-2))*c
        yield p
        old, cur = cur, p


def check_moments():
    count = slopes = 0
    for q in (2,3,4,5,7):
        Q=F(1,q)
        for E in (2,3,4,7,9):
            a=F(1,E)
            pol=[moment_poly(Q,a,m) for m in range(9)]
            C=a*Q/((1-Q)*(a+Q))
            for m,p in enumerate(pol[1:],1):
                assert p[0] == prod(1+a*Q**(-r) for r in range(1,m+1))/prod(1+a*Q**r for r in range(m))
                assert p[1] == -C*(Q**m+Q**(-m)-2)*p[0]
                slopes+=1
            for n in range(1,9):
                p=[sum((-1)**(n-k)*comb(2*n,n-k)*(pol[abs(k)][i] if i<=abs(k) else 0)
                       for k in range(-n,n+1)) for i in range(n+1)]
                assert p[0]>0 and p[1]<0
                slopes+=1
            for D,P in enumerate(rank_polys(q,E,16)):
                V=sum(P)
                for m,p in enumerate(pol):
                    direct=sum(F(c,V)*Q**(-m*(i-D)) for i,c in enumerate(P))
                    assert evaluate(p,Q**D)==direct
                    count+=1
                for n in range(1,9):
                    direct=sum(F(c,V)*(Q**(i-D)+Q**(D-i)-2)**n for i,c in enumerate(P))
                    shifted=sum((-1)**(n-k)*comb(2*n,n-k)*evaluate(pol[abs(k)],Q**D)
                                for k in range(-n,n+1))
                    assert direct==shifted
                    count+=1
    return count,slopes


def node(Q,k):
    return Q**(-k)+Q**k-2


def check_lattice():
    residues=annihilators=0
    for q in (2,3,4,5,7,11):
        Q=F(1,q)
        for N in range(1,13):
            u=[node(Q,k) for k in range(N+1)]
            P=[F(1)]
            for r in range(1,2*N+1):
                P.append(P[-1]*(1-Q**r))
            c=[]
            for k,uk in enumerate(u):
                direct=((-1)**N)*prod(u[1:])/prod(uk-uj for j,uj in enumerate(u) if j!=k)
                exact=F(1) if k==0 else (-1)**k*(1+Q**k)*Q**(k*(k-1)//2)*P[N]**2/(P[N-k]*P[N+k])
                assert direct==exact
                assert abs(direct)<= (1 if k==0 else (1+Q**k)*Q**(k*(k-1)//2))
                c.append(direct)
                residues+=1
            for m in range(N):
                assert sum(ck*uk**m for ck,uk in zip(c,u))==0
                annihilators+=1
            for t in (F(1,3),F(2,7),F(-1,2)):
                assert t not in u
                fn=t*prod(1-t/uk for uk in u[1:])
                assert sum(ck/(t-uk) for ck,uk in zip(c,u))==1/fn
                residues+=1
    return residues,annihilators


if __name__=='__main__':
    print('finite moments and slopes:',check_moments())
    print('lattice residues and zero moments:',check_lattice())
    print('PASS')
