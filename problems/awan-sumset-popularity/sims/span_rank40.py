"""Exact rank diagnostic, not used as mathematical proof. Python standard library."""
from itertools import combinations, product
from collections import Counter
from math import gcd
from random import Random
from functools import cmp_to_key

def det(a,b): return a[0]*b[1]-a[1]*b[0]
def add(a,b): return a[0]+b[0],a[1]+b[1]
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def wt(d): return sum(max(0,x) for x in d)
def half(p): return 0 if p[1]>0 or (p[1]==0 and p[0]>=0) else 1
def cmp(p,q):
 if half(p)!=half(q):return half(p)-half(q)
 t=det(p,q);return -1 if t>0 else 1 if t<0 else 0
def fan_order(F):
 L=sorted(F,key=cmp_to_key(cmp)); t=next(i for i in range(len(L)) if det(L[i],L[(i+1)%len(L)])<0)
 return L[t+1:]+L[:t+1]
def sample(k,h,rng):
 H=rng.randrange(max(4,h//12),max(5,h//2))
 z=[(rng.randrange(-H,H+1),rng.randrange(-H,H+1)) for _ in range(k-1)];z.append(tuple(-sum(x[j] for x in z) for j in range(2)))
 minors=[det(a,b) for a,b in combinations(z,2)]
 if 0 in minors or gcd(*minors)!=1:return None
 a,b=max(combinations(z,2),key=lambda ab:abs(det(*ab)));D=abs(det(a,b)); X=h*(abs(a[1])+abs(b[1]))//D;Y=h*(abs(a[0])+abs(b[0]))//D
 if X*Y>2500:return None
 P={}
 for p in product(range(-X,X+1),range(-Y,Y+1)):
  if gcd(*p)!=1:continue
  d=tuple(dot(p,r) for r in z)
  if wt(d)<=h:P[p]=d
 if len(P)<4 or any(0 in d for d in P.values()):return None
 if any(len({d[i] for d in P.values()})!=len(P) for i in range(k)):return None
 return z,P
def minimum_fan(P,i):
 P={p:d for p,d in P.items() if d[i]<0}
 return {p:d for p,d in P.items() if not any(r!=p and all(max(0,x)<=max(0,y) for x,y in zip(e,d)) for r,e in P.items())}
def coeff(R,z):return tuple(v for j in range(len(z)) for v in max([(0,0)]+list(R),key=lambda p:dot(z[j],p)))
def allterms(F,z):
 out=[(1,0,coeff((p,),z),(p,)) for p in F];order=fan_order(F);a,b=order[0],order[-1]
 for p,q in combinations(F,2):
  if abs(det(p,q))!=1 or {p,q}=={a,b}:continue
  out.append((-1,1,coeff((p,q),z),(p,q)))
 for p,q in combinations(F,2):
  if abs(det(p,q))!=1 or add(p,q) not in F or {p,q}=={a,b}:continue
  out.append((1,2,coeff((p,q,add(p,q)),z),(p,q,add(p,q))))
 return out
def to_chart(v):return tuple(v[i]-v[i%2] for i in range(2,len(v)))
def rk(A):
 piv={}
 for row in A:
  v=list(map(int,row))
  for j,u in piv.items():
   if v[j]:
    a,b=u[j],v[j];v=[a*x-b*y for x,y in zip(v,u)]
    g=gcd(*v)
    if g:v=[x//g for x in v]
  j=next((i for i,x in enumerate(v) if x),None)
  if j is not None:
   g=gcd(*v);piv[j]=[x//g for x in v]
 return len(piv)
def main():
 rng=Random(4022); stats=Counter(); samples={}; total=0
 for i in range(300000):
  k=rng.choice([5,6,8,10,14]);h=rng.randrange(20,300);s=sample(k,h,rng)
  if s is None:continue
  z,P=s;F=minimum_fan(P,0)
  if len(F)<3:continue
  T=allterms(F,z);T=[t for t in T if sum(dot(t[2][2*j:2*j+2],z[j]) for j in range(k))<=h]
  X=[to_chart(t[2]) for t in T if t[0]==1];Y=[to_chart(t[2]) for t in T if t[0]==-1];x=rk(X);y=rk(Y);xy=rk(X+Y);a,b=xy-y,xy-x
  key=(a,b);stats[key]+=1;total+=1
  if key not in samples:samples[key]=(k,h,z,list(F),len(X),len(Y),x,y,xy)
  if total>=10000:break
 print('total',total,'stats',stats)
 print('residual examples',[(key,v) for key,v in samples.items() if key in [(0,0),(0,1),(1,0)]])
 print('all residual',sum(stats[key] for key in [(0,0),(0,1),(1,0)]))
 assert total==10000
 assert tuple(stats[key] for key in [(0,0),(0,1),(1,0)])==(199,560,20)
if __name__=='__main__':main()
