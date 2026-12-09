#!/usr/bin/env python3
"""Exact cap-five exclusion through N=24; all arithmetic standard-library."""
from itertools import combinations
from functools import lru_cache,reduce
from math import gcd,lcm
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("hall3",Path(__file__).with_name("golden-ratio-hall-three-agent12.py"))
hall3=module_from_spec(spec);spec.loader.exec_module(hall3)
power,mul,P,H,X,dot,inverse=(getattr(hall3,a) for a in ('power','mul','P','H','X','dot','inverse'))
ONE=(1,0,0,0)
@lru_cache(None)
def connected(k):
 out=set()
 for n in range(2,k+2):
  if k>n*(n-1)//2:continue
  ps=[(1<<i)|(1<<j) for i,j in combinations(range(n),2)]
  for masks in combinations(ps,k):
   reach=1
   while True:
    old=reach
    for e in masks:
     if e&reach:reach|=e
    if old==reach:break
   if reach!=(1<<n)-1:continue
   c=[0]*(n+1)
   for s in range(1<<n):
    if all(s&e!=e for e in masks):c[s.bit_count()]+=1
   a=max(i for i,v in enumerate(c) if v);w=tuple(sum(c[j]*power(X,j)[i] for j in range(a+1)) for i in range(4));out.add((a,n-a,w))
 return out
@lru_cache(None)
def exact(k):
 if not k:return {(0,0,ONE)}
 out=set()
 for j in range(1,k+1):
  for a,t,v in connected(j):
   for b,u,w in exact(k-j):out.add((a+b,t+u,mul(v,w)))
 return out

def shapes(m):return sorted(set().union(*(exact(k) for k in range(m+1))))
ENC='1:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,-276;1:-1000,1000,1000,-581;1:-236,793,1000,-1000;1:-174,728,1000,-1000;1:-2,467,328,-1000;1:-60,408,205,-1000;1:-75,412,211,-1000;7:-;1:-78,412,202,-1000;1:-72,415,207,-1000;1:-7,402,26,-1000;1:58,396,-151,-1000;1:250,1000,983,1000;2:1000,1000,-964,1000;1:0,1,0,0'
PIV={10:[(1,0),(0,2),(0,3),(0,4),(0,40),(4,40),(-1,3),(-1,4),(-1,5)],11:[(3,0),(0,4),(0,8),(0,10),(1,40),(5,40),(-1,3),(-1,4),(-1,5)],12:[(4,0),(1,10),(0,13),(0,16),(0,25),(2,40),(6,40),(-1,4),(-1,5)],13:[(5,0),(2,10),(0,21),(0,27),(0,31),(0,36),(3,40),(7,40),(-1,5)],14:[(6,0),(3,10),(1,21),(1,27),(1,36),(0,38),(4,40),(8,40),(-1,5)],15:[(7,0),(4,10),(2,27),(2,36),(1,38),(0,39),(5,40),(9,40),(-1,5)],16:[(8,0),(5,10),(3,27),(3,36),(2,38),(1,39),(0,40),(6,40),(10,40)]}
EXPECTED={10:(2235114,178),11:(8118431,225),12:(102467179,266),13:(2764124,304),14:(9849734,329),15:(1305497491,340),16:(3673063,250)}

def budget(r,N,sh,pivkeys,m=5):
 t=N-r;d=4+m;cs=[(a,s) for s,(al,ta,w) in enumerate(sh) for a in range(r-al)]+[(-1,k) for k in range(1,m+1)];A=[];cost=[]
 for a,s in cs:
  if a>=0:
   al,ta,w=sh[s];A.append(mul(power(P,a-r),w)+tuple(int(ta<k) for k in range(1,m+1)));cost.append(1)
  else:A.append((0,)*4+tuple(-int(k==s) for k in range(1,m+1)));cost.append(0)
 target=H+tuple(range(1,m+1));piv=[cs.index(c) for c in pivkeys];B=inverse([[A[j][i] for j in piv] for i in range(d)])
 q=[tuple(dot(row,v) for row in B) for v in A];h=tuple(dot(row,target) for row in B);pc=[cost[i] for i in piv];sl=[c-dot(pc,v) for c,v in zip(cost,q)];assert min(sl)>=0
 b=t-dot(pc,h)
 if b<0:return None
 den=lcm(b.denominator,*(x.denominator for x in sl));S=int(b*den);w=[int(x*den) for x in sl if 0<x<=b];g=reduce(gcd,w+[S]);assert g>0
 return S//g,[x//g for x in w]

def attainable(S,w):
 z=1;mask=(1<<(S+1))-1
 for a in sorted(set(w),reverse=True):
  while a<=S:
   z=(z|(z<<a))&mask
   if z>>S&1:return True
   a*=2
 return False

def main():
 sh=shapes(5);assert len(sh)==41;assert [len(connected(k)) for k in range(1,6)]==[1,1,3,4,10];ds=[]
 for v in ENC.split(';'):
  k,d=v.split(':');ds.extend([None if d=='-' else tuple(map(int,d.split(',')))]*int(k))
 assert len(ds)==24
 for r,D in enumerate(ds,1):
  if D is None:
   S,w=budget(r,24,sh,PIV[r]);assert (S,len(w))==EXPECTED[r];assert not attainable(S,w);print('UNATTAINABLE',r,S,len(w),flush=True)
  else:
   cols=[(ta,mul(power(P,a-r),w)) for al,ta,w in sh for a in range(r-al)]
   assert dot(D,H)>sum(max(dot(D,v) for ta,v in cols if ta<=j) for j in range(24-r))
 print('PASS all 24 clique sizes')
if __name__=='__main__':main()
