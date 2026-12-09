"""Exact rational PL capped-push finite-height Hall values and optimal cuts.
No external dependencies. Closed interval unions include singleton atoms.
"""
from fractions import Fraction as F
from random import Random
from bisect import bisect_right

class PL:
 def __init__(self,x,y):
  self.x=tuple(map(F,x));self.y=tuple(map(F,y));assert self.x[0]==0 and self.x[-1]==1 and all(a<b for a,b in zip(self.x,self.x[1:])) and all(0<=v<=1 for v in self.y)
  self.s=tuple((d-c)/(b-a) for a,b,c,d in zip(self.x,self.x[1:],self.y,self.y[1:]));self.b=tuple(y-m*x for x,y,m in zip(self.x,self.y,self.s))
 def __call__(self,x):
  i=min(len(self.s)-1,bisect_right(self.x,x)-1);return self.s[i]*x+self.b[i]
 def compose(self,inner):
  z=set(inner.x)
  for lo,hi,s,b in zip(inner.x,inner.x[1:],inner.s,inner.b):
   if s:z.update((v-b)/s for v in self.x[1:-1] if lo<(v-b)/s<hi)
  z=sorted(z);return PL(z,[self(inner(v)) for v in z])
 def inverse(self):
  assert all(a<b for a,b in zip(self.y,self.y[1:]));return PL(self.y,self.x)

def union(intervals):
 out=[]
 for a,b in sorted(intervals):
  assert a<=b
  if out and a<=out[-1][1]:out[-1]=(out[-1][0],max(out[-1][1],b))
  else:out.append((a,b))
 return out

def length(U):return sum(b-a for a,b in U)
def overlap(A,B):return union((max(a,c),min(b,d)) for a,b in A for c,d in B if max(a,c)<=min(b,d))
def diffmass(A,B):return length(A)-length(overlap(A,B))
def image(T,U):
 out=[]
 for a,b in U:
  ys=[T(a),T(b)]+[v for x,v in zip(T.x,T.y) if a<x<b];out.append((min(ys),max(ys)))
 return union(out)
def preimage(T,U):
 out=[]
 for lo,hi,s,b in zip(T.x,T.x[1:],T.s,T.b):
  if s:
   for a,c in U:
    p,q=sorted(((a-b)/s,(c-b)/s));p,q=max(p,lo),min(q,hi)
    if p<=q:out.append((p,q))
  elif any(a<=b<=c for a,c in U):out.append((lo,hi))
 return union(out)

def push(T,density):
 events={F(0):F(0),F(1):F(0)};atoms={}
 for a,b,c in density:
  if not c:continue
  for lo,hi,s,t in zip(T.x,T.x[1:],T.s,T.b):
   l,r=max(a,lo),min(b,hi)
   if l>=r:continue
   if not s:atoms[t]=atoms.get(t,0)+c*(r-l);continue
   u,v=sorted((s*l+t,s*r+t));e=c/abs(s);events[u]=events.get(u,0)+e;events[v]=events.get(v,0)-e
 out=[];val=F(0);zs=sorted(events)
 for a,b in zip(zs,zs[1:]):val+=events[a];assert val>=0;out.append((a,b,val))
 assert val+events[zs[-1]]==0
 return out,atoms

def mass(d):return sum((b-a)*c for a,b,c in d)
def values(T,L,make_cuts=False):
 a,b=min(T.y),max(T.y);d=[(a,b,F(1))] if a<b else [];seq=[mass(d)];sat=[]
 # Every output breakpoint is a forward image of an old breakpoint or branch endpoint.
 for k in range(L):
  p,at=push(T,d);assert mass(p)+sum(at.values())==mass(d)
  sat.append(union([(a,b) for a,b,c in p if c>=1]+[(x,x) for x in at]))
  d=[(a,b,min(c,F(1))) for a,b,c in p if c>0];seq.append(mass(d))
  assert seq[-1]<=seq[-2]
  assert len({x for a,b,c in d for x in (a,b)})<=2+(k+2)*len(T.x)
 if make_cuts:
  A=[];cost=F(0)
  for Y in reversed(sat):
   B=preimage(T,union(Y+A));assert diffmass(A,B)==0
   cost+=diffmass(image(T,B),A);A=B
  cost+=diffmass([(a,b)],A);assert cost==seq[-1],(seq,cost,T.x,T.y,L)
 return seq

def check():
 rng=Random(20261208);n=0
 for _ in range(500):
  k=rng.randrange(1,7);T=PL([F(i,k) for i in range(k+1)],[F(rng.randrange(2*k+1),2*k) for _ in range(k+1)]);L=rng.randrange(6)
  values(T,L,True);n+=1
 # Explicit non-Markov conjugate skew tent, exact all tested heights.
 F0=PL([0,F(2,3),1],[0,1,0]);h=PL([0,F(1,8),1],[0,F(1,4),1]);T=h.compose(F0.compose(h.inverse()))
 v=values(T,40);assert v==[F(6,7)+F(1,7)*F(2,3)**j for j in range(41)]
 for L in range(6):values(T,L,True)
 # Monotone expansion example from sliding-window theorem.
 T=PL([0,F(1,5),F(3,10),F(3,5),1],[F(1,5),F(3,10),F(3,5),F(4,5),1]);assert values(T,2,True)==[F(4,5),F(1,2),F(3,10)]
 print('PASS 500 arbitrary rational PL maps / exact compact dual certificates, 41 non-Markov conjugate heights, strict expansion example')

if __name__=='__main__':check()
