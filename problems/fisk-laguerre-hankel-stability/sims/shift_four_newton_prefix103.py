#!/usr/bin/env python3
"""Exact uniform coefficient-prefix certificate for the Fisk shift-four modulus.
The degree bounds, coefficient formulas, and interpolation justification are
proved in im-results/shift-four-modulus-agent103.md. No floating-point work.
"""
import argparse
from math import factorial

def conv(a,b,n):
    return [sum(a[i]*b[k-i] for i in range(max(0,k+1-len(b)),min(k+1,len(a)))) for k in range(n)]

def exact_div(x,d):
    q,r=divmod(x,d)
    assert r==0,(x,d)
    return q

def data(N,K):
    B=N*(N+1)
    p=[1]
    for i in range(1,min(N,K+1)+1):
        p.append(exact_div(p[-1]*2*(2*i-1)*(B-(i-1)*i),i))
    p += [0]*(K+4-len(p))
    c=[exact_div(-p[i],2*i-1) for i in range(K+4)]
    z=conv(p,p,K+4)
    d=[0,0]
    for k in range(1,K+2):
        d.append(exact_div(2*sum((2*i-k)**2*p[i]*p[k-i] for i in range(k+1)),k))
    g=[]; m=[]
    for k in range(K+1):
        G=(sum(c[i]*d[k+2-i] for i in range(k+3))
           +4*sum(i*(i+1-(k+1-i))*p[i]*d[k+1-i] for i in range(k+2))
           +sum(p[i]*z[k+1-i] for i in range(k+2))
           -(2+4*(k+1))*p[k+1]+c[k+1]+4*k*k*p[k])
        g.append(G)
        if k<2:
            m.append(0)
        else:
            M=8*B*sum((8*i*(k-i)-k*(k-1))*p[i]*p[k-i] for i in range(k+1))
            m.append(exact_div(M,k*(k+2)))
    assert g[:2]==[0,0]
    return g,m

def newton(values):
    a=[]
    for n,val in enumerate(values):
        rem=val-sum(a[j]*factorial(n+j)//factorial(n-j) for j in range(n))
        a.append(exact_div(rem,factorial(2*n)))
    return a

def check(K):
    vals=[data(N,K) for N in range(2*K+1)]
    for k in range(2,K+1):
        g=newton([x[0][k] for x in vals[:k+1]])
        m=newton([x[1][k] for x in vals[:k+1]])
        assert all(t>=0 for t in g) and all(t>=0 for t in m), (k,g,m)
        assert any(t>0 for t in g) and any(t>0 for t in m), (k,g,m)
        if k>=3:
            h=newton([x[0][k]*x[1][k-1]-x[0][k-1]*x[1][k] for x in vals[:2*k]])
            assert all(t>=0 for t in h), (k,h)
    print(f"PASS G and M: {K-1} polynomials each; adjacent cross-products: {K-2}; all Newton coefficients nonnegative at k<= {K}, uniform in integer N")

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("K",nargs="?",type=int,default=100)
    args=ap.parse_args()
    assert args.K>=3
    check(args.K)
