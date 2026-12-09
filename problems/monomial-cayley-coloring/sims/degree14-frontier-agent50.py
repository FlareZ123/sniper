"""Exact three-color characters for all three degree-14 residual tuples."""
from math import comb
CASES=[
 ((-4,6,-5,4),4187,[1442,1800,2087,1759,2634,1828,2634,1759,2087,1800,1442,1925,1925],False),
 ((-1,2,-2,1),4591,[-823,-1205,855,687,-1239,1449,1231,1231,1449,-1239,687,855,-1205,-823],True),
 ((0,-1,2,0),257,[69,-61,-45,45,61,-69,-17,-17],True)
]
def mul(a,b):
 z=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):z[i+j]+=x*y
 return z
def poly(t):
 A,z,b,C=t
 q=mul([-2,0,1],[C,b,2]);q[0]+=z;q[1]+=A
 F=mul([0,-4,0,1],q);F[0]+=1
 f=[0]*15
 for j,a in enumerate(F):
  for k in range(j+1):f[7-j+2*k]+=a*comb(j,k)
 return f
for t,D,w,anti in CASES:
 f=poly(t);assert f[0]==f[-1]==2 and f==f[::-1] and sum(f)==1
 if anti:
  assert all((D+x)%2==0 for x in w)
  u=[(D+x)//2 for x in w];u=u+[D-x for x in u]
 else:u=w
 assert all(3*min(x,D-x)>=D for x in u)
 assert all(sum(a*u[(i+j)%len(u)] for j,a in enumerate(f))%D==0 for i in range(len(u)))
 print(t,'period',len(u),'denominator',D,'PASS',f)
print('All three degree-14 residual classes certified')
