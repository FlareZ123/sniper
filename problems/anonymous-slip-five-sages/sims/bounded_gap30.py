#!/usr/bin/env python3
"""Exact all-n obstruction: an integer histogram in M[0,1]^m not in M{0,1}^m.
No external solver. Explicit doubled weights and signed kernel-row certificates.
"""
from itertools import permutations
from collections import Counter
from reconstruct30 import views
import argparse
PARITY={('L',1,2),('L',2,4),('L',3,0),('L',4,3),('A',0),('A',1),('A',3)}
TARGET=(-1,4,3)
LOW=[(1,(-1,0,4)),(-1,(0,1,2)),(1,(0,4,3)),(-1,(1,2,0)),(-1,(2,0,1)),(-1,(3,0,-1)),(-1,(4,3,0))]
HIGH=[(-1,(-1,3,2)),(-1,(-1,4,0)),(-1,(-1,4,1)),(1,(2,4,-1)),(-2,(2,4,3)),(-1,(3,0,-1)),(1,(3,0,2)),(-1,(3,2,4)),(-1,(4,0,2)),(-1,(4,1,-1))]

def all_views(n):
 return sorted([(-1,a,b) for a,b in permutations(range(n),2)]+[(a,b,-1) for a,b in permutations(range(n),2)]+list(permutations(range(n),3)))
def krow(n,v):
 a,b,c=v
 if a==-1:return {('L',b,c):1}
 if c==-1:return {('L',a,b):-1,**{('A',t):-1 for t in range(n) if t not in (a,b)}}
 return {('L',a,b):-1,('L',b,c):1,('A',a):1}
def lincomb(n,terms):
 r=Counter()
 for a,v in terms:
  for x,b in krow(n,v).items():r[x]+=a*b
 return {x:a for x,a in r.items() if a}
def construct(n):
 assert n>=5;V=all_views(n)
 zeros={v for a,v in LOW+HIGH if a>0};ones={v for a,v in LOW+HIGH if a<0}
 for t in range(5,n):ones.update({(-1,t,0),(t,0,4)})
 assert not zeros&ones
 W={}
 for v in V:
  z=sum(a for k,a in krow(n,v).items() if k in PARITY)%2
  w=2 if v in ones else 0 if v in zeros else z
  assert 0<=w<=2 and w%2==z
  W[v]=w
 return W

def certify(n,check_all=True):
 W=construct(n);extra={('A',t):1 for t in range(5,n)}
 assert W[TARGET]==1
 for s,terms in ((2,LOW),(-2,HIGH)):
  assert all(W[v]==(0 if a>0 else 2) for a,v in terms)
  assert lincomb(n,terms)=={**extra,('L',4,3):s}
 for t in range(5,n):
  terms=[(1,(t,0,4)),(1,(-1,t,0)),(-1,(-1,0,4))]
  assert lincomb(n,terms)=={('A',t):1}
  assert all(W[v]==(2 if a>0 else 0) for a,v in terms)
 # If binary lift X existed, delta=2X-W lies in the integral kernel.
 # Saturation forces 2 delta_target + T>=0 and -2 delta_target + T>=0.
 # Each extra label A_t<=0, hence T<=0 and delta_target=0, impossible.
 if check_all:
  H=[]
  for p in permutations(range(n)):
   assert not lincomb(n,[(1,v) for v in views(p)])
   z=sum(W[v] for v in views(p));assert z%2==0;H.append(z//2)
  print('n',n,'views',len(W),'seats',len(H),'half coordinates',sum(x==1 for x in W.values()),'hist range',min(H),max(H),'all exact',flush=True)
 else:print('n',n,'symbolic certificate only',flush=True)
 return W
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('n',nargs='+',type=int);p.add_argument('--symbolic-only',action='store_true');a=p.parse_args()
 for n in a.n:certify(n,not a.symbolic_only)
