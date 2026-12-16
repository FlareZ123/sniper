#!/usr/bin/env python3
"""All Petersen subdivisions of length spread <=2 through a chosen order.
Uses the exact flow and Bernstein routines in balanced-flow-census-agent1.py.
"""
import collections, importlib.util, itertools, math, sys, time
from pathlib import Path
import numpy as np
try: from balanced_flow_census_agent1 import *
except ImportError:
 path=Path(__file__).with_name('balanced-flow-census-agent1.py')
 if not path.exists():path=Path(__file__).with_name('balanced-flow-census.py')
 spec=importlib.util.spec_from_file_location('balanced',path);B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)

def chunk(h):
 codes=np.arange(3**h,dtype=np.int32);digits=np.array([(codes//3**i)%3 for i in range(h)],dtype=np.int32)
 one=np.sum((digits>0)*(1<<np.arange(h))[:,None],axis=0).astype(np.int32)
 two=np.sum((digits>1)*(1<<np.arange(h))[:,None],axis=0).astype(np.int32)
 return digits,one,two

def representatives(perms,p):
 h=p//2;dl,ol,tl=chunk(h);dh,oh,th=chunk(p-h);q=3**h;r=3**(p-h)
 ta=np.zeros((len(perms),q),np.int32);tb=np.zeros((len(perms),r),np.int32)
 for i,perm in enumerate(perms):
  for k,j in enumerate(perm):
   if k<h:ta[i]+=dl[k]*3**j
   else:tb[i]+=dh[k-h]*3**j
 seen=np.zeros(q*r,dtype=np.bool_);out=[];counts=collections.Counter()
 for code in range(q*r):
  if seen[code]:continue
  a,b=code%q,code//q;images=ta[:,a]+tb[:,b];seen[images]=True
  assert int(images.min())==code
  u=int(ol[a]|(oh[b]<<h));v=int(tl[a]|(th[b]<<h));w=u.bit_count()+v.bit_count()
  # min digit zero and max digit two; spread <=1 already certified.
  if u==(1<<p)-1 or not v:continue
  out.append((code,u,v,w));counts[w]+=1
 # Burnside for ternary strings containing both 0 and 2, by digit sum.
 totals=[0]*(2*p+1)
 for perm in perms:
  used=set();cy=[]
  for i in range(p):
   if i in used:continue
   j=i;k=0
   while j not in used:used.add(j);k+=1;j=perm[j]
   cy.append(k)
  a=[1]+[0]*(2*p);binary=[1]+[0]*p
  for d in cy:
   for i in range(2*p,d-1,-1):a[i]+=a[i-d]+(a[i-2*d] if i>=2*d else 0)
   for i in range(p,d-1,-1):binary[i]+=binary[i-d]
  # subtract strings missing 2 and missing 0, add constant all-1.
  for i in range(2*p+1):
   totals[i]+=a[i]-(binary[i] if i<=p else 0)-(binary[i-p] if i>=p else 0)+(i==p)
 assert all(t%len(perms)==0 and t//len(perms)==counts[i] for i,t in enumerate(totals))
 return out,counts

def run(maxn,slo,shi):
 G=B.kernel('petersen');E,b,mask,k,coef,pop=B.flow_terms(G);p=len(E);assert p==15 and b==6
 perms=B.edge_permutations(G,E);assert len(perms)==120
 reps,card=representatives(perms,p);print('ternary exact-spread-two orbits',len(reps),'Burnside_by_sum',sorted(card.items()),flush=True)
 maxm=maxn+b-1;counts=collections.Counter();wit=collections.Counter();t=time.monotonic()
 for s in range(slo,min(shi,maxm//p)+1):
  for code,u,v,w in reps:
   m=s*p+w;n=m-b+1
   if n>maxn:continue
   exp=s*pop[mask].astype(np.int16)+pop[mask&u]+pop[mask&v]-k
   assert exp.min()>=0 and exp.max()<m
   r=[int(x) for x in np.bincount(exp,weights=coef,minlength=m)]
   # Exact same numerator and full-interval integer certificate as balanced census.
   P=B.numerator(r,m,b);Q=B.quotient(P,b);z=B.certify(B.bernstein(Q));counts[n]+=1
   if z:
    a,d=z;assert 0<a<d and B.homogeneous(P,a,d)<=0
    wit[n]+=1;print('WITNESS','n',n,'s',s,'code',code,'at',f'{a}/{d}','lengths',[s+(u>>i&1)+(v>>i&1) for i in range(p)],'sign',(B.homogeneous(P,a,d)>0)-(B.homogeneous(P,a,d)<0),flush=True)
  print('BASE COMPLETE',s,'cumulative',sum(counts.values()),'witnesses',sum(wit.values()),'seconds',time.monotonic()-t,flush=True)
 for n in range(len(G),maxn+1):
  m=n+b-1;want=sum(card[m-s*p] for s in range(slo,shi+1) if 0<=m-s*p<=2*p);assert counts[n]==want,(n,counts[n],want)
  print('COUNT',n,counts[n],wit[n],flush=True)
 print('PASS',sum(counts.values()),'witnesses',sum(wit.values()),'seconds',time.monotonic()-t,flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]))
