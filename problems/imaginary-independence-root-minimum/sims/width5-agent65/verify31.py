#!/usr/bin/env python3
"""Exact order-31 width-five exclusion, extending Agent20's order-30 theorem.
Dependency: golden-clique-attachment-five-agent20.md, fixed-row support table.
Python 3 + C++17; no solver, scipy or numpy. Run from any directory.
"""
import itertools as it
import math
from pathlib import Path
import subprocess
import tempfile

ROWS={12:(-53752831236,-2858627696,21557889408,-185),13:(-247181287201,-34943046919,97389083959,15754605756),14:(-151443145730,-91113293474,58009027998,37639898463),15:(301650385627,-438888139437,-118708444968,172329835488),16:(534223163960,-232572778333,-206315361104,87606916136),17:(2437698801381,-1305085299101,-932279600624,488317254544)}
EXPECTED={12:(0,0,0,153,396),13:(3,11,233,647,1524),14:(4,47,31,83,4349),15:(8,0,0,0,47365),16:(0,0,0,0,10016),17:(0,0,0,0,0)}
RAYS={12:[(9287934,898832,-3595329,0),(-9244481,-1205802,3617405,0),(-7114278,-5440331,3347896,2929409)],15:[(9187564,-1649050,-3533679,618394),(2595201,-8921005,-973200,3568402),(-8300603,-4284895,3102245,1765147)],16:[(1239909,-1996645,-454634,720654),(-9331284,222242,3587793,-74078),(7111909,-6060460,-2703569,2319975),(8392239,-4084541,-3242887,1539653),(-8525817,3797797,3292282,-1431105)]}
PRIOR={4:(26,1,5258111933200),5:(25,5,9492600540000),6:(24,1,6919283257000),7:(23,5,92908628773375),8:(22,5,180131039956250),9:(21,5,239307326406250),10:(20,5,1178828776750000),11:(19,5,1621059977343750)}

def mulx(v):return (-v[3],v[0],v[1]-3*v[3],v[2])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def table(r):
 y=[(1,0,0,0)]
 for _ in range(r):y.append(add(y[-1],mulx(y[-1])))
 z=[y]
 for _ in range(5):z.append([mulx(v) for v in z[-1]])
 return z

def run(exe,r,w,p,threshold=None):
 args=[str(exe),str(r),*map(str,w),'0',str(p),str(p)]
 if threshold is not None:args+=['0',str(-threshold)]
 return subprocess.check_output(args,text=True).splitlines()

def validate_atom(r,p,z,row):
 q,*v,edge=row[:6];pop=row[6:];assert q==p and len(pop)==1<<p and min(pop)>=0 and sum(pop)==r
 es=list(it.combinations(range(p),2));assert 0<=edge<1<<len(es)
 adj=[0]*p
 for i,(a,b) in enumerate(es):
  if edge>>i&1:adj[a]|=1<<b;adj[b]|=1<<a
 reach=1
 for _ in range(p):
  for i in range(p):
   if reach>>i&1:reach|=adj[i]
 assert reach==(1<<p)-1
 residue=(0,0,0,0)
 for mask in range(1,1<<p):
  if not all((mask^(1<<i))&~adj[i]==0 for i in range(p) if mask>>i&1):continue
  d=sum(n for a,n in enumerate(pop) if a&mask);j=mask.bit_count();assert d>=j
  residue=add(residue,z[j][r-d])
 assert tuple(v)==residue
 return residue

def parts(m):
 return [h for h in it.product(*(range(m//p+1) for p in range(1,6))) if sum(p*h[p-1] for p in range(1,6))==m]

def prune(A,h,target,rows):
 A={p:list(A[p]) for p in range(1,6) if h[p-1]}
 for w in rows:
  if any(not a for a in A.values()):return A
  M={p:max(dot(w,v) for v in a) for p,a in A.items()};S=sum(h[p-1]*M[p] for p in A);N=dot(w,target)
  for p,a in A.items():A[p]=[v for v in a if dot(w,v)>=N-S+M[p]]
 return A

def exact_join(A,h,target):
 pp=[p for p,k in enumerate(h,1) for _ in range(k)]
 assert 2<=len(pp)<=5
 # Choose split minimizing maximum product of library sizes.
 choices=[]
 for b in range(1,1<<len(pp)-1):
  L=[p for i,p in enumerate(pp) if b>>i&1];R=[p for i,p in enumerate(pp) if not b>>i&1]
  choices.append((max(math.prod(len(A[p]) for p in L),math.prod(len(A[p]) for p in R)),L,R))
 _,L,R=min(choices)
 def sums(P):
  for xs in it.product(*(A[p] for p in P)):yield tuple(sum(x[i] for x in xs) for i in range(4))
 S=set(sums(L));count=0
 for v in sums(R):
  count+=1;assert tuple(t-x for t,x in zip(target,v)) not in S,(h,v)
 return len(S),count

def main():
 # Reuse exact normalized support values already certified at order 30.
 for r,(m,p,gap) in PRIOR.items():
  a=gap-p*10**8*5**r;assert a%m==0;best=a//m;assert gap+best>0
  print('prior support extension',r,gap+best,flush=True)
 # r>=18, r<=30: same uniform R=30 row, m<=13; r=31 is just a clique.
 best=-34098010786691455841064453125
 assert 5*10**8*5**30+13*best==22387147080750331878662109375>0
 with tempfile.TemporaryDirectory() as td:
  exe=Path(td)/'exact5';src=Path(__file__).resolve().parent/'exact5.cpp'
  subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',str(exe)],check=True)
  for r,w in ROWS.items():
   z=table(r);target=tuple(-x for x in z[0][r]);N=dot(w,target)
   assert max(abs(dot(w,v)) for row in z for v in row)*32<2**58
   assert max(abs(a) for row in z for v in row for a in v)*32<2**58
   B=[int(run(exe,r,w,p)[0].split()[0]) for p in range(1,6)]
   P=[(h,sum(h[i]*B[i] for i in range(5))-N) for h in parts(31-r)]
   P=[(h,s) for h,s in P if s>=0];caps=[max((s for h,s in P if h[i]),default=-1) for i in range(5)]
   A={p:[] for p in range(1,6)}
   for p in A:
    if caps[p-1]<0:continue
    threshold=B[p-1]-caps[p-1];lines=run(exe,r,w,p,threshold);assert lines[0].startswith('ATOMS ')
    A[p]=[validate_atom(r,p,z,list(map(int,l.split()))) for l in lines[1:]]
    assert len(A[p])==int(lines[0].split()[1])==len(set(A[p]))
    assert all(dot(w,v)>=threshold for v in A[p])
   assert tuple(len(A[p]) for p in A)==EXPECTED[r]
   print('core',r,'support',B,'target score',N,'profiles',len(P),'libraries',EXPECTED[r],flush=True)
   for h,s in P:
    C=prune(A,h,target,RAYS.get(r,[]));print('profile',h,'slack',s,'pruned',tuple(len(a) for a in C.values()),flush=True)
    if any(not a for a in C.values()):continue
    print('join',exact_join(C,h,target),flush=True)
 print('PASS: all order-31 width-five attachments excluded; by universal padding all n<=31 excluded')
if __name__=='__main__':main()
