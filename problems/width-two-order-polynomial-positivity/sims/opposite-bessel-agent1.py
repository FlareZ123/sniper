#!/usr/bin/env python3
"""Exact replay of the endpoint-opposite Bessel/Laplace companion."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial
from random import Random
import sympy as sp

def mul(P, R, bounds):
    T=defaultdict(int)
    for (i,j,k,e),a in P.items():
        for (u,v,w,f),b in R.items():
            if i+u<=bounds[0] and j+v<=bounds[1] and k+w<=bounds[2]:
                T[i+u,j+v,k+w,e+f]+=a*b
    return {z:a for z,a in T.items() if a}

def kernel_coeff(A,B,C,pad,bounds):
    # X,Z,V; q=t/(1+t), with D total denominator exponent.
    P={(0,0,0,0):1}
    for S,h in [((0,1),B),((0,2),C),((1,2),A),((0,),1),((1,),1),((0,1,2),pad)]:
        if not h:continue
        base={}
        for size in range(1,len(S)+1):
            for I in combinations(S,size):
                base[tuple(int(i in I) for i in range(3))+(1,)]=(-1)**(size+1)
        R={(0,0,0,0):1};power=R.copy()
        for n in range(1,sum(bounds)+1):
            power=mul(power,base,bounds)
            if not power:break
            c=comb(h+n-1,n)
            for z,a in power.items(): R[z]=R.get(z,0)+c*a
        P=mul(P,R,bounds)
    D=A+B+C+2+pad
    return sum(Q(a*factorial(e)*factorial(D-2),factorial(D+e-1))
               for (i,j,k,e),a in P.items() if (i,j,k)==bounds)

def rook(m,n,L,R,pad):
    K=min(m,n);dp=[[1]+[0]*K for _ in range(n+1)]
    for i in range(m):
        nd=[[1]+[0]*K for _ in range(n+1)]
        for j in range(1,n+1):
            ok=L[i]<j<=n-R[i]
            for s in range(1,min(i+1,j)+1):
                nd[j][s]=dp[j][s]+nd[j-1][s]-dp[j-1][s]+ok*dp[j-1][s-1]
        dp=nd
    N=m+n+pad
    return sum(Q((-1)**s*dp[n][s],N*comb(N-1,s)) for s in range(K+1))

def dd_counterexample(A,C,k,s,t,z):
    # z represents the constant 1 after scaling; exact sign numerator.
    L=s+t+z
    return sum(comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(a+b)
               *comb(C,a)*comb(A,b)*comb(k+a+b,i+a)*s**(i+a)
               *t**(k-i+b)*L**(A+C-a-b)
               for i in range(k+1) for a in range(C+1) for b in range(A+1))

def main():
    s,t,v,a,u,w,a0,g=sp.symbols('s t v a u w a0 g',positive=True)
    D=(1/(1+s+t)-v/(1+s*v+t)-v/(1+s+t*v)+v*v/(1+(s+t)*v))/(1-v)**2
    Dpos=(s*(1+t)/(1+t+s*v)+t*(1+s)/(1+s+t*v)+1/(1+(s+t)*v))/(1+s+t)**2
    assert sp.cancel(D-Dpos)==0
    R=Dpos.subs({s:w/a,t:u/a})/a
    L=u+w
    R2=(a/(a+L*v)+u*w*v/(a+L*v)*(1/(a+u+w*v)+1/(a+w+u*v)))/(a+L)
    assert sp.cancel(R-R2)==0
    a=a0+g*v
    positive=(g+u*w*(1/(a+u+w*v)+1/(a+w+u*v))
              +a0*(w*(a+w*v)/((a+L*v)*(a+u+w*v))
                    +u*(a+u*v)/((a+L*v)*(a+w+u*v))))/((g+L)*(a+L))
    assert sp.cancel(R2.subs(sp.Symbol('a',positive=True),a)-positive)==0
    print('3 exact rational identities passed')
    rng=Random(8921);cases=0
    for _ in range(300):
        A,C=rng.randrange(1,5),rng.randrange(1,5)
        if _<220:A=C=1
        B=rng.randrange(1,6);pad=rng.randrange(7)
        p,q,k=[rng.randrange(5) for i in range(3)]
        m=p+B+q+1;n=A+k+C
        a,c,b,d=p+1,p+B+1,A,A+k+1
        val=rook(m,n,[b if i>=a else 0 for i in range(1,m+1)],
                 [n-d+1 if i<=c else 0 for i in range(1,m+1)],pad)
        expected=kernel_coeff(A,B,C,pad,(p,q,k))
        assert val==expected and (A!=1 or C!=1 or val>0),(A,B,C,pad,p,q,k,val,expected)
        cases+=1
    print(cases,'exact trivariate coefficient / rook identities passed')
    bad=dd_counterexample(1,14,29,43,64,14)
    assert bad<0
    print('Exact negative Bessel-density Taylor sign numerator:',bad)

if __name__=='__main__':main()
