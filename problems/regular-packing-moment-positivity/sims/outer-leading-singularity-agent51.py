#!/usr/bin/env python3
"""Exact coefficient replay for the outer-width-three diagonal integral."""
from fractions import Fraction as F
from math import factorial
from collections import defaultdict
import sys

def mul(p,q):
    r=defaultdict(F)
    for i,a in p.items():
        for j,b in q.items():
            r[i+j]+=a*b
    return {i:a for i,a in r.items() if a}

def diagonal(N):
    v=[F(0)]+[F((-1)**(n-1),factorial(2*n-1)) for n in range(1,N+1)]
    f=[F(0)]+[F(2*(n+1)**(n-1),factorial(n+1))*n for n in range(1,N+1)]
    # [u^n] T(u)^2/u = 2*(n+1)^(n-2)/(n-1)!
    # equivalently 2*n*(n+1)^(n-1)/(n+1)!
    D=[{0:F(1)}]+[{1:-2*v[n]} for n in range(1,N+1)]
    D[1][2]=F(1)
    Q=[{}]
    result=[F(0)]
    for n in range(1,N+1):
        p=defaultdict(F)
        p[0]+=2*v[n]
        if n==1: p[1]-=2
        p[n]+=f[n]
        if n>=2: p[n+1]-=f[n-1]
        for j in range(1,n):
            for k,c in mul(D[j],Q[n-j]).items():p[k]-=c
        Q.append(dict(p))
        result.append(sum(c*F((k+1)**k,factorial(k+1)) for k,c in p.items()))
    return result

def leading(N):
    # Agent25's gap transfer with each top-horizontal insertion factor replaced by 1/l!.
    # All other insertion weights equal 1; retain top-degree terminal states S1=3.
    fac=[F(1,factorial(n)) for n in range(2*N+3)]
    states={(2,1):F(1)}
    out=[F(0)]
    for r in range(1,N+1):
        ns=defaultdict(F)
        for (s1,s2),c in states.items():
            for u1 in range(s2,s1+1):
                d=c*fac[s1-u1]
                for u2 in range(s2+1): ns[2+u1,1+u2]+=d
        states=ns
        out.append(sum(c for (s1,s2),c in states.items() if s1==3)/2)
    return out

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 15
    a,b=diagonal(N),leading(N)
    for n in range(1,N+1):
        assert a[n]==b[n], (n,a[n],b[n])
        print(n,a[n])
    print(f'PASS {N} exact rational diagonal-versus-gap comparisons')
