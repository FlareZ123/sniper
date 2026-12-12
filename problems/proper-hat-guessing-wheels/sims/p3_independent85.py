#!/usr/bin/env python3
"""Exact P3 endpoint/independent-set selector reduction. Arbitrary graph, q=8."""
import argparse,itertools,json
Q=range(8);pairs=list(itertools.combinations(Q,2))

def maximal_independent(G):
 independent=[m for m in range(256) if all(not (m>>a&1 and m>>b&1) for a,b in G)]
 return [m for m in independent if all(m==n or m&n!=m for n in independent)]
def build(G,mode='pair',cross=None,part=None):
 I=maximal_independent(G);K={};groups={};cl=[];n=0;sel={};forbidden={}
 def var():
  nonlocal n;n+=1;return n
 def one(v):
  cl.append(v);cl.extend([-a,-b] for a,b in itertools.combinations(v,2))
 for i in (0,2):
  for h,c in itertools.product(Q,repeat=2):
   if h==c:continue
   v=[]
   for x in Q:
    if x==h or x==c:continue
    K[i,h,c,x]=var();v.append(n)
    if cross==0 and (h<part)!=(x<part):cl.append([-n])
   groups[i,h,c]=v;one(v)
 primary=n
 for a,b in itertools.product(Q,repeat=2):
  centers=[c for c in Q if c!=a and c!=b]
  for c in centers:
   if len(I)==2:
    z=var();v=[z,-z]
   else:
    v=[var() for m in I];one(v)
   sel[a,b,c]=v
  for h in centers:
   badI=[j for j,m in enumerate(I) if not m>>h&1]
   C=[c for c in centers if c!=h]
   if mode=='aux':
    ds=[]
    for c in C:
     v=var();ds.append(v)
     # If active and chosen maximal independent set omits h, require d.
     for j in badI:cl.append([-sel[a,b,c][j],K[0,h,c,a],K[2,h,c,b],v])
    cl.extend([-u,-v] for u,v in itertools.combinations(ds,2))
   else:
    for c,d in itertools.combinations(C,2):
     hits=[K[0,h,c,a],K[2,h,c,b],K[0,h,d,a],K[2,h,d,b]]
     for j,k in itertools.product(badI,repeat=2):cl.append([-sel[a,b,c][j],-sel[a,b,d][k],*hits])
 return n,K,sel,I,cl,primary

def decode(G,K,sel,I,log):
 true={int(x) for l in open(log) if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
 def yes(j):return (j>0 and j in true) or (j<0 and -j not in true)
 T={}
 for (i,h,c,x),j in K.items():
  if yes(j):assert (i,h,(c,)) not in T;T[i,h,(c,)]=x
 for a,b in itertools.product(Q,repeat=2):
  for h in Q:
   if h in (a,b):continue
   demanded=[]
   for c in Q:
    if c in (a,b,h):continue
    chosen=[m for j,m in zip(sel[a,b,c],I) if yes(j)];assert len(chosen)==1
    if not chosen[0]>>h&1 and T[0,h,(c,)]!=a and T[2,h,(c,)]!=b:demanded.append(c)
   assert len(demanded)<=1;T[1,h,(a,b)]=demanded[0] if demanded else next(c for c in Q if c not in (a,b,h))
 for h,k in G:
  for a,c,b in itertools.product(Q,repeat=3):
   if a==c or c==b or any(x in (h,k) for x in (a,c,b)):continue
   assert any(T[i,z,v]==x for z in (h,k) for i,v,x in [(0,(c,),a),(1,(a,b),c),(2,(c,),b)])
 return T

def main():
 p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('cnf');p.add_argument('--mode',choices=['pair','aux'],default='pair');p.add_argument('--decode');p.add_argument('--cross',type=int);p.add_argument('--part',type=int);a=p.parse_args();G=[e for i,e in enumerate(pairs) if a.mask>>i&1];n,K,S,I,cl,primary=build(G,a.mode,a.cross,a.part)
 print('edges',len(G),'maxind',I,'primary',primary,'vars',n,'clauses',len(cl),flush=True)
 if a.decode:
  T=decode(G,K,S,I,a.decode)
  with open(a.cnf,'w') as f:
   for (i,h,v),x in sorted(T.items()):print(i,h,*v,x,file=f)
  print('literal PASS')
 else:
  with open(a.cnf,'w') as f:
   print('p cnf',n,len(cl),file=f)
   for c in cl:print(*c,0,file=f)
if __name__=='__main__':main()
