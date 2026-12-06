#!/usr/bin/env python3
# Independently reconstruct A9's frozen degree-30 certificate using ordinary
# monomials in two variables, then convert to triangular Bernstein basis.
from fractions import Fraction as F
from math import comb, factorial
P=[6933502552,5937728634,7136376541,1758127658,7923722665,-46327560096,101007837954,-161228350504,146660348751,-64919712584,10839616875]
A=[F(n,10**10) for n in P]
def power_to_bern(a,l=F(0),h=F(1)):
 n=len(a)-1
 q=[sum(a[k]*comb(k,i)*l**(k-i)*(h-l)**i for k in range(i,n+1)) for i in range(n+1)]
 return [sum(q[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
assert min(power_to_bern(A))>F(2,3) and max(power_to_bern(A))<2
assert min(power_to_bern(A,F(9,10),F(1)))>F(21,10)*max(power_to_bern(A,F(0),F(1,20)))
assert min(power_to_bern(A,F(9,20),F(1,2)))>F(11,10)
# Ordinary power coefficients of a(s)a(t)a(s+t).
q={(i,j):F(0) for i in range(31) for j in range(31-i)}
for i,a in enumerate(A):
 for j,b in enumerate(A):
  for k,c in enumerate(A):
   for h in range(k+1):
    q[i+h,j+k-h]+=a*b*c*comb(k,h)
# s^u t^v has Bernstein coefficient (i)_u (j)_v/(30)_(u+v).
T=list(q)
Q={}
for i,j in T:
 Q[i,j]=sum(q[u,v]*F(comb(i,u)*comb(j,v),comb(30,u+v)*comb(u+v,u)) for u in range(i+1) for v in range(j+1))
assert len(Q)==496 and min(Q.values())>F(1,4) and max(Q.values())<3
assert all(Q[i,j]==Q[j,i] for i,j in T)
S=[(i,j) for i,j in T if i<=j]
M=[[0 for _ in S] for _ in range(32)]
r=[F(62) for _ in range(32)]
for (i,j),qij in Q.items():r[i+j+1]-=qij;r[i]-=2*qij
for h,(i,j) in enumerate(S):
 for u,v in [(i,j)] if i==j else [(i,j),(j,i)]:
  M[u+v+1][h]+=1;M[u][h]+=2
# Solve the linear system by exact forward elimination and back substitution.
H=[[F(sum(x*y for x,y in zip(M[i],M[j]))) for j in range(32)]+[r[i]] for i in range(32)]
for i in range(32):
 j=next(j for j in range(i,32) if H[j][i]); H[i],H[j]=H[j],H[i]
 for k in range(i+1,32):
  f=H[k][i]/H[i][i]
  H[k][i:]=[x-f*y for x,y in zip(H[k][i:],H[i][i:])]
z=[F(0)]*32
for i in range(31,-1,-1):z[i]=(H[i][-1]-sum(H[i][j]*z[j] for j in range(i+1,32)))/H[i][i]
c=[sum(M[i][j]*z[i] for i in range(32)) for j in range(len(S))]
assert len(S)==256 and max(map(abs,c))<F(1,30000)
for (i,j),v in zip(S,c):
 Q[i,j]+=v
 if i!=j:Q[j,i]+=v
rr=[F(0)]*32
for i,j in T:
 rr[i+j+1]+=Q[i,j];rr[i]+=2*Q[i,j]
assert rr==[F(62)]*32
l=F(1,20);eps=F(1,100);delta=F(1,30000)
gain=eps*l*l/42;err=4*delta*delta+F(4,3)*(eps*eps+2*eps*delta)*l*l
assert gain-err==F(67,262500000)>F(1,5000000)
print('PASS independent degree-30 ordinary-power reconstruction: 496 Bernstein coefficients, 256 symmetric variables, 32 marginal identities; exact gap',gain-err)
