#!/usr/bin/env python3
"""Exact integer verifier for the four-vertex flagged certificate.
No LP solver or numerical arithmetic is used.
"""
from itertools import combinations, permutations
from pathlib import Path
import sys
P,Q=149,1000
COLORS=range(3)
def edges(n): return list(combinations(range(n),2))
def digits(x,b,n):
 out=[]
 for _ in range(n): out.append(x%b);x//=b
 assert x==0
 return tuple(out)
def code(es,hs):
 return sum(c*3**i for i,c in enumerate(es))+3**len(es)*sum(h*4**i for i,h in enumerate(hs))
def decode(s,n):
 m=n*(n-1)//2;return digits(s%3**m,3,m),digits(s//3**m,4,n)
def transform(es,hs,perm,cp):
 n=len(hs);d=dict(zip(edges(n),es))
 return code([cp[d[tuple(sorted((perm[i],perm[j])))]] for i,j in edges(n)],[cp[hs[i]] for i in perm])
def orbit_maps(n,kind):
 # kind: 0 unrooted, 1 pair {0,1} marked, 2 vertex 0 marked.
 ps=[p for p in permutations(range(n)) if kind==0 or (kind==1 and set(p[:2])=={0,1}) or (kind==2 and p[0]==0)]
 cs=[c+(3,) for c in permutations(COLORS) if kind==0 or c[0]==0]
 total=3**(n*(n-1)//2)*4**n
 mp=[-1]*total;reps=[]
 for i in range(total):
  if mp[i]>=0: continue
  es,hs=decode(i,n)
  if kind==1 and (es[0]==0 or hs[0]==0 or hs[1]==0):continue
  orbit={transform(es,hs,p,c) for p in ps for c in cs}
  assert min(orbit)==i
  idx=len(reps);reps.append(i)
  for v in orbit:
   assert mp[v]<0
   mp[v]=idx
 return mp,reps

def main(path):
 pm,pr=orbit_maps(3,1);vm,vr=orbit_maps(3,2);fm,fr=orbit_maps(4,0)
 assert len(pr)==180 and len(vr)==476 and len(fr)==1585 and all(v>=0 for v in fm)
 hh=[i for i,r in enumerate(vr) if decode(r,3)[1][0]==0]
 ll=[i for i,r in enumerate(vr) if decode(r,3)[1][0]!=0]
 rows=len(pr)+len(vr);weights=[0]*rows
 for line in Path(path).read_text().splitlines():
  i,w=map(int,line.split());assert 0<=i<rows and w>0 and weights[i]==0;weights[i]=w
 wh={j:weights[len(pr)+i] for i,j in enumerate(hh)}
 wl={j:weights[len(pr)+len(hh)+i] for i,j in enumerate(ll)}
 mn=None;mx=None
 for r in fr:
  es,hs=decode(r,4);d=dict(zip(edges(4),es))
  def color(i,j):return d[tuple(sorted((i,j)))]
  def root(p,c,kind):
   ee=[(color(p[i],p[j])-c)%3 for i,j in edges(3)];hf=[3 if hs[i]==3 else (hs[i]-c)%3 for i in p];idx=(pm if kind==1 else vm)[code(ee,hf)];assert idx>=0;return idx
  val=0
  for v in range(4):
   U=[i for i in range(4) if i!=v]
   for i,j in combinations(U,2):
    for c in COLORS:
     if c==color(i,j) or c==hs[i] or c==hs[j]:continue
     k=next(k for k in U if k not in (i,j));idx=root([i,j,k],c,1);val+=weights[idx]*(P-Q*int(color(i,v)==c==color(j,v)))
   for i in U:
    for c in COLORS:
     idx=root([i]+[j for j in U if j!=i],c,2)
     if hs[i]==c:val+=wh[idx]*(Q+P-2*Q*int(color(i,v)==c))
     else:val+=wl[idx]*(P-Q*int(color(i,v)==c))
  assert val>0,(r,val)
  mn=val if mn is None else min(mn,val);mx=val if mx is None else max(mx,val)
 print('verified',len(fr),'unrooted orbits covering',len(fm),'labeled patterns;',len(pr),'pair roots;',len(hh),'high roots;',len(ll),'other roots;',sum(w!=0 for w in weights),'positive weights; margin',mn,'max',mx)
 assert mn==14394
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('flag-certificate-149-1000.txt'))
