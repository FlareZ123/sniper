"""Exact F17 concurrent local profile, gauge and projective complement checks."""
from itertools import combinations, product
from math import prod
p=17;N=16
R=[1,1,8,9,10,3,4,1]
def mul(a,b):
 c=[0]*16
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[(i+j)%16]=(c[(i+j)%16]+x*y)%p
 return c
def poly(a):
 z=[0]*16
 for i,x in enumerate(a):z[8+i]=x
 sq=mul(z,z);A=-sq[8]*9%p; B=-(sq[9]+2*A*a[1])*9%p;z[0]=A;z[1]=B
 return z,A,B,mul(mul(z,z),z)[8]
n=0
for a,b in product(range(p),repeat=2):
 r=[1,a,b]
 for i in range(3,8):r.append(-9*sum(r[j]*r[i-j] for j in range(1,i))%p)
 z=[0]*16
 for i,x in enumerate(r):z[8+i]=x
 zpow=[1]+[0]*15
 good=True
 for j in range(1,7):
  zpow=mul(zpow,z)
  for a0 in range(7-j):
   if zpow[(16-9-a0)%16]:good=False
 if good:
  n+=1
  assert r==[1,a,0,0,0,0,0,0] or r==[x*pow(a,i,p)%p for i,x in enumerate(R)]
assert n==33
assert poly(R)[1:]==(9,2,1)
for a in range(p):
 r=[x*pow(a,i,p)%p for i,x in enumerate(R)]
 assert poly(r)[3]==1
count=0;bad=[]
for T in combinations(range(2,17),5):
 S=[x for x in range(2,17) if x not in T];assert len(S)==10
 w=[pow(prod(t-u for u in S if u!=t)%p,-1,p) for t in S]
 for a,b in [(1,b) for b in range(p)]+[(0,1)]:
  L=[(a+b*t)%p for t in S]
  if 0 in L:continue
  C=[w_i*l%p for w_i,l in zip(w,L)]
  m1=[sum(pow(t,i,p)*pow(c,3,p) for t,c in zip(S,C))%p for i in range(6)]
  BB=[pow(l,-1,p) if b else t*t%p for l,t in zip(L,S)]
  m2=[3*sum(pow(t,i,p)*v*v*c for t,v,c in zip(S,BB,C))%p for i in range(6)]
  for q2 in {x*x%p for x in range(p)}:
   count+=1
   assert not all((x+q2*y)%p==0 for x,y in zip(m1,m2))
assert count==216216
print("F17 CONCURRENT PASS: 33 nonzero-middle profiles; 216216 split tests")
