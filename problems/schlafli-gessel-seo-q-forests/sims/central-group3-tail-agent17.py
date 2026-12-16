#!/usr/bin/env python3
"""Exact scalar and reversal-tail bounds for the grouped q>=3 proof."""
from fractions import Fraction as F

H,N=28,300
p=F(1,3)

def partition_bound(x):
    return 1/((1-x)*(1-x*x)*(1-x**3)*(1-x**4/(1-x)))

P=partition_bound(p)
assert P<2

def A(e,k):
    return 1+p**(1+e)/(1-p)**k+P**k*p**(4+2*e)/(1-p**(5+e))

U=max(P**2*A(1,1)*A(1,2),P*A(0,1)*A(0,3),
      P**3*A(1,1)**2,P**2*A(0,2)*A(1,1))
assert U*U*P*P/(1-p)<F(9,4)**7
assert 3/(1-p)*F(4,9)**2<1

# Formal series truncated through degree N.
one=[1]+[0]*N
Pj=[one]; Rj=[one]
def mul(a,b):
    c=[0]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]):
                if y:c[i+j]+=x*y
    return c

def shift(a,j):return [0]*j+a[:N-j+1] if j<=N else [0]*(N+1)
def add(a,b):return [x+y for x,y in zip(a,b)]
def power(a,k):
    b=one
    for _ in range(k):b=mul(a,b)
    return b

def mx(*a):return [max(x) for x in zip(*a)]

for j in range(1,N+1):
    a=Pj[-1].copy();b=Rj[-1].copy()
    for n in range(j,N+1):a[n]+=a[n-j];b[n]+=Rj[-1][n-j]
    Pj.append(a);Rj.append(b)

def series(e,k,fac):
    s=one
    for j in range(1,N+1):
        d=j*j+e*j
        if d>N:break
        a=mul(mul(power(Pj[j],k),fac(j)),Pj[1])
        s=add(s,shift(a,d))
    return s

Pi,R=Pj[-1],Rj[-1]
C=lambda j:R
T=lambda j:Rj[j]
O=lambda j:one
up=mul(power(Pi,2),mul(series(1,1,C),series(1,2,T)))
diag=mul(Pi,mul(series(0,1,C),series(0,3,T)))
lo1=mul(mul(power(Pi,3),R),mul(series(1,1,C),series(1,1,O)))
lo2=mul(mul(power(Pi,2),power(R,2)),mul(series(0,2,O),series(1,1,O)))
lo3=mul(mul(power(Pi,3),power(R,2)),mul(series(1,1,O),series(1,1,O)))
low=mx(lo1,lo2,lo3)
nonlow=mx(up,diag)

# Actual product absolute coefficients also bounded by Pi^18; use a tilt to control all terms beyond N.
x=F(3,8)
assert partition_bound(x)<F(5,2)
rem=F(5,2)**18*(p/x)**(N+1)
def tail(a,b):
    h=mul(a,b)
    return sum(F(h[k])*p**k for k in range(H+1,N+1))+rem

Tuu=tail(up,up)
Tun=tail(up,nonlow)
Tdd=tail(diag,diag)
Tul=tail(up,low)
assert 3*Tuu+Tun<F(1,2)
assert 3*max(Tuu,Tun,Tdd,Tul)+Tul<1
assert Tuu+F(4,9)*Tun<F(1,10)
assert Tdd+F(4,9)*Tul<F(1,4)
assert Tuu+F(2,3)*Tun<F(1,5)

# Width bounds, including partial convolutions and prefix accumulators.
p18=power(Pi,18)
assert 13*max(p18[:H+1])<2**63
assert 10*13*3**(H+10)*2**18<2**127
print('P <=',float(P),'U <=',float(U),'high-gap factor <=',float(U*U*P*P/(1-p)))
for k,v in [('up-up',Tuu),('up-nonlower',Tun),('diag-diag',Tdd),('up-lower',Tul),('remainder',rem)]:print(k,'tail upper bound',float(v))
print('all exact rational inequalities PASS; int64 and int128 bounds PASS')
