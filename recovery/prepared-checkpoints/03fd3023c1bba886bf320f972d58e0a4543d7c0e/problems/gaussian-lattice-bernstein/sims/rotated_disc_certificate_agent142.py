#!/usr/bin/env python3
"""Exact certificate: transverse-parameter parabolas obstruct at K<0.416."""
from fractions import Fraction as F
from math import sqrt

# b_n = a_n i^n, b_n=w_n for n even, i*w_n for n odd.
# Degree 81; w_0,w_1 are adjusted exactly so Re f(i)*Im f(i)=1/2.
raw = [686988, 755000, 236843, -249092, -103053, 124108, 51531, -73359, -28921, 48927, 18038, -35699, -12333, 27799, 9080, -22672, -7073, 19112, 5743, -16503, -4808, 14510, 4119, -12938, -3592, 11667, 3177, -10618, -2843, 9739, 2568, -8992, -2339, 8350, 2146, -7793, -1981, 7306, 1840, -6877, -1717, 6496, 1609, -6157, -1515, 5853, 1433, -5580, -1360, 5334, 1295, -5111, -1238, 4910, 1187, -4728, -1143, 4563, 1104, -4414, -1072, 4280, 1044, -4161, -1023, 4058, 1008, -3970, -1001, 3901, 1004, -3853, -1020, 3833, 1052, -3849, -1100, 3905, 1128, -3941, -564, 1970]
w=[F(a,10**6) for a in raw]
y=F(585313,10**6);x=1/(2*y)
w[0]=x-sum(w[2::2]);w[1]=y-sum(w[3::2]);assert sum(w[::2])*sum(w[1::2])==F(1,2)
N=len(w)-1
b=[(a,F(0)) if n%2==0 else (F(0),a) for n,a in enumerate(w)]
def cost(c):
    p=q=F(0);s=F(0)
    for a,d in c[:0:-1]:
        p+=a;q+=d;s+=p*p+q*q
    return s
C1=cost(b)
v=[(F(0),F(0)) for _ in range(2*N+1)]
for m,(a,d) in enumerate(b):
    for n,(c,e) in enumerate(b):
        p,q=v[m+n];v[m+n]=(p+a*c-d*e,q+a*e+d*c)
C2=cost(v)

# Odd sine moments: recurrence for sin((2m+1)theta), exact division by 1+sin(theta).
M=(N+1)//2
P=[[0,1],[0,3,0,-4]]
for m in range(1,M-1):
    cur,old=P[-1],P[-2];nex=[0]*(len(cur)+2)
    for k,a in enumerate(cur):nex[k]+=2*a;nex[k+2]-=4*a
    for k,a in enumerate(old):nex[k]-=a
    P.append(nex)
I=[(F(1),F(0)),(F(0),F(2))]
for k in range(2,2*M):I.append(tuple(F(k-1,k)*a for a in I[k-2]))
A=B=F(0)
for m,p in enumerate(P):
    rem=p[:];a=d=F(0)
    for k in range(len(rem)-1,0,-1):
        q=rem[k];rem[k]-=q;rem[k-1]-=q;a+=q*I[k-1][0];d+=q*I[k-1][1]
    assert all(t==0 for t in rem[1:]);d+=2*rem[0]
    A+=(-1)**m*w[2*m+1]*a;B+=(-1)**m*w[2*m+1]*d

def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)), F(0))
    t=s+F((-1)**n,(2*n+1)*q**(2*n+1));return min(s,t),max(s,t)
a,d=atan_bounds(5,160);c,e=atan_bounds(239,60)
lo,hi=16*a-4*e,16*d-4*c
Jlo=min(A*lo+B,A*hi+B);Jhi=max(A*lo+B,A*hi+B);assert Jlo>0
# Exact strictly positive curvature and shell margin.
lam=F(1,100000);vscale=F(100001,100000)
assert 1<vscale**2<2
assert lam*(vscale*y)**2+vscale**4<4
K=(F(3,8))*((lam*vscale*C1+vscale**3*C2)/Jlo)**2
assert K < F(52,125)
print(f'degree={N}; x={float(x):.12f}, y={float(y):.12f}, lambda={float(lam):.8f}')
print(f'C1={float(C1):.12f}, C2={float(C2):.12f}, J_linear={float(Jlo):.12f}')
print(f'longitudinal={float(vscale**2):.12f}, full shell norm={sqrt(float(lam*(vscale*y)**2+vscale**4)):.12f}')
print(f'K upper={float(K):.12f} < 0.416 (exact rational check)')
