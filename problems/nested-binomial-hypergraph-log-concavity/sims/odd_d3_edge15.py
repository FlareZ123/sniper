#!/usr/bin/env python3
"""Exact Bernstein check of nine rising signs for odd t, d=3, t+1>=64.
Uses the analytic Cauchy and coefficient-tail bounds of A28's d=3 cutoff.
This adds the rising signs; it does not rerun or replace the accepted falling gate.
"""
from fractions import Fraction as Q
from math import comb, factorial
K=40
L=220
N0=64
V=(279,397,513,629,743,856,968,1079,1200)


def exp_upper(x):
    p=s=Q(1)
    for k in range(1,201):
        p*=x/k
        s+=p
    assert x < 202
    return s+p*x/201/(1-x/202)


def high(v):
    a,b=v.numerator,v.denominator
    row=[1]+[0]*K
    den=powv=1
    poly=[1]+[0]*K
    for n in range(1,L+1):
        for _ in range(3):
            for j in range(K,0,-1): poly[j]+=(n-1)*poly[j-1]
        fac=(b*n)**3
        den*=fac
        powv*=a**3
        for j in range(K+1): row[j]=row[j]*fac+(-1)**n*powv*poly[j]
    n=L+1
    assert (v/(n+1))**3*Q(n+1,n)**(2*K)<Q(1,2)
    center=[Q(x,den) for x in row]
    tail=[2*v**(3*n)*Q(1,factorial(n)**3)*Q(3*n*n,2)**j/factorial(j) for j in range(K+1)]
    return center,tail


def low(v,k):
    out=[Q(1)]+[Q(0)]*K
    p=[1]+[0]*K
    for n in range(1,K//(3-k)+1):
        for _ in range(k):
            for j in range(K,0,-1): p[j]+=(n-1)*p[j-1]
        j0=(3-k)*n
        f=(-v**3)**n/factorial(n)**k
        for j in range(K-j0+1): out[j0+j]+=f*p[j]
    return out


def bern_lower(p):
    return [sum(p[j]*Q(comb(k,j),comb(K,j)) for j in range(k+1)) for k in range(K+1)]


def positive(b,tail,depth=0):
    if min(b)>tail:
        return 1
    assert depth<9,('noncertified cell',depth,float(min(b)),float(tail))
    left=[b[0]];right=[b[-1]]
    while len(b)>1:
        b=[(x+y)/2 for x,y in zip(b,b[1:])]
        left.append(b[0]);right.append(b[-1])
    return positive(left,tail,depth+1)+positive(right[::-1],tail,depth+1)


def main():
    total=0
    for j,a in enumerate(V,2):
        v=Q(a,100)
        H,T=high(v)
        B,A=low(v,2),low(v,1)
        # lower enclosure for each Taylor coefficient on x=N0*epsilon.
        p=[(((-1)**j)*(H[k]+3*B[k]+2*A[k])-T[k])/N0**k for k in range(K+1)]
        Mhi=exp_upper(3*v/2)/(10*v)
        # 2*pi*sqrt(3)>10. Uniform Cauchy bound is 6e6*M_inf.
        tail=6000000*Mhi/2**K
        cells=positive(bern_lower(p),tail)
        total+=cells
        print('PASS rising sign',j,str(v),'Bernstein cells',cells,flush=True)
    print('PASS',len(V),'continuous rising signs,',total,'Bernstein cells',flush=True)


if __name__=='__main__':
    main()
