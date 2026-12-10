#!/usr/bin/env python3
"""Exact rational moment certificate and finite identity diagnostics for low quotients.
No external package, prime cutoff, floating-point, or randomized inference.
"""
from fractions import Fraction as F
from math import gcd, comb
from functools import reduce

# Euler (secant) coefficients: cosh(z)*sech(z)=1.
E={0:1}
for h in range(2,16,2):
    E[h]=-sum(comb(h,j)*E[j] for j in range(0,h,2))

def moment(m,alpha,B,G,j):
    """j! [z^j] sum e^(beta*z/l)*sinh((alpha/l-1)*z)*sech(z/(p*l)).
    B=beta^2, G=p^-2. Divide out one beta factor for even j.
    """
    return sum(
        comb(j,2*h)*E[2*h]*G**h*comb(j-2*h,v)*B**(v//2)
        *F(1,l)**(2*h+v)*(alpha/l-1)**(j-2*h-v)
        for l in range(1,2*m,2) for h in range((j+1)//2)
        for v in range((j-2*h-1)%2,j-2*h,2))

def smooth(n,L):
    """True iff n!=0 and all prime factors <=L, by exact trial division."""
    n=abs(n)
    if n==0:return False
    for a in range(2,L+1):
        while n%a==0:n//=a
    return n==1

def certify_moments():
    rows=[]
    for m in range(2,27):
        L=37*(2*m-1)//2  # q>L because k>=p(2m-1), k<=2q, p>=37.
        H=[sum(F(1,l)**j for l in range(1,2*m,2)) for j in range(5)]
        al=m/H[1]
        V=al*H[2]-H[1]
        D3=al*H[3]-H[2]
        N3=al**3*H[3]-3*al**2*H[2]+2*m
        assert N3==moment(m,al,F(0),F(0),3)
        assert D3>0 and V>0
        gd3=gcd(D3.numerator,N3.numerator)
        assert smooth(gd3,L), (m,gd3)
        g=N3/(3*D3)
        # beta=0; G=g. The m=2 case yields zero, impossible for an inverse square.
        if g==0:
            assert m==2
            gc=0
        else:
            gc=reduce(gcd,(moment(m,al,F(0),g,j).numerator for j in (5,7,9,11,13,15)))
            assert smooth(gc,L), (m,gc)
        # beta!=0; M2 forces V=0. M4 then determines B=beta^2.
        D4=al*H[4]-H[3]
        F4=sum((al/l-1)**3/l for l in range(1,2*m,2))
        gd4=gcd(V.numerator,D4.numerator)
        assert smooth(gd4,L), (m,gd4)
        B=(F4/D4-3*g)/2
        G=B+g
        assert moment(m,al,B,G,3)==0
        assert moment(m,al,B,G,4)==0
        gn=reduce(gcd,[V.numerator]+[moment(m,al,B,G,j).numerator for j in (5,6,7,8,9,10)])
        assert smooth(gn,L), (m,gn)
        rows.append((m,gd3,gc,gd4,gn))
    print('rational certificate PASS',len(rows),'rows (m,gcd3,centered gcd,gcd4,noncentered gcd)',rows,flush=True)
    return rows

def raw(k,m,X):
    """All y residues; literal triangular count, with complete i-periods."""
    out=[0]*m
    for r in range(1,k+1):
        for y in range(m):
            a=(X-r*y)%m
            if a<=k-r:out[y]+=(k-r-a)//m+1
    return out

def const(vals):
    return len(set(vals))<=1

def signed(k,q,T,inds):
    # all r odd, each length k-r+1 even
    a=[0]*q
    for r in inds:
        for i in range(k-r+1):
            for u in range(q):
                if (r*u+i-T)%q==0:a[u]+=(-1)**i
    return a

def check_identities():
    count=[0]*4
    for q in (5,7,11,13,17):
      m=2*q
      for p in (5,7,11,37,41):
        if p==q:continue
        c=comb(2*p,3)//(2*p)
        assert 2*p*c==comb(2*p,3)
        for k in range(2*q+2,min(4*q,p*q-3)+1,2):
          for X in range(m):
            T=X%q
            B=raw(k,m,X); Br=raw(k-2*q,m,X)
            A1=raw(k-q,q,T); A2=raw(k-2*q,q,T)
            expr=[B[v]-Br[v]-A1[v%q]+p*A2[v%q] for v in range(m)]
            if k<3*q:
                b=k-2*q; P=raw(b,q,T)
                vals=[expr[v]-(p-1)*P[v%q] for v in range(2,m)]
                assert const(vals),(p,q,k,X,vals)
                count[0]+=1
            elif k<4*q:
                b=k-3*q; P=raw(b,q,T); Q=raw(q-2-b,q,(-1-T)%q)
                vals=[expr[v]-c*P[v%q]-(2*p-2-c)*P[v%q]-(1-p)*Q[v%q] for v in range(2,m)]
                assert const(vals),(p,q,k,X,vals)
                count[1]+=1
            else:
                Q=raw(q-2,q,(-1-T)%q); A3=raw(q,q,T)
                vals=[expr[v]-c*A3[v%q]-(c-2*p+2)*Q[v%q] for v in range(2,m)]
                assert const(vals),(p,q,k,X,vals)
                count[2]+=1
    # Verify moment polynomial independently of signed-count derivation via literal sums
    for p,q in ((37,43),(37,101),(41,107),(53,131)):
        for k in range(p+1,min(2*q,p*7)+1,2):
            inds=range(p,k+1,2*p); m=len(inds)
            # three deterministic targets; literal counts via inverse of slope, no q-multiples
            for T in (0,q//2,q-1):
                al=F(k+1,p);beta=F(2*T-k,p);B=beta**2;G=F(1,p*p)
                for j in range(1,16):
                    # exact moments before reduction; the variable (2T-r-2i)/r
                    S=sum(F(2*T-r-2*i,r)**j*(-1)**i for r in inds for i in range(k-r+1))
                    assert S==moment(m,al,B,G,j)*(beta if j%2==0 else 1)
                    count[3]+=1
    print('identity diagnostics PASS',count,flush=True)

if __name__=='__main__':
    certify_moments()
    check_identities()
