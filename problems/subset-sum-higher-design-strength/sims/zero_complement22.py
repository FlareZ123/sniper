#!/usr/bin/env python3
"""Exact scalar and finite remainder checks for zero-complement exclusion.
All computations are integers; Fraction is used only for strict rational bounds.
"""
from math import comb, isqrt
from fractions import Fraction
from random import Random

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def prime(n):
    return n>=2 and all(n%j for j in range(2,isqrt(n)+1))

def a_sum(e,p,r):
    t=r//p
    return r*(r+1)//2 - t*(r+1)+p*t*(t+1)//2

def numerator(e,p,m,l,r):
    u=r+1; phi=e-e//p; a=a_sum(e,p,r)
    return a*(m-1)*(m-2)-(phi*e//2)*l*m-phi*l*(u*m-2*u-e*l)

def lead(e,p,m,l,r):
    n=numerator(e,p,m,l,r); den=l*(m-l-1)
    val, rem=divmod(C(m-3,l-1)*n,den)
    assert rem==0
    return (-1)**l*val

def layer_A(e,p,m,k,g):
    E=e*g; M=m//g
    l,r=divmod(k,E)
    return sum((-1)**q*((s0+1)*C(M-2,q)-E*C(M-3,q-1))
               for s in range(1,e) if s%p
               for q,s0 in [divmod(k-g*s,E)])*g

def prefix_eps(d,g,k,X,y):
    return sum((-X+g*h*y-1)%d-(k-X+g*h*(y-1))%d
               for h in range(1,(k//g)%d+1))

def Q(d,p,A,j,k,X,y):
    e=p**j; L=p**(A-j); m=d*L; val=0; g=1
    while g<=L:
        J=k//(d*e*g)
        val+=layer_A(e,p,m,k,g)+g*(-1)**J*C(L//g-1,J)*(prefix_eps(d,g,k,X,y)-prefix_eps(d,p*g,k,X,y))
        g*=p
    return val

def ratio_bounds(d,p,L,wide=False):
    m=d*L; c=L-L//p-1; R=d*(c+1)-1
    cb=L-1 if wide else (L-1)//2; RB=(d-1)*L-2
    return C(R,c),C(RB,cb)

def first_bound(d,p,L,wide=False):
    m=d*L; u,v=ratio_bounds(d,p,L,wide)
    return Fraction(m*m*p*p*L*L,4*u)+Fraction(7*m**3,4*v)

def second_bound(d,p,L,odd=False):
    u,_=ratio_bounds(d,p,L)
    c=2*p*(p-1)**2 if odd else 4*p
    return Fraction(p**4*L*L,c*u)+Fraction(7,c)

def scalar_margins():
    # Unbounded cases follow by the monotone ratios in the proof.
    assert first_bound(3,13,13)<1
    assert first_bound(5,11,11)<1
    assert first_bound(401,5,5,True)<1
    assert first_bound(11,7,7,True)<1
    assert Fraction(25**5,4*3**17)+Fraction(7*75**3,4*4**12)<1
    assert 3*25**5>27**5 and 4*25**3>27**3
    assert 15*13**6>15**6 and 4*13**3>15**3
    assert second_bound(7,5,5)<1
    assert second_bound(3,7,7)<1
    assert second_bound(3,11,11)<1
    assert second_bound(3,5,5,True)<1
    assert Fraction(25**4,4*3**19)+Fraction(7,20)<1
    assert 3*25**4>27**4 and 15*11**5>13**5
    return 13

def finite():
    count=zeros=0; survivors=[]; checked=0; exactzeros=[]
    for p,D in [(5,401),(7,11),(11,5)]:
        for d in range(3,D,2):
            if d==p or not prime(d): continue
            m=d*p; E=p*p
            for k in range(E,(d*E-3)//2+1):
                count+=1
                l,r=divmod(k,p)
                n=numerator(p,p,m,l,r)
                if n==0:
                    zeros+=1; exactzeros.append((p,d,k)); continue
                lead1=abs(lead(p,p,m,l,r))
                higher=abs(layer_A(p,p,m,k,p))
                err_n=4*(d-1)**2*(C(p-1,l//d)+p)
                if (d-2)*(lead1-higher)>err_n: continue
                survivors.append((p,d,k))
                for X in range(d):
                    checked+=1
                    assert any(Q(d,p,2,j,k,X,y)!=0 for j in (1,2) for y in range(2,d)), (p,d,k,X)
    print('finite k profiles',count,'N1 zero',zeros,'mean bound survivors',len(survivors),'direct X profiles',checked)
    print('N1 zero tuples',exactzeros)
    print('mean bound survivor tuples',survivors)
    return count,zeros,len(survivors),checked

def random_diagnostics():
    rng=Random(222)
    n=0
    for p,d,A in [(5,3,2),(5,7,2),(7,3,2),(7,5,2),(11,3,2),(5,3,3),(5,7,3),(7,3,3),(5,3,4)]:
        E=p**A
        for k in [E,(d*E-3)//2]+[rng.randint(E,(d*E-3)//2) for _ in range(100)]:
            for j in (1,2):
                e=p**j; m=d*p**(A-j); l,r=divmod(k,e)
                assert lead(e,p,m,l,r)==layer_A(e,p,m,k,1)
                n+=1
            for X in range(min(d,3)):
                assert any(Q(d,p,A,j,k,X,y) for j in (1,2) for y in range(2,d))
    print('scalar diagnostics',n)

def literal(d,p,A,ks):
    E=p**A;n=d*E;K=max(ks)
    def crt(y,w): return w+E*((y-w)*pow(E,-1,d)%d)
    points=[x for x in range(n) if x not in (0,crt(1,0))]
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for i,x in enumerate(points,1):
        for k in range(min(i,K),0,-1):
            for t in range(n): dp[k][t]+=dp[k-1][(t-x)%n]
    count=0
    for k in ks:
        for X in range(d):
            t=crt(X,0)
            for y in range(2,d):
                for j in (1,2):
                    e=p**j; h=e//p; coeff=[0]*e
                    for w in range(E):
                        x=crt(y,w)
                        coeff[-w%e]+=d*(-1)**(k-1)*sum((-1)**(i-1)*dp[k-i][(t-i*x)%n] for i in range(1,k+1))
                    q=Q(d,p,A,j,k,X,y)
                    coeff[0]-=q
                    assert all(len({coeff[r+b*h] for b in range(p)})==1 for r in range(h)),(d,p,A,k,X,y,j)
                    count+=1
    return count

if __name__=='__main__':
    print('scalar margins',scalar_margins())
    assert finite()==(171719,0,0,0)
    random_diagnostics()
    print('literal Fourier contrasts',literal(3,5,2,[25,26,29,36])+literal(5,7,2,[49,50,73,121]))
