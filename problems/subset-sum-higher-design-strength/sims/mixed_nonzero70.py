#!/usr/bin/env python3
"""Exact diagnostics for mixed-complement highest-active and sparse fixed-fiber formulas.
The analytic proof has no finite parameter cutoff. All checks use integers/Fraction.
"""
from fractions import Fraction
from math import comb, gcd, isqrt
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def divisors(n):return [h for h in range(1,n+1) if n%h==0]
def mu(n):
    z=1
    for p in range(2,isqrt(n)+1):
        if n%p==0:
            n//=p;z=-z
            if n%p==0:return 0
    return -z if n>1 else z

def ramanujan(h,z):return sum(t*mu(h//t) for t in divisors(gcd(h,z)))
def T(d,k,i,X,y):
    if i>k:return 0
    return (k-i+d-(X-i*y)%d)//d

def F(d,N,e,g,h,u,k,X,y):
    step=e*h;i=g*h*u;q,r=divmod(k-i,step)
    if q<0:return 0
    L=N//step;M=d*L;J=k//(d*step)
    a=(-1)**q*((r+1)*C(M-2,q)-step*C(M-3,q-1))
    b=(-1)**J*C(L-1,J)*sum(d*T(d,k,i+step*j,X,y)-(k-i-step*j+1) for j in range((q+1)%d))
    return a+b

def brute_F(d,N,e,g,h,u,k,X,y):
    # Direct signed full-product expansion; no prefix compression.
    step=e*h;i=g*h*u;ans=0
    for j in range(i,k+1,step):
        for b in range((k-j)//step+1):
            ans+=(-1)**b*C(d*N//step,b)*(k-j-step*b+1)
        for b in range((k-j)//(d*step)+1):
            kk=k-d*step*b
            ans+=(-1)**b*C(N//step,b)*(d*T(d,kk,j,X,y)-(kk-j+1))
    return ans

def vector(d,N,s,k,X,z,y):
    # H=C_N. gamma(w)=zeta_s^w. CRT factor orders are independent.
    Ns=1
    while N%(Ns*s)==0:Ns*=s
    J=N//Ns; assert z%Ns
    coeff=[0]*s;g=1
    while z%g==0 and s*g<=Ns:
        for h in divisors(J):
            R=ramanujan(h,z)
            for u in range(1,s):
                phase=(-(z//g)*pow(h*u,-1,s))%s
                coeff[phase]+=g*R*F(d,N,s*g,g,h,u,k,X,y)
        g*=s
    return coeff

def bounds():
    assert Fraction(148,220)+Fraction(1,21)<1
    assert Fraction(64*6*125,220*343)+Fraction(1,21)<1
    for b in (6,7):
        c=b-1-b//5;R=12*b//5
        assert Fraction(10*(b-1)*(5*b+7),5*C(R,c))<Fraction(2,5)
    assert Fraction(7,5)*Fraction(47,37)<4
    assert Fraction(12,1225)+Fraction(1,210)<Fraction(1,7)
    assert Fraction(6,1225)+Fraction(1,420)<Fraction(1,16)
    count=0
    for s,a in product((5,7,11,13),(5,7,11,13)):
        if s==a:continue
        for L0 in (a,a*a,a*s):
            for T0 in (1,5):
                L=T0*L0
                for d in (3,5,7,11,23):
                    if d in (s,a):continue
                    M=d*L
                    for l in sorted(set((5,6,7,L0,(M-1)//2))):
                        if not 5<=l<=(M-1)//2:continue
                        b=min(l,L0);c=b-1-b//5;R=M-M//a;Rb=(d-1)*L-1
                        delta=Fraction(s-3,2) # g=1 is worst; e=s
                        h=l//a
                        for q in (l-1,l):
                            zz=q-h
                            assert c<=zz<=R-c
                            assert C(M-2,q)>=C(M//a-2,h)*C(R,c)
                            J=l//d
                            assert 3<=q-J<=Rb-3
                            assert C(M-2,q)>=C(L-1,J)*C(Rb,3)
                        tail=2*(L-1)*(s*min(L0,l+1)+Fraction((d-1)**2,2))/(delta*C(R,c))
                        err=Fraction((d-1)**2,1)/(delta*C(Rb,3))
                        assert tail+err<1,(s,a,L0,L,d,l,tail,err)
                        count+=1
    print('strict highest-active dominance margins:',count)

def formulas():
    count=0
    for d,N,s in ((3,35,5),(3,35,7),(3,175,5),(5,147,7),(7,55,5)):
        Ns=1
        while N%(Ns*s)==0:Ns*=s
        for g in divisors(Ns//s):
            e=s*g
            for h in divisors(N//Ns):
                for u in range(1,s):
                    for k in (3,e,5*e,min(6*e,(d*N-3)//2),(d*N-3)//2):
                        if not 2<=k<=(d*N-3)//2:continue
                        for X,y in ((0,2),(1,2),(d-1,d-1)):
                            assert F(d,N,e,g,h,u,k,X,y)==brute_F(d,N,e,g,h,u,k,X,y)
                            count+=1
    print('literal signed-prefix coefficient checks:',count)

def make_dp(d,N,K):
    n=d*N;crt=lambda y,w:w+N*((y-w)*pow(N,-1,d)%d)
    pts=[x for x in range(n) if x not in (0,crt(1,0))]
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for j,x in enumerate(pts,1):
        for k in range(min(j,K),0,-1):
            pre=dp[k-1];dest=dp[k]
            for i in range(n):dest[i]+=pre[(i-x)%n]
    return dp,crt

def forced(dp,n,k,target,x):
    return sum((-1)**(i-1)*dp[k-i][(target-i*x)%n] for i in range(1,k+1))

def literal():
    count=0
    for d,N,ks,targets in ((3,35,(25,37,51),((5,1),(5,7),(7,5))),
                             (3,175,(25,125),((5,5),(5,7),(7,25)))):
        dp,crt=make_dp(d,N,max(ks));n=d*N
        for k,(s,z),X,y in product(ks,targets,range(d),range(2,d)):
            lhs=[0]*s
            for w in range(N):
                lhs[-w%s]+=d*(-1)**(k-1)*forced(dp,n,k,crt(X,z),crt(y,w))
            rhs=vector(d,N,s,k,X,z,y)
            assert len({x-y for x,y in zip(lhs,rhs)})==1,(d,N,k,s,z,X,y)
            count+=1
        if N==175:
            # Fixed inactive C7 coordinate, active maximal C25 character.
            A=25;J=N//A;z=7
            for k,X,y in product((3,7,15,24),range(d),range(2,d)):
                lhs=[0]*A;rhs=[0]*A
                for w in range(A):
                    ww=w+A*((-w)*pow(A,-1,J)%J)
                    lhs[-w%A]+=(-1)**(k-1)*forced(dp,n,k,crt(X,z),crt(y,ww))
                for i in range(1,k+1):
                    if gcd(i,A)==1:rhs[(-z*pow(i,-1,A))%A]+=T(d,k,i,X,y)
                diff=[x-y for x,y in zip(lhs,rhs)]
                assert all(len({diff[r+5*j] for j in range(5)})==1 for r in range(5))
                count+=1
    print('literal forced-point DP Fourier checks:',count)

if __name__=='__main__':
    bounds();formulas();literal()
