#!/usr/bin/env python3
"""All-order D<=20 multiclass and new D=17 two-class exclusions.
Run cone_mean_gate8 20 first; the previous D<=16 proof is a dependency.
"""
from fractions import Fraction as Q
import sys
import cone_mean_certificate8 as mc
import cone_defect_certificate8 as dc
import cone_augmented_gate8 as ag

EXPECTED = {
 (17,(2,3,7),(3,9,5)): Q(19092209,113577827),
 (18,(2,3,7),(2,11,5)): Q(317765,1627692),
 (19,(2,3,7),(1,13,5)): Q(1665929,7271175),
 (20,(2,3,7),(4,10,6)): None,
 (21,(2,3,7),(3,12,6)): Q(56348385874,613833064051),
 (22,(2,3,7),(2,14,6)): Q(118844709,906537944),
 (23,(2,3,7),(1,16,6)): Q(15704212,89629185),
 (23,(2,3,7),(5,11,7)): None,
 (20,(3,7,13),(2,10,8)): None,
 (22,(3,7,13),(1,13,8)): Q(196387,8659222),
 (24,(3,7,13),(3,11,10)): None,
}

def margin(s,S,N,ps):
 k,r,l=S; L,M,H=N
 if S==(2,3,7): a,b,v=2,1,4; expected=[[(0,2,0)],[(1,0,2),(0,2,1)],[(0,3,4)]]
 elif S==(3,7,13): a,b,v=6,3,7; expected=[[(0,3,0)],[(1,0,6),(0,4,3)],[(0,6,7)]]
 else: raise AssertionError(S)
 assert all(set(p)==set(q) for p,q in zip(ps,expected))
 A=k*L; B=M-A; assert A>=0 and B>=0 and a*A+b*B==(l-v)*H
 if 0<B<=r-b:return None
 t=Q(1,s); K=Q(sum(d*n for d,n in zip(S,N)),s); h=2*t/(K+2)
 z=[Q(1,d+1) for d in S];g=[1/(1-t-x)for x in z]
 c=lambda i,j:1/(1-z[i]-z[j]); D=lambda i:(1-t-z[i])*(z[i]+t-h)
 U=lambda i,j:(1-2*t)*(t-h/2)+(z[i]-t)*(z[j]-t)
 fL=k*c(0,1)/(g[0]+k*c(0,1))
 fA=a*c(1,2)/(g[1]+c(0,1)+a*c(1,2)-c(0,1)*fL)
 fB=b*c(1,2)/(g[1]+b*c(1,2))
 total=H*g[2]+c(1,2)*(a*A*(1-fA)+b*B*(1-fB))
 lower=D(2)+v*U(2,2)
 assert H in (v+1,v+2)
 if H==v+2:lower+=v*c(2,2)*U(2,2)/(g[2]+(l-v)*c(1,2)+v*c(2,2))
 return lower*total-H

def multi(path):
 cnt=[0,0,0];seen={}
 for line in open(path):
  s,M,S=line.split(':');s=int(s);M=int(M);S=tuple(map(int,S.split()));cnt[0]+=1
  p=mc.prune(s,M,S)
  if p is None:continue
  cnt[1]+=1
  for J,N,ps in mc.count_gate(s,M,*p):
   cnt[2]+=1; key=(s,J,N);assert key not in seen; seen[key]=margin(s,J,N,ps)
 assert cnt==[362660,83,11] and seen==EXPECTED
 assert all(x is None or x>0 for x in seen.values())
 print('multiclass',cnt,'all excluded')
 for key,x in sorted(seen.items()):print(key, 'B-degree contradiction' if x is None else x)

def two17():
 cnt=[0]*7; excluded=[]
 for s,S,K,N,P in ag.all_two(17):
  if s-1-S[0]!=17:continue
  cnt[0]+=1; R=dc.quotient(s,S,K,N,P)
  if R is None:continue
  cnt[1]+=1
  if ag.global_gate(s,S,K,N,P,R):continue
  cnt[2]+=1
  if not all(dc.overlap_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[3]+=1
  if not all(dc.interval_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[4]+=1
  if any(ag.column_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[5]+=1
  v=next((v for j in (1,0)if(v:=ag.block_gate(s,S,K,N,P,R,j,maxm=6))),None)
  if v:excluded.append((s,S,N,v));continue
  cnt[6]+=1
 assert cnt==[10,9,9,2,2,2,0]
 print('two-class exact D=17',cnt,'all excluded',excluded)

if __name__=='__main__':
 multi(sys.argv[1]);two17()
