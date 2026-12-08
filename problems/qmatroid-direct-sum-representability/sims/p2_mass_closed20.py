#!/usr/bin/env python3
"""All-q conic incidence count for progression-core partners. Pure integer arithmetic."""
from math import comb
from itertools import combinations

def closed(q):
 return [(q*q-q)//2,(q**3-q)//3,(q**4-q*q)//4,(q**6-q**3-q*q+q)//6]

def mass(q):
 P=closed(q); n,b,c,_=P; L=q*q+q+1
 keys=[(0,0,0),(1,0,0),(2,0,0),(0,1,0),(0,0,1)]
 double=dict(zip(keys,[L-n,n,0,0,0]))
 split=dict(zip(keys,[comb(L-n,2),n*(L-n),comb(n,2),0,0]))
 ns=dict(zip(keys,[0,n*(q+2),n*(n-1),0,c]))
 restriction=dict(zip(keys,[comb(q+4,4),n*(comb(q+2,2)+1),comb(n,2),b*(q+1),c]))
 smooth={k:q*restriction[k]-double[k]-split[k]-ns[k] for k in keys}
 assert sum(smooth.values())==q**5-q*q-1
 def parts(N,kind):
  a,b,c,d=N
  if kind=='surface':u2=q*q+1;u3=q*q*(q*q+1)+1;v2=q**3+1
  elif kind=='double':u2=q*q+1;u3=q*q+1;v2=q**3+1
  else:u2=u3=v2=1
  return [d,c*a,comb(b,2),b*v2,comb(a,3),a*(a-1)*u2,a*u3]
 T=parts(closed(q*q),'surface'); I=[0]*7
 for kind,C,N in [('smooth',smooth,P),('split',split,[2*x for x in P]),('nonsplit',ns,[q*q,0,(q**4-q*q)//2,(q**6-q*q)//3]),('double',double,P)]:
  for k,w in C.items():
   if not w:continue
   M=[N[j]-(k[j] if j<3 else 0) for j in range(4)]
   assert min(M)>=0
   I=[x+w*y for x,y in zip(I,parts(M,kind))]
 S=[(L-n)*x+n*y for x,y in zip(parts(P,'smooth'),parts([n-1,*P[1:]],'smooth'))]
 A=[t-i+(q*q+q)*s for t,i,s in zip(T,I,S)]
 f=q*q*(q-1)*(q+1)*(53*q**8-53*q**7-18*q**6+4*q**5-18*q**4+16*q**3-5*q*q-9*q+18)
 assert f==144*sum(A)
 assert min(A)>=0
 return A

def binary():
 def prod(a,b):
  r=0
  while a:
   if a&1:r^=b
   a>>=1;b<<=1
  return r
 total=good=0
 for piv in combinations(range(7),4):
  rows=[]
  def rec(k):
   nonlocal total,good
   if k==4:
    total+=1;V=[0]
    for b in rows:V.extend([b^a for a in V])
    if len({prod(a,b) for a in range(1,8) for b in V[1:]})==105:good+=1
    return
   p=piv[k]
   for t in range(1<<p):
    if any(t>>i&1 for i in piv[:k]):continue
    rows.append((1<<p)|t);rec(k+1);rows.pop()
  rec(0)
 assert total==11811 and good==465==sum(mass(2));return total,good
if __name__=='__main__':
 for q in (2,3,4,5,7,8,9,11):print(q,mass(q),sum(mass(q)))
 print('literal binary:',binary())
