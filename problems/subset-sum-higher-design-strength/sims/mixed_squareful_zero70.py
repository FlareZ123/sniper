#!/usr/bin/env python3
"""Independent exact finite-margin replay and mixed-primary order-cohort diagnostic.
No author checker imported. All tests are integer or exact rational.
"""
from math import comb, gcd, isqrt
from fractions import Fraction
from itertools import product
from collections import Counter

def prime(n):
    return n>=2 and all(n%a for a in range(2,isqrt(n)+1))
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def row(n):
    v=[1]
    for i in range(1,n+1): v.append(v[-1]*(n-i+1)//i)
    return v
def at(v,i): return v[i] if 0<=i<len(v) else 0

def scalar(e,p,k,g,M,A,B):
    ans=0
    for s in range(1,e):
        if s%p==0: continue
        j,r=divmod(k-g*s,e*g)
        ans+=(-1 if j%2 else 1)*((r+1)*at(A,j)-e*g*at(B,j-1))
    return ans

def finite():
    count=0; minimum=None; where=None
    for p,D in [(5,401),(7,11),(11,5)]:
        for d in range(3,D,2):
            if d==p or not prime(d): continue
            m=d*p; E=p*p
            A,B=row(m-2),row(m-3)
            A2,B2=row(d-2),row(d-3)
            for k in range(E,(d*E-3)//2+1):
                x=scalar(p,p,k,1,m,A,B)
                z=p*scalar(p,p,k,p,d,A2,B2)
                err=4*(d-1)**2*(C(p-1,k//(p*d))+p)
                delta=(d-2)*(abs(x)-abs(z))-err
                assert x and delta>0,(p,d,k,x,z,delta)
                count+=1
                if minimum is None or delta<minimum: minimum,where=delta,(p,d,k)
    assert count==171719
    print('independent finite profiles',count,'minimum exact scaled margin',minimum,'at',where)

def phi(n): return sum(gcd(i,n)==1 for i in range(1,n+1))
def divisors(n): return [g for g in range(1,n+1) if n%g==0]
def eps(d,g,k,X,y):
    # Direct interval count, not the two-residue formula.
    a=0
    for j in range(1,(k//g)%d+1):
        i=g*j; h0=(X-i*y)%d; length=k-i+1
        T=(length+d-1-h0)//d
        a+=d*T-length
    return a

def Q(d,N,p,j,k,X,y,weights=None):
    e=p**j; L=N//e;m=d*L
    if weights is None: weights={g:phi(e*g)//phi(e) for g in divisors(L)}
    ans=0
    for g,w in weights.items():
        M=m//g
        ans+=w*scalar(e,p,k,g,M,row(M-2),row(M-3))
        J=k//(d*e*g)
        ans+=w*(-1 if J%2 else 1)*C(L//g-1,J)*(eps(d,g,k,X,y)-eps(d,p*g,k,X,y))
    return ans

def bounds():
    # These are finite base inequalities for the analytic monotonic proof.
    assert Fraction(25**5,4*3**17)+Fraction(7*75**3,4*4**12)<1
    assert Fraction(5**3*7**2,4*C(15,5))+Fraction(7,20)<1
    assert Fraction(9**5,4*C(20,7))+Fraction(7,20)<1
    assert 3*9**5>11**5
    count=0
    for p in (5,7,11,13,17,19,23,29,31):
        for L in range(p+2,130,2):
            for d in (3,5,7,11,13,17,19,23):
                m=d*L; c=L-1-L//p;n0=m//p-1; R=m-3-n0
                U=C(R,c)
                assert R>=3*c-1
                for l in (L,(L+(m-1)//2)//2,(m-1)//2):
                    h=l//p;z=l-1-h
                    assert c<=z<=R-c
                    assert C(m-3,l-1)>=C(n0,h)*U
                    count+=1
                assert Fraction(p**3*L**2,4*U)+Fraction(7,4*p)<1
    print('mixed second-scale Vandermonde profiles',count)

def literal(d,N,p,ks):
    # Literal group C_d x C_N, CRT to Z/(dN). DP on deleted ground set.
    n=d*N;K=max(ks)
    crt=lambda y,w:w+N*((y-w)*pow(N,-1,d)%d)
    pts=[x for x in range(n) if x not in (0,crt(1,0))]
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for t,x in enumerate(pts,1):
        for k in range(min(t,K),0,-1):
            prev=dp[k-1];dest=dp[k]
            for i in range(n):dest[i]+=prev[(i-x)%n]
    count=0
    for k in ks:
        for X in range(d):
            target=crt(X,0)
            for y in range(2,d):
                vals=[]
                for w in range(N):
                    x=crt(y,w)
                    vals.append(sum((-1 if i%2==0 else 1)*dp[k-i][(target-i*x)%n] for i in range(1,k+1)))
                for j in (1,2):
                    e=p**j;h=e//p; coeff=[0]*e
                    for w,v in enumerate(vals):coeff[-w%e]+=d*(-1 if k%2==0 else 1)*v
                    f=Q(d,N,p,j,k,X,y)
                    coeff[0]-=f
                    assert all(len({coeff[r+b*h] for b in range(p)})==1 for r in range(h)),(d,N,p,k,X,y,j)
                    count+=1
    print('mixed literal Fourier contrasts',count,'order',n)

if __name__=='__main__':
    finite();bounds();literal(3,175,5,[175,176,261])
