from fractions import Fraction as F
from math import comb
# Bernstein coefficients of score and exact count law
P=[F(a,13122) for a in [1309,3440,3624,3440,1309]]
Q=[F(a,162) for a in [17,40,48,40,17]]
assert sum(P)==sum(Q)==1
r=[p/q for p,q in zip(P,Q)]
co=[F(0)]*5
for s in range(5):
 for j in range(5-s):
  co[s+j]+=r[s]*comb(4,s)*comb(4-s,j)*(-1)**j
assert co==[F(77,81),F(4,9),-F(13,9),F(2),-F(1)]
m2=sum(P[s]*F(s*(s-1),12) for s in range(5))
m3=sum(P[s]*F(s*(s-1)*(s-2),24) for s in range(5))
assert m2==F(1211,4374) and m3==F(3,2)*m2-F(1,4)
assert m2-F(1,4)==F(705,162**2)
assert F(5,18)-m2==F(2,2187)
for N in range(2,202,2):
 a=F(1,2*N)
 assert a*N+(1-2*a)*(N//2)==F(N,2)
 assert (a*N*(N-1)+(1-2*a)*(N//2)*(N//2-1))/(N*(N-1))==F(1,4)
print("exact Bernstein score, moment identities and pairwise-iid construction verified")
