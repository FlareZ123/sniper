#!/usr/bin/env python3
"""Formal sufficiency identities and exact verification of weight-five census."""
from weight_four_full_agent17 import P,Q,A,B,C,prod,value,coeffs,canon,pair
from collections import defaultdict
from itertools import combinations
import argparse,math

def H(g,j):
 return sum((prod(1-prod(g[a:b]) for a,b in zip((0,)+cuts,cuts+(6,))) for cuts in combinations(range(1,6),j)),P(0))
def parity(g,h,j):
 if j==2:return (1-Q)**2*(H(g,2)-H(h,2))+Q*(H(g,4)-H(h,4))
 return (1-Q)**4*(H(g,1)-H(h,1))+Q*(1-Q)**2*(H(g,3)-H(h,3))+Q**2*(H(g,5)-H(h,5))
def symbolic():
 Qm=P({(-1,0,0,0):1});S=A*B;T=Q*A;D=Q*A**2;E=Q**2*A;F=Q**2*A**2
 families=[([A,S,S,B,A,B],[A,B,A,S,S,B]),
 ([A,B*Qm,Q,A*Qm,S,B],[A,S,B*Qm,Q,A*Qm,B]),
 ([Q,A,Q,T,D,E],[Q,A,T,Q,T,F]),
 ([Q,A,Q,D,T,E],[Q,A,T,T,Q,F])]
 for i,(g,h) in enumerate(families,1):
  assert prod(g)==prod(h)
  for j in (1,2):assert parity(g,h,j)==P(0),(i,j,parity(g,h,j))
 print('PASS all eight Laurent parity identities')
 for g,h in [((1,3,1,2,1,2),(1,1,1,2,2,3)),((1,3,3,4,1,2),(1,1,3,2,2,5))]:assert coeffs(g)==coeffs(h)
 print('PASS both isolated characteristic polynomials')
def predicted(n):
 out=set()
 if (n+1)%4==0:
  s=(n+1)//4
  for a in range(1,(s-1)//2+1):
   f=s-a;out.add(pair((a,s,s,f,a,f),(a,f,a,s,s,f)))
 if (n+2)%3==0:
  s=(n+2)//3
  for a in range(2,(s-1)//2+1):
   f=s-a;out.add(pair((a,f-1,1,a-1,s,f),(a,s,f-1,1,a-1,f)))
 if n>=10 and n%5==0:
  b=n//5-1;out.add(pair((1,b,1,b+1,2*b+1,b+2),(1,b,b+1,1,b+1,2*b+2)));out.add(pair((1,b,1,2*b+1,b+1,b+2),(1,b,b+1,b+1,1,2*b+2)))
 if n==9:out.add(pair((1,3,1,2,1,2),(1,1,1,2,2,3)))
 if n==13:out.add(pair((1,3,3,4,1,2),(1,1,3,2,2,5)))
 assert all(len(p)==2 for p in out)
 assert len(set.union(set(),*(set(p) for p in out)))==2*len(out)
 return out

def replay(path,maxn):
 actual=defaultdict(set);hash_buckets=0;false=0
 for line in open(path):
  n,*gs=line.split('|');n=int(n);gs=[tuple(map(int,g.split())) for g in gs];hash_buckets+=1;fibres=defaultdict(set)
  for g in gs:
   assert len(g)==6 and min(g)>=1 and sum(g)==n+1 and canon(g)==g
   fibres[value(g)].add(g)
  for f in fibres.values():
   if len(f)>1:actual[n].add(frozenset(f))
   else:false+=1
 for n in range(5,maxn+1):assert actual[n]==predicted(n),(n,actual[n],predicted(n))
 reps=sum((math.comb(n,5)+(math.comb(n//2,2) if n%2 else 0))//2 for n in range(5,maxn+1))
 print('PASS census',maxn,'reversal representatives',reps,'hash buckets',hash_buckets,'true fibres',sum(map(len,actual.values())),'false singleton buckets',false)
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--census');ap.add_argument('--maxn',type=int,default=80);args=ap.parse_args();symbolic()
 if args.census:replay(args.census,args.maxn)
