#!/usr/bin/env python3
"""Exact polynomial continuation and reflected Gram identities (Fraction only)."""
from fractions import Fraction as F
from math import comb, factorial

def rising(x,k):
    p=F(1)
    for i in range(k):p*=x+i
    return p

def falling(x,k):
    p=F(1)
    for i in range(k):p*=x-i
    return p

def choose(x,k):return falling(x,k)/factorial(k)

def insertion(a,b,c,N):
    d=a+b+c; row=[F(1)];out=[F(1)]
    for j in range(1,N+1):
        g=[x*choose(j*d-h-b+a,a) for h,x in enumerate(row)]
        row=[comb(k+b,b)*sum((g[h]*rising(c,h+b-k)/factorial(h+b-k) for h in range(max(0,k-b),len(g))),F(0)) for k in range(j*b+1)]
        out.append(sum(row))
    return out

def residue(a,b,c,N):
    d=a+b+c; q=a+c+1; P=[F(1)]; polys=[P]; out=[F(1)]
    for n in range(N):
        m=q+n*d;Q=[F(0)]*(len(P)+b)
        for k,v in enumerate(P):
            for ell in range(b+1):
                Q[k+b-ell]+=v*(-1)**ell*comb(b,ell)*rising(m-k,a+ell)/(factorial(a)*factorial(b))
        P=Q;polys.append(P)
        t=d*(n+2)+1
        out.append(sum(v*falling(t,k) for k,v in enumerate(P)))
    return out,polys

def product(P,Q):
    R=[F(0)]*(len(P)+len(Q)-1)
    for i,p in enumerate(P):
        for j,q in enumerate(Q):R[i+j]+=p*q
    return R

def reflected(s,k,N):
    P=[F(1)];polys=[P]
    for n in range(N):
        r=k*(n+1)+s-1;Q=[F(0)]*(len(P)+s)
        for i,v in enumerate(P):
            for ell in range(s+1):
                Q[i+s-ell]+=v*(-1)**ell*comb(s,ell)*falling(r+i,s+ell)/factorial(s)**2
        P=Q;polys.append(P)
    return polys

def normalized_gram(s,k,i,j,deriv,P):
    a,b=P[i],P[j]
    if deriv:
        a=[v*falling(k*(i+1)+s-1+l,s)/factorial(s) for l,v in enumerate(a)]
        b=[v*falling(k*(j+1)+s-1+l,s)/factorial(s) for l,v in enumerate(b)]
    t=k*(i+j+deriv+1)-1
    assert t>0
    return sum(v*rising(t,l) for l,v in enumerate(product(a,b)))

def cyclic(n):
    m=3*n; a=F(0)
    for i in range(m+1):
        for j in range(m-i+1):
            l=m-i-j
            a+=F(factorial(m),factorial(i)*factorial(j)*factorial(l))*F(2)**((i+j)%3-i%3)
    return a

if __name__=='__main__':
    tests=0;gram=0
    for a in range(1,4):
        for b in range(1,4):
            for c in [F(-13,2),F(-2),F(1,3),F(1),F(3),F(5)]:
                A,P=residue(a,b,c,8)
                assert A==insertion(a,b,c,8),(a,b,c,A)
                tests+=len(A)-1
    for s in range(1,5):
        for k in [F(1,3),F(1,2),F(1),F(3,2),F(4),F(7,3)]:
            A,P=residue(s,s,-k-2*s,12)
            Q=reflected(s,k,12)
            assert all(q==[v*(-1)**j for j,v in enumerate(p)] for p,q in zip(P,Q))
            for i in range(6):
                for j in range(6):
                    for deriv in [0,1]:
                        n=i+j+deriv
                        if k*(n+1)<=1:continue
                        assert normalized_gram(s,k,i,j,deriv,Q)==A[n],(s,k,i,j,deriv)
                        gram+=1
    assert [cyclic(n) for n in range(3)]==[1,F(165,4),F(3987,4)]
    assert cyclic(2)-cyclic(1)**2==F(-11277,16)
    print('Exact insertion/residue identities:',tests,'; reflected Gram identities:',gram,'; cyclic witness PASS')
