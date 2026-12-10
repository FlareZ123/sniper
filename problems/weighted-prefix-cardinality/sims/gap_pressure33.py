"""Exact tail-deletion pressure diagnostics; no non-UD exclusions use floats."""
from fractions import Fraction as Q
from itertools import product
import random

P=Q(2,3)
def ud(C):
 C=set(C); S={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}; seen=set()
 while S:
  if '' in S or S&C:return False
  key=frozenset(S)
  if key in seen:return True
  seen.add(key)
  S={x[len(y):] for x in S for y in C if x.startswith(y)}|{y[len(x):] for x in S for y in C if y.startswith(x)}
 return True

def data(C,p=P):
 out=[]
 for w in C:
  x=list(map(len,w.split('b'))); assert len(x)>=2
  B=len(x)-1; out.append((x[0],x[-1],B,p**(len(w)-B)*(1-p)**B))
 return sorted(out)

def certificate(C,S,p=P):
 D=data(C,p); K=max(map(len,C)); assert min(S,default=K)>=K
 u=sum(((1-p)*p**s for s in S),Q(0)); z=[w/(1-u)**b for i,j,b,w in D]
 E=[[b for b,(i2,j2,B2,w2) in enumerate(D) if j+i2 in S] for i,j,B,w in D]
 assert all(b>a for a,row in enumerate(E) for b in row)
 v=[Q(1)]*len(D); m=[]
 for _ in range(len(D)+1):
  m.append(sum((a*b for a,b in zip(z,v)),Q(0)))
  v=[sum((z[b]*v[b] for b in row),Q(0)) for row in E]
  if not any(v):break
 assert len(m)<=len(D)
 det=1+sum(((-1)**(r+1)*x for r,x in enumerate(m)),Q(0)); pair=m[1] if len(m)>1 else Q(0)
 F=sum(x[3] for x in D); Bstar=sum(x[2]*x[3] for x in D)
 return det,1+pair-m[0],1-F-u*Bstar+pair

def tail_budget(C,p=P):
 D=data(C,p); K=max(map(len,C)); q=1-p; F=sum(x[3] for x in D); Bstar=sum(x[2]*x[3] for x in D)
 T=sum((w*w2/(1-p**K)**(B+B2)/p**(j+i2) for i,j,B,w in D for i2,j2,B2,w2 in D if j+i2>=K),Q(0))
 R=T/(q*Bstar); t=(R.numerator+R.denominator-1)//R.denominator
 t=min(t,max(0,K-1))
 return 1-F >= q*min(Bstar,Q(1,2))*p**(K+t), R, t

def main():
 rng=random.Random(33); checks=0; codes=0
 for K in range(2,8):
  pool=[''.join(x) for k in range(1,K+1) for x in product('ab',repeat=k) if 'b' in x]
  for _ in range(2500):
   C=rng.sample(pool,rng.randrange(1,min(11,len(pool))+1))
   if not ud(C):continue
   codes+=1; k=max(map(len,C)); hi=range(k,2*k-1)
   S=[s for s in hi if rng.randrange(2)]
   a,b,c=certificate(C,S)
   assert min(a,b,c)>=0,(C,S,a,b,c)
   D=data(C); F=sum(x[3] for x in D); Bstar=sum(x[2]*x[3] for x in D)
   for L in range(k,2*k):
    z=[w/(1-P**L)**B for i,j,B,w in D]
    E=[[t for t,(i2,j2,B2,w2) in enumerate(D) if j+i2>=L] for i,j,B,w in D]
    pair=sum((z[a]*z[b] for a,row in enumerate(E) for b in row),Q(0))
    assert sum(z)<=1+pair,(C,L)
    assert 1-F>=P**L*Bstar-pair
    v=[Q(1)]*len(D); m=[]
    while any(v):
     m.append(sum((x*y for x,y in zip(z,v)),Q(0)))
     v=[sum((z[b]*v[b] for b in row),Q(0)) for row in E]
    det=1+sum(((-1)**(r+1)*x for r,x in enumerate(m)),Q(0))
    assert det>=0,(C,L,det)
    checks+=1
   ok,R,t=tail_budget(C); assert ok,(C,R,t)
 print('PASS',codes,'UD dictionaries;',checks,'exact tail-deletion checks; random finite high-gap sets and aggregate bounds')
if __name__=='__main__':main()
