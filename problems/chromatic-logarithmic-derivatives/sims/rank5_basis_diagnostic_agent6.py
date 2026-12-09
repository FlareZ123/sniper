#!/usr/bin/env python3
"""Independent exact test of the basis-resolved transport coupling on marked rank-five lifts."""
import collections, itertools, random, sys
from rank5_quotient_prepare_agent6 import REPS, coords, data

def load(path):
 f=iter(open(path).read().split());num=lambda:int(next(f));C=[]
 for _ in range(num()):
  i,p,A,R,B=[num() for _ in range(5)];s=[num() for _ in range(p)]
  for __ in range(A*p):num()
  t=[tuple(num() for _ in range(3)) for __ in range(R)]
  w=[num() for __ in range(B)];C.append((s,t,w))
 D=[]
 for _ in range(num()):
  i,k=num(),num();ls=[]
  for __ in range(k):
   j,v=num(),num();ls.append((j,v,[num() for __ in C[j][0]]))
  D.append(ls)
 return C,D

def fullpoly(T,l,r):
 M=sum(l);h=[0]*(M+1)
 for mask,k,c in T:
  a=sum(l[i] for i in range(len(l)) if mask>>i&1)-k
  assert 0<=a<=M;h[a]+=c
 for _ in range(r):
  for i in range(1,M+1):h[i]+=h[i-1]
 assert all(x>=0 for x in h)
 return h

def factor(len0,delta,L):
 m=len0-delta;low=[999]*m;high=[-1]*m
 if len0<=L:low=list(range(m));high=list(range(m))
 for a in range(max(1,len0-L),min(L,len0-1)+1):
  b=len0-a;v=sorted([b+j for j in range(a-delta)]+[a+j for j in range(b)])
  assert len(v)==m
  for j,k in enumerate(v):low[j]=min(low[j],k);high[j]=max(high[j],k)
 assert all(a<=b for a,b in zip(low,high));return low,high

def check(S,T,v,g,q,l,L,Qdata):
 G=[[i for i in range(len(S)) if g[i]==j] for j in range(len(q))]
 ll=[sum(l[i] for i in G[j]) for j in range(len(q))];M=sum(ll);d=M-4
 assert l[v]==L and all(0<a<=L for a in l)
 _,terms,_,bases=Qdata;C=fullpoly(terms,ll,4)
 # Independently obtain B from two complete rank-five Mobius evaluations.
 l1=l.copy();l2=l.copy();l1[v]=1;l2[v]=2
 h1=fullpoly(T,l1,5);h2=fullpoly(T,l2,5)
 B=[h2[i]-(h1[i] if i<len(h1) else 0) for i in range(len(h2))]
 assert all(x>=0 for x in B) and not any(B[d+1:]);B=B[:d+1]
 C0=collections.Counter();B0=collections.Counter();maxgap=0;mass=0
 # Order v first, then original groups in quotient order; within each group use index order.
 order={v:-1};order.update({i:2*j+k for j,group in enumerate(G) for k,i in enumerate(group)})
 for mask,I,E in bases:
  J=[j for j in range(len(q)) if mask>>j&1]
  F=[j for j in range(len(q)) if not(mask>>j&1) and E>>j&1]
  offset=sum(ll[j] for j in range(len(q)) if not(mask>>j&1) and not(E>>j&1))
  fmin=sum(max(0,ll[j]-L) for j in F);fmax=sum(min(ll[j],L) for j in F)
  ds=[I>>j&1 for j in J];ranges=[factor(ll[j],z,L) for j,z in zip(J,ds)]
  if any(ll[j]==z for j,z in zip(J,ds)):continue
  # Match each quotient-factor integer to the sorted list of actual lift-copy choices.
  choices=[]
  for j,z in zip(J,ds):
   if len(G[j])==1:
    a=G[j][0];c=[(k,a) for k in range(l[a]-z)]
   else:
    a,b=G[j];c=sorted([(l[b]+k,a) for k in range(l[a]-z)]+[(l[a]+k,b) for k in range(l[b])])
   assert len(c)==ll[j]-z;choices.append(c)
  for t in itertools.product(*(range(len(c)) for c in choices)):
   chosen=[choices[k][a] for k,a in enumerate(t)];bs=[v]+[a for _,a in chosen]
   X=coords([S[i] for i in bs]);assert X is not None
   # Actual external activity: a nonbasis element is active iff smallest in its fundamental circuit.
   shift=0
   for j in F:
    for i in G[j]:
     circ=[b for k,b in enumerate(bs) if X[S[i]]>>k&1]
     if any(order[b]<order[i] for b in circ):shift+=l[i]
   assert fmin<=shift<=fmax
   k0=offset+sum(t);k1=offset+shift+sum(a for a,_ in chosen)
   lo=offset+fmin+sum(ranges[k][0][a] for k,a in enumerate(t));hi=min(d,offset+fmax+sum(ranges[k][1][a] for k,a in enumerate(t)))
   assert lo<=k1<=hi and k0<=k1,(lo,k0,k1,hi)
   C0[k0]+=1;B0[k1]+=1;mass+=1;maxgap=max(maxgap,k1-k0)
 assert all(C0[k]==C[k] for k in range(len(C))) and all(B0[k]==B[k] for k in range(d+1))
 return mass,maxgap

if __name__=='__main__':
 C,D=load(sys.argv[1]);rng=random.Random(920621);cases=mass=gap=0
 for qi,ls in enumerate(D):
  Qdata=data(REPS[qi])
  for id,v,g in ls:
   S,T,W=C[id]
   for _ in range(2):
    L=rng.randrange(2,5);l=[rng.randrange(1,L+1) for a in S];l[v]=L
    a,b=check(S,T,v,g,REPS[qi],l,L,Qdata);cases+=1;mass+=a;gap=max(gap,b)
 print('coupling cases',cases,'matched coefficient units',mass,'maximum displacement',gap)
