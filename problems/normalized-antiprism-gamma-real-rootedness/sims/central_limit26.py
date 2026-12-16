#!/usr/bin/env python3
"""Exact central-diagonal coefficient checks; moment ratios are diagnostics."""
from fractions import Fraction as F
from math import factorial, log, pi


def mul(a,b,M):
    return [sum((a[i]*b[k-i] for i in range(k+1)),F(0)) for k in range(M+1)]


def divide(a,b,M):
    assert b[0]
    q=[]
    for k in range(M+1):
        q.append((a[k]-sum((b[i]*q[k-i] for i in range(1,k+1)),F(0)))/b[0])
    return q


def stirling(M):
    S=[[1]]
    for n in range(1,M+2):
        S.append([0]+[S[-1][j-1]+(j*S[-1][j] if j<n else 0) for j in range(1,n+1)])
    return S


def coefficients(N,ell,S,f):
    return [sum((i+1)**ell*f[i]*f[i+1]*S[j+1][i+1]*S[N-j+1][i+1] for i in range(min(j,N-j)+1)) for j in range(N+1)]


def verify(M=60):
    S=stirling(M); f=[factorial(i) for i in range(M+2)]
    c=[F(1,factorial(i)) if i%2==0 else F(0) for i in range(M+1)]
    c[0]+=1
    sh=[F(1,factorial(i+1)) if i%2==0 else F(0) for i in range(M+1)]
    h_num=sh[:];h_num[0]+=1
    h=divide(h_num,c,M)
    # local I= (8 sinh(z)/z+6+sinh(2z)/z)/(2(1+cosh z)^2)-I_H.
    l_num=[(8+2**(i+1))*sh[i]/2 for i in range(M+1)];l_num[0]+=3
    l=[a-b for a,b in zip(divide(l_num,mul(c,c,M),M),h)]
    for N in range(M+1):
        for ell,row in enumerate((h,l)):
            a=coefficients(N,ell,S,f)
            assert row[N]*factorial(N+1)==sum((-1)**j*v for j,v in enumerate(a)),(N,ell)
    print('PASS',2*(M+1),'exact alternating diagonal identities')
    # Exact first four parity-compatible derivatives; report normalization.
    S=stirling(400); f=[factorial(i) for i in range(402)]
    for N in (40,80,160,320,400):
        for ell in (0,1):
            a=coefficients(N,ell,S,f)
            d=[sum((-1)**j*(2*j-N)**k*v for j,v in enumerate(a)) for k in (0,2,4,6,8)]
            v=[(d[i]/d[0])*(pi/(2*N*log(N)))**(2*i) for i in range(1,5)]
            print('N',N,'ell',ell,'scaled moment ratios',*[round(x,6) for x in v])


if __name__=='__main__':
    verify()
