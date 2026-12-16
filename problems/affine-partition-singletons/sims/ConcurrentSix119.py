#!/usr/bin/env python3
"""Exact replay of the concurrent-six-double boundary and punctured-wing slopes."""
from itertools import product,combinations_with_replacement
P=17
S=list(range(1,17)); Q=[1]*16
A=[1,6,4,5,0,0]
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%17
 return c
def val(f,s):
 z=0
 for x in f[::-1]:z=(z*s+x)%17
 return z
A3=mul(mul(A,A),A)
assert A3[:4]==Q[:4]
fixed=[]
for j in range(4):fixed.append(((A3[4+j]-1)*6-sum(A[i]*fixed[j-i] for i in range(1,j+1)))%17)
assert fixed==[10,12,4,0]
triples={}
for t in combinations_with_replacement(range(17),3):
 for b in range(17):
  if b in t:continue
  m=tuple((sum(pow(x,j,17) for x in t)-pow(b,j,17))%17 for j in range(1,11))
  triples.setdefault(m[:3],[]).append((t,b,m))
pass2=0; pass3=0; survivors=[]; stats=[0]*11
for tail in product(range(17),repeat=3):
 B=fixed+list(tail)
 C=[0]*16
 for i,x in enumerate(mul(A,B)):C[i+4]=(C[i+4]+3*x)%17
 for i,x in enumerate(A3):C[i]=(C[i]-x)%17
 for i in range(16):C[i]=(C[i]+1)%17
 assert C[:8]==[0]*8
 C=[x*9%17 for x in C[8:]]
 rows={}
 for s in S[1:]:
  inv=pow(s,-4,17);m1=val(A,s)*inv%17;m2=val(B,s)*inv%17
  d=(2*m2-m1*m1)%17
  roots=[x for x in range(17) if x*x%17==d]
  if not roots:break
  x=(m1+roots[0])*9%17;y=(m1-roots[0])*9%17
  assert (pow(x,3,17)+pow(y,3,17))%17==val(C,s)*inv%17
  rows[s]=(x,y)
 else:
  pass2+=1
  m0=(val(A,1),val(B,1),val(C,1))
  for t,b,m in triples.get(m0,[]):
   pass3+=1
   for j in range(4,11):
    z=[m[j-1]]+[pow(s,4,17)*sum(pow(x,j,17) for x in rows[s])%17 for s in S[1:]]
    if any(sum(a*pow(s,-d,17) for a,s in zip(z,S))%17 for d in range(j+5,16)):break
    stats[j]+=1
   else:survivors.append((tail,t,b))
assert (pass2,pass3,len(survivors))==(3,10,0)
assert stats==[0]*11
slopes=[[len({((pow(s,-1,17) if typ==0 else pow(s,9,17))-a)*pow(s,-1,17)%17 for s in S}) for a in range(17)] for typ in (0,1)]
assert slopes==[[8]+[9]*16,[2]+[12]*16]
print("PASS",pass2,"split candidates,",pass3,"exceptional triples, zero survivors; slope maxima",*[max(x) for x in slopes])
