#!/usr/bin/env python3
"""Exact rational all-order L-convex coefficient algorithm (Agent8).

Requires SymPy for polynomial arithmetic. Optional --n N also computes
the original recurrence exactly by nonnegative packed polynomial arithmetic.
The analytic proof, not a finite numerical check, establishes the expansion.
"""
import argparse
import math
from math import factorial
import sympy as s

def series_mul(a,b,k):
    return [s.expand(sum(a[i]*b[j-i] for i in range(j+1))) for j in range(k+1)]

def series_exp0(a,k):
    assert a[0]==0
    b=[s.Integer(1)]
    for n in range(1,k+1):
        b.append(s.expand(sum(i*a[i]*b[n-i] for i in range(1,n+1))/n))
    return b

def series_inv(a,k):
    b=[s.S.One/a[0]]
    for n in range(1,k+1):
        b.append(s.expand(-sum(a[i]*b[n-i] for i in range(1,n+1))/a[0]))
    return b

def exps(a,k):
    return [s.sympify(a)**j/factorial(j) for j in range(k+1)]

def exact_amplitude(k):
    y=s.Symbol('y')
    # Bernoulli convention t/(exp(t)-1): B_1=-1/2.
    bern=lambda j: s.bernoulli(j) if j!=1 else -s.Rational(1,2)
    L=[s.Integer(0)]*(k+1)
    for d in range(1,k+2):
        for j in range(k+2-d):
            L[d-1+j]+=2*y**d*bern(j)*s.Integer(d)**(j-2)/factorial(j)
    for a in range(1,(k+2)//2+1):
        for j in range(k+2-2*a):
            for h in range(k+2-2*a-j):
                L[2*a-1+j+h]+=((-1)**(a+1)*y**(2*a)*bern(j)
                     *s.Integer(2*a)**(j-1)/a/factorial(j)
                     *s.Integer(-a)**h/factorial(h))
    L=list(map(s.expand,L))
    assert L[0]==2*y
    den=[s.Integer(1)]+[s.Integer(0)]*k
    for j in range(2,k+1):
        den[j]=(-1)**(j-2)*y*y/factorial(j-2)
        den[j]=s.sympify(den[j])
    Q=series_mul(series_exp0([s.Integer(0)]+[-v for v in L[1:]],k),
                 series_inv(den,k),k)
    R=[s.Integer(0)]
    for j in range(k):
        p=s.Poly(Q[j],y)
        I=sum(c*s.factorial(d[0]+1)/2**(d[0]+2) for d,c in p.terms())
        R.append(I)
    B=[s.Integer(0)]*(k+1)
    for m in range(k+1):
        a=exps(-s.Rational(m*(m-1),2),k)
        for i in range(1,m+1):
            num=[0]+[-s.Integer(-i)**j/factorial(j) for j in range(1,k+1)]
            den=[s.Integer(2)]+[s.Integer(-(2*i+1))**j/factorial(j)
                                  for j in range(1,k+1)]
            a=series_mul(a,series_mul(num,series_inv(den,k),k),k)
        B=[s.expand(x+(-1)**m*v) for x,v in zip(B,a)]
    C=series_mul([0]+[-s.Integer(-1)**j/factorial(j)
                        for j in range(1,k+1)],R,k)
    sech=series_inv([s.Rational(1,2)**j/factorial(j) if j%2==0 else 0
                     for j in range(k+1)],k)
    A=series_mul(series_mul(exps(s.Rational(1,3),k),sech,k),
                 series_mul(B,[1]+[-x for x in C[1:]],k),k)
    return R,B,A

def gaussian_moments(beta,J):
    u=s.Symbol('u')
    N=2*J
    F=series_mul([s.binomial(beta,i)*(-s.I*u)**i for i in range(N+1)],
                 series_exp0([0]+[s.I**(a+2)*u**(a+2)
                                   for a in range(1,N+1)],N),N)
    out=[]
    for j in range(J+1):
        p=s.Poly(F[2*j],u)
        assert all(d[0]%2==0 for d,c in p.terms())
        M=sum(c*s.factorial(d[0])/(4**(d[0]//2)*s.factorial(d[0]//2))
              for d,c in p.terms())
        out.append(s.simplify(M))
    return out

def coefficients(k):
    gamma=s.Symbol('gamma',positive=True)
    R,B,A=exact_amplitude(k)
    moments=[gaussian_moments(s.Rational(3,2)+m,k-m) for m in range(k+1)]
    d=[s.expand(sum(A[m]*moments[m][j-m]/gamma**(j-m)
                    for m in range(j+1))) for j in range(k+1)]
    expect_R=[0,s.Rational(1,4),-s.Rational(1,8),s.Rational(17,48),
              -s.Rational(35,48)]
    expect_B=[1,-s.Rational(1,2),0,s.Rational(7,24),-s.Rational(5,8)]
    expect_A=[1,-s.Rational(1,6),-s.Rational(35,72),
              s.Rational(755,1296),-s.Rational(29375,31104)]
    for got,expected in [(R,expect_R),(B,expect_B),(A,expect_A)]:
        assert got[:min(len(expected),k+1)]==expected[:k+1]
    expected_d=[1,-s.Rational(1,6)-3/(2*gamma),
          -s.Rational(35,72)+1/(2*gamma)+3/(4*gamma**2),
          s.Rational(755,1296)+175/(72*gamma)-5/(8*gamma**2)]
    for i in range(min(k+1,len(expected_d))):
        assert s.simplify(d[i]-expected_d[i])==0
    return gamma,R,B,A,d

def poly_product(N):
    P=[1]+[0]*N
    for j in range(1,N+1):
        for _ in range(3):
            for i in range(j,N+1):
                P[i]+=P[i-j]
        if j>=3 and j%2:
            for i in range(N,j-1,-1):
                P[i]+=P[i-j]
    return P

def packed_lconvex(N):
    # g_k, h_k are coefficient-monotone in k: the recurrence
    # (1-q^k)g_k=2g_(k-1)-g_(k-2)+q^(k-1)g_(k-2)
    # preserves g_k>=g_(k-1)>=0. Same for h, and h-g.
    # Since h_k q^k is a positive summand of H(q,q), every relevant
    # coefficient of h,g and their finite partition convolution is <=P_N.
    # Thus 3 extra digit bits suffice for every partial sum. Carries in
    # higher discarded coefficients cannot propagate to lower degrees.
    P=poly_product(N)
    bits=P[-1].bit_length()+3
    def mask(n): return (1<<(bits*(n+1)))-1
    def divgeom(x,j,n):
        m=mask(n); x&=m
        while j<=n:
            x=(x+(x<<(bits*j)))&m
            j*=2
        return x
    finite=1; L=1; B=0; g0=h0=1; gprev=hprev=0
    for k in range(1,N+1):
        n=N-k; m=mask(n)
        if k==1:
            g=divgeom(1,1,n); h=2*g
        else:
            g=divgeom(((2*(g0&m)-(gprev&m))+((gprev&m)<<(bits*(k-1))))&m,k,n)
            h=divgeom(((2*(h0&m)-(hprev&m))+((hprev&m)<<(bits*(k-1))))&m,k,n)
        L+=((g*finite)&m)<<(bits*k)
        B+=((h*finite)&m)<<(bits*k)
        finite=divgeom(finite,k,n)
        gprev,g0=g0,g; hprev,h0=h0,h
    def unpack(x):
        m=(1<<bits)-1
        return [(x>>(bits*j))&m for j in range(N+1)]
    L,B=unpack(L),unpack(B)
    assert all(0<=2*L[i]<=B[i]<=P[i] for i in range(1,N+1))
    known=[1,1,2,6,15,35,76,156,310,590]
    assert L[:len(known)]==known[:N+1]
    return L

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--order",type=int,default=4)
    parser.add_argument("--n",type=int,default=0)
    args=parser.parse_args()
    assert args.order>=0 and args.n>=0
    gamma,R,B,A,d=coefficients(args.order)
    print("R/H:",R)
    print("Bonferroni amplitude:",B)
    print("Full amplitude:",A)
    for j,c in enumerate(d):
        print("d_"+str(j),"=",c)
    print("PASS exact rational formal amplitudes and Gaussian moments")
    if args.n:
        L=packed_lconvex(args.n)
        g=13*math.pi**2/24
        c=[float(x.subs(gamma,g))*g**(j/2) for j,x in enumerate(d)]
        for n in [250,500,1000,2000,4000,8000]:
            if n>args.n: continue
            lead=(13*math.sqrt(2)/768)*n**(-1.5)*math.exp(2*math.sqrt(g*n))
            x=L[n]/lead
            print(n,"scaled residuals:",
                  [n**(j/2)*(x-sum(c[i]*n**(-i/2) for i in range(j)))
                   for j in range(1,len(c))])
        print("PASS exact recurrence, positive comparisons through degree",args.n)
