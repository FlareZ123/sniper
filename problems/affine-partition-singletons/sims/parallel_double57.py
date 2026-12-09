#!/usr/bin/env python3
"""Local double-wing with two distinct missing good intersections; F17."""
from itertools import product,combinations_with_replacement
P=17

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%17
 return c

def evalp(a,t):
 s=0
 for x in reversed(a):s=(s*t+x)%17
 return s

def coeff(vals,d): # reduced coefficient d>0
 return -sum(v*pow(t,16-d,17) for t,v in enumerate(vals))%17

def degree(vals):
 return max((d for d in range(1,17) if coeff(vals,d)),default=0)

Q=[1]*16
m1=[0]*5+[1]
for d in [4,3,2]:
 m1[d]=(Q[10+d]-mul(mul(m1,m1),m1)[10+d])*pow(3,-1,17)%17
m1cube=mul(mul(m1,m1),m1)
assert m1cube[12:]==Q[12:]
m2=[0]*7
for d in range(6,2,-1):
 m2[d]=(m1cube[5+d]-Q[5+d]-3*mul(m1,m2)[5+d])*pow(3,-1,17)%17
print('m1',m1,'m2 high',m2,flush=True)
triples={}
for h in range(17):
 for T in combinations_with_replacement([x for x in range(17) if x!=h],3):
  ms=tuple((sum(pow(x,j,17) for x in T)-pow(h,j,17))%17 for j in [1,2,3])
  triples.setdefault(ms,[]).append((T,h))

doubles={}
for a,b in combinations_with_replacement(range(17),2):doubles[(a+b)%17,(a*a+b*b)%17]=(a,b)
counts=[0]*4
surv=[]
for m0,m1c,m2c in product(range(17),repeat=3):
 m2[:3]=[m0,m1c,m2c]
 s=mul(m1,m2);m3=[(Q[i]-m1cube[i]+(3*s[i] if i<len(s) else 0))*9%17 for i in range(16)]
 assert not any(m3[8:])
 T=[None]*17
 for t in range(2,17):
  T[t]=doubles.get((evalp(m1,t),evalp(m2,t)))
  if T[t] is None:break
 else:
  counts[0]+=1
  ends=[triples.get(tuple(evalp(a,t) for a in [m1,m2,m3]),[]) for t in [0,1]]
  if not all(ends):continue
  counts[1]+=1
  for l,r in product(*ends):
   counts[2]+=1
   def moment(t,j):
    if t<2:
     a,h=[l,r][t];return (sum(pow(x,j,17) for x in a)-pow(h,j,17))%17
    return sum(pow(x,j,17) for x in T[t])%17
   if all(degree([moment(t,j) for t in range(17)])<=j+4 for j in range(4,12)):
    counts[3]+=1;surv.append((m2[:],l,r,T[2:]))
assert counts==[3,3,34,0] and not surv
print('counts',counts,'survivors',surv,flush=True)
