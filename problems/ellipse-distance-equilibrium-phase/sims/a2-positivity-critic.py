#!/usr/bin/env python3
"""Pure standard-library rational certificate for positive ellipse a=2."""
from fractions import Fraction as F
from math import comb

r,rho=F(1,3),F(4,5)
u,v=r/rho,r*rho
N,J,M=20,40,32
# Fixed proposal only; every claimed bound is independently rationally checked.
nums=(687091655200340,287060060638063,104008027467818,36456641463667,
      12628087766228,4345075835188,1488187800924,507959032554,
      172919230387,58739994500,19919083849,6744911261,2281139488,
      770677267,260135315,87736560,29569601,9956356,3338229,1066328)
H=[F(0)]+[F(x,10**15) for x in nums]
assert len(H)==N+1

# Analytic weighted diagonal dominance: q_0>=1, q_k<0,
# |q_k|<=b_k r^k, b_1=1/2, b_k<=1/8 for k>=2.
first=F(9,10)*u+F(1,2)*u*u/(1-u)+v/2+F(1,8)*v*v/(1-v)
second=F(2,3)*4*u*u*v/(1-v)
margin=1-first-second
assert margin==F(1688,10395)>0
assert F(9,4)*u<1 and 4*u>1

# Truncated exact q_k and one-sided remainder bound.
b=[F(0),F(1,2)]
for n in range(1,M+J+N):
    b.append(b[-1]*F(2*n-1,2*n+2))
q=[];err=[]
for k in range(J+N+1):
    q.append((F(1) if k==0 else -b[k]*r**k)+
             sum((b[m]*b[m+k]*r**(2*m+k) for m in range(1,M+1)),F(0)))
    err.append(r**(2*(M+1)+k)/(4*(1-r*r)))

bounds=[]
for i in range(1,J+1):
    # R=b-AH, represented as a linear functional of the q_k.
    a=[F(0)]*(J+N+1)
    a[i]-=F(16*i*i-1,4*i*i-1)
    for j in range(1,N+1):
        a[abs(i-j)]-=H[j]*F(16*i*i-1,4*(i+j)**2-1)
        a[i+j]-=H[j]*F(16*i*i-1,4*(i-j)**2-1)
    R=sum((x*y for x,y in zip(a,q)),F(0))
    E=sum((abs(x)*y for x,y in zip(a,err)),F(0))
    bounds.append((abs(R)+E)/rho**i)

# For i>=J+1 all j<=N are below i; both u^i and i^2 u^i decrease.
i=J+1
a0=F(5,2)+2*sum((abs(H[j])*r**(-j) for j in range(1,N+1)),F(0))
b0=F(8,3)*sum((abs(H[j])*r**j for j in range(1,N+1)),F(0))
bounds.append(u**i*(a0+b0*i*i))
R=max(bounds)
assert R < F(1,1000000),float(R)
error=2*rho/(1-rho)*R/margin
assert error < F(1,20000),float(error)

# Exact Bernstein coefficients of H(acos(2y-1)/2), degree N.
# T_j(2y-1) = Re((sqrt(y)+i sqrt(1-y))^(2j)).
bern=[]
for l in range(N+1):
    x=F(1)
    for j in range(1,N+1):
        c=sum((-1)**(j-k)*comb(2*j,2*k)*comb(N-j,l-k)
              for k in range(max(0,l-N+j),min(j,l)+1))
        x+=2*H[j]*F(c,comb(N,l))
    bern.append(x)

# de Casteljau subdivisions, exact; no dependence on floating diagnostics.
def split(c):
    L=[c[0]];R=[c[-1]]
    while len(c)>1:
        c=[(x+y)/2 for x,y in zip(c,c[1:])]
        L.append(c[0]);R.append(c[-1])
    return L,R[::-1]

cells=[bern]
for _ in range(5):
    cells=[p for c in cells for p in split(c)]
lo=min(min(c) for c in cells)
assert lo > F(1,25),float(lo)
assert lo-error > F(399,10000),float(lo-error)
print('PASS: margin=',margin, 'weighted residual < 1e-6, error < 1/20000, H > 1/25')
print('Certified density h > 399/10000; diagnostics:',float(R),float(error),float(lo),float(lo-error))
