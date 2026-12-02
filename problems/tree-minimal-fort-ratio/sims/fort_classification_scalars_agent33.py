#!/usr/bin/env python3
"""Independent exact outward rational checks for Agent4 norm induction."""
from fractions import Fraction as Q
l=Q(132471795724474,10**14); u=Q(132471795724475,10**14)
assert l**3-l-1<0<u**3-u-1
h=1/l;r=h*h;s=h**3;d=2*u+r;dl=2*l+1/u**2
pi1=l/d;pi2=1/(u*u*d);c=u*u/dl
q=Q(993,1000); beta=Q(9961,10000);K=Q(5,2)
assert pi1>Q(1,4) and r*r/pi1+s*s/pi2<Q(49,25)
assert h<q<1 and q*Q(100001,100000)+2*r*h**77/(1-h)**2<Q(999,1000)
assert Q(160,159)<l and Q(7,5)*beta**159+2*r*159*h**83<Q(999,1000)
assert Q(100001,100000)*Q(999,1000)<Q(9996,10000)**2
assert c*Q(9996,10000)+2*K*h**77<Q(545,1000)
S=159*(1+(u**76-1)/76)
assert Q(160,159)**2<l and h*beta**159+(K*S+h*h*S*S/2)*h**160<Q(545,1000)
J=((0,1,1),(0,0,1),(1,0,0)); M=((1,0,0),(0,1,0),(0,0,1))
def mul(A,B):return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)) for i in range(3))
for _ in range(50):M=mul(M,J)
v=(u,h,Q(1)); w=(Q(1),h,u)
assert all(M[i][j]>Q(545,1000)*u**50*v[i]*w[j]/l**2 for i in range(3) for j in range(3))
print('PASS: independent exact norm induction, edge, centroid and path scalar margins')
