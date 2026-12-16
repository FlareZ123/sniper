#!/usr/bin/env python3
"""Direct C4 singleton + repeated subgame, budget on surplus over 50."""
import argparse,itertools
from c4_two_shore85 import CNF,Q,PAIRS,decode

def lex_ge(C,A,B):
 # A >= B as bit strings. If equal prefix, forbid next pair 0,1.
 assert len(A)==len(B)
 prev=None
 for i,(a,b) in enumerate(zip(A,B)):
  C.add(*([-prev] if prev else []),a,-b)
  if i==len(A)-1:break
  # e iff a=b and previous prefix equal
  e=C.var()
  C.add(-e,-a,b);C.add(-e,a,-b)
  if prev:C.add(-e,prev)
  C.add(*([-prev] if prev else []),-a,-b,e)
  C.add(*([-prev] if prev else []),a,b,e)
  prev=e

def build(budget=64,mode='direct',sym='full',overlap=None,lo=30):
 C=CNF();K={};proj=[]
 for i in Q[:4]:
  for v in PAIRS:
   keep=mode=='direct' or 0 in v or v[0]==v[1]
   for a in Q:
    if a not in v and (keep or a==0):K[i,v,a]=C.var()
   if not keep:proj.append((i,v))
 primary=C.n
 for i in Q[:4]:
  for v in PAIRS:
   if (i,v) not in proj:C.small([K[i,v,a] for a in Q if a not in v],2,2)
 if overlap is not None:
  for i,S in [(0,{1,2}),(2,({3,4},{1,3},{1,2})[overlap])]:
   for a in Q[1:]:C.add(K[i,(0,0),a] if a in S else -K[i,(0,0),a])
 # Demand all proper worlds with a zero or an opposite repetition.
 for a,b,c,d in itertools.product(Q,repeat=4):
  if {a,c}&{b,d} or (0 not in (a,b,c,d) and a!=c and b!=d):continue
  keys=[(0,(b,d),a),(1,(a,c),b),(2,(b,d),c),(3,(a,c),d)]
  if all(k in K for k in keys):C.add(*(K[k] for k in keys))
 records=[]
 if mode=='project':
  for i,j,k,l in [(0,2,1,3),(1,3,0,2)]:
   for b,d in PAIRS:
    if b==d or 0 in (b,d):continue
    v=(b,d);u,w=K[i,v,0],K[j,v,0];L=[a for a in Q[1:] if a not in v]
    C.add(u,w,K[k,(0,0),b],K[l,(0,0),d]);P=[];R=[];Z=[]
    for a in L:
     p,r,z=C.var(),C.var(),C.var()
     C.andeq(p,[-w,-K[k,(a,0),b],-K[l,(a,0),d]])
     C.andeq(r,[-u,-K[k,(0,a),b],-K[l,(0,a),d]])
     C.andeq(z,[-p,-r,-K[k,(a,a),b],-K[l,(a,a),d]])
     P.append(p);R.append(r);Z.append(z)
    C.small([u]+P,0,2);C.small([w]+R,0,2);C.add(-C.total([u,w]+P+R+Z,5)[4])
    records.append((i,j,v,L,u,w,P,R,Z))
 # Sum surplus at all nonzero views. For each shore exactly 25 mandatory
 # cells; selected membership sum =25+ sum surplus indicators.
 ES=[]
 for i,j,k,l in [(0,2,1,3),(1,3,0,2)]:
  extra=[]
  for b,d in itertools.product(Q[1:],repeat=2):
   u,w=K[i,(b,d),0],K[j,(b,d),0];p,r=K[k,(0,0),b],K[l,(0,0),d]
   e,f=C.var(),C.var();C.andeq(f,[u,w]);C.add(-e,u,w);C.add(-e,p,r)
   for x,y in itertools.product((u,w),(p,r)):C.add(-x,-y,e)
   # Mandatory cells covered. (also implied by world clauses)
   C.add(p,r,u,w)
   extra.extend([e,f])
  ES.append(extra)
 maxE=budget-50
 E=C.total(ES[0],maxE+1);O=C.total(ES[1],maxE+1)
 if lo>25:C.add(E[lo-26]);C.add(O[lo-26])
 C.add(-E[maxE//2]);C.add(-O[maxE-(lo-25)]);C.add(-C.merge(E,O,maxE+1)[maxE])
 # Each individual selected-colour cost >=14 (prior exact result).
 for i in Q[:4]:
  c=C.total([K[i,v,0] for v in PAIRS if 0 not in v],max(14,budget-42+1));C.add(c[13]);C.add(-c[budget-42])
 # Sort simultaneously permutable colour signatures. Features are covariant
 # under relabelling nonzero colours, and independent of label order.
 if sym!='none':
  sig={}
  for a in Q[1:]:
   S=[K[i,(0,0),a] for i in (0,2,1,3)]
   if sym in ('diag','full'):S +=[K[i,(a,a),0] for i in (0,2,1,3)]
   if sym=='full':
    for i in (0,2,1,3):
     S+=list(reversed(C.total([K[i,(a,b),0] for b in Q[1:]],7)))
     S+=list(reversed(C.total([K[i,(b,a),0] for b in Q[1:]],7)))
   sig[a]=S
  for a in Q[1:-1]:lex_ge(C,sig[a],sig[a+1])
 print(mode,sym,'budget',budget,'primary',primary,'vars',C.n,'clauses',len(C.cl),flush=True)
 return C,K,records
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('cnf');p.add_argument('--budget',type=int,default=64);p.add_argument('--mode',choices=['direct','project'],default='direct');p.add_argument('--sym',choices=['none','repeat','diag','full'],default='full');p.add_argument('--overlap',type=int,choices=[0,1,2]);p.add_argument('--decode');a=p.parse_args();assert 60<=a.budget<=70;assert a.overlap is None or a.sym=='none','separate normalizations may conflict';C,K,R=build(a.budget,a.mode,a.sym,a.overlap)
 if a.decode:decode(a.decode,C,K,R,a.budget)
 else:C.write(a.cnf)
