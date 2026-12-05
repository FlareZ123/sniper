#!/usr/bin/env python3
"""Agent23: uniform ellipse minimum and strict convexity, 0<r<=1/3.
Only proposal discovery uses binary floats; all acceptance tests are exact.
Python 3 standard library; no numerical packages.
"""
from fractions import Fraction as F
from math import comb

D=N=28
J,M=48,24
S=6*10**19
r,rho=F(1,3),F(4,5)
u,v=r/rho,r*rho
b=[F(0),F(1,2)]
for n in range(1,J+N+M):
    b.append(b[-1]*F(2*n-1,2*n+2))

def qcoef(k,m):
    return ((F(1) if k==0 else -b[k]) if m==0 else b[m]*b[m+k])*r**(k+2*m)

def proposal():
    # A(0)=I. The formal coefficient recurrence discovers a polynomial.
    # No correctness assumption on this floating calculation enters acceptance.
    Q=[[float(qcoef(k,(d-k)//2)) if d>=k and (d-k)%2==0 else 0.
        for d in range(D+1)] for k in range(2*N+1)]
    H=[[0.]*(D+1) for _ in range(N+1)]
    for d in range(1,D+1):
        for i in range(1,min(d,N)+1):
            if (d-i)%2: continue
            z=-float(F(16*i*i-1,4*i*i-1))*Q[i][d]
            for j in range(1,N+1):
                a=float(F(16*i*i-1,4*(i+j)**2-1))
                c=float(F(16*i*i-1,4*(i-j)**2-1))
                z-=sum((a*Q[abs(i-j)][k]+c*Q[i+j][k])*H[j][d-k]
                       for k in range(1,d))
            H[i][d]=z
    H=[[round(x*S) for x in row] for row in H]
    H[1][1]=5*S//6
    return H

H=proposal()
assert H[0]==[0]*(D+1) and H[1][1]*6==5*S
assert all(x==0 for j,row in enumerate(H) for d,x in enumerate(row)
           if d<j or (d-j)%2)
L=[F(sum(abs(x) for x in row),S) for row in H]
Hs=[[(d,x) for d,x in enumerate(row) if x] for row in H]
# Row margin for every r*x, x in [0,1], uses upper coefficient bounds.
first=F(9,10)*u+F(1,2)*u*u/(1-u)+v/2+F(1,8)*v*v/(1-v)
second=F(2,3)*4*u*u*v/(1-v)
margin=1-first-second
assert margin==F(1688,10395)>0 and 4*u>1 and F(9,4)*u<1

# Coefficients of q_k(x), rounded down at scale S, with exact l1 error.
Q=[]
for k in range(J+N+1):
    row=[]
    for m in range(M+1):
        a=qcoef(k,m)*S
        row.append((k+2*m,a.numerator//a.denominator))
    Q.append([(d,x) for d,x in row if x])
E=[F(M+1,S)+r**(2*(M+1)+k)/(4*(1-r*r)) for k in range(J+N+1)]
bounds=[]
for i in range(1,J+1):
    R=[0]*(J+2*N+2*M+1)
    ops=0
    fac=-F(16*i*i-1,4*i*i-1)
    err=abs(fac)*E[i]
    for d,vq in Q[i]:
        R[d]+=(fac.numerator*vq*S)//fac.denominator
        ops+=1
    for j in range(1,N+1):
        for k,fac in ((abs(i-j),-F(16*i*i-1,4*(i+j)**2-1)),
                      (i+j,-F(16*i*i-1,4*(i-j)**2-1))):
            err+=abs(fac)*L[j]*E[k]
            for a,x in Hs[j]:
                for d,vq in Q[k]:
                    R[a+d]+=(fac.numerator*x*vq)//fac.denominator
                    ops+=1
    # True residual coefficients at degrees 0 and 1 vanish exactly.
    # Projection to degrees >=2 cannot increase coefficient-l1 error.
    bounds.append((F(sum(abs(v) for v in R[2:])+ops,S*S)+err)/rho**i)

# Infinite tail: every term has degree >=i>=2; i^2*u^i decreases here.
a0=F(5,2)+2*sum(L[j]*r**(-j) for j in range(1,N+1))
a2=F(8,3)*sum(L[j]*r**j for j in range(1,N+1))
K=J+1
assert F(K+1,K)**2*u<1
bounds.append(u**K*(a0+a2*K*K))
Rmax=max(bounds)
assert Rmax<F(53,10**10)

# Markov/Chebyshev endpoint derivative suprema and geometric sums.
S2=rho*(1+rho)/(1-rho)**3
S4=rho*(1+11*rho+11*rho*rho+rho**3)/(1-rho)**5
err0=2*rho/(1-rho)*Rmax/margin
err1=2*S2*Rmax/margin
err2=F(2,3)*(S4-S2)*Rmax/margin

def bern1d(p):
    n=len(p)-1
    return [sum(F(comb(a,k),comb(n,k))*p[k] for k in range(a+1))
            for a in range(n+1)]

# Degree N Bernstein representation of T_j(2y-1).
T=[[F(sum((-1)**(j-k)*comb(2*j,2*k)*comb(N-j,l-k)
           for k in range(max(0,l-N+j),min(j,l)+1)),comb(N,l))
    for l in range(N+1)] for j in range(N+1)]

def tensor_lower(order):
    Y=[]
    for d in range(order,D+1):
        p=[2*sum(F(H[j][d],S)*T[j][l] for j in range(1,N+1))
           for l in range(N+1)]
        for k in range(order):
            p=[F(N-k,2)*(p[l+1]-p[l]) for l in range(len(p)-1)]
        Y.append(p)
    return min(min(bern1d([p[l] for p in Y]))
               for l in range(N+1-order))

lo1,lo2=tensor_lower(1),tensor_lower(2)
p=[F(int(d==0))+2*sum(F(H[j][d],S)*(-1)**j for j in range(1,N+1))
   for d in range(D+1)]
lo0=min(bern1d(p))
assert lo1-err1>F(202,1000)
assert lo2-err2>F(277,1000)
assert lo0-err0>F(46,1000)
print("PASS: h>0.046, h_z>0.202*x, h_zz>0.277*x^2")
print("diagnostic residual, polynomial lower bounds and errors:",
      *map(float,(Rmax,lo0,lo1,lo2,err0,err1,err2)))
