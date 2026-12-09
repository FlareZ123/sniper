#!/usr/bin/env python3
"""Independent exact checker for a rational trace-Gram cover. Standard library only."""
from fractions import Fraction as Q
from itertools import product,combinations
from functools import lru_cache
from pathlib import Path
from math import lcm
import json,sys
W=list(product(range(3),repeat=3));N=len(W);IJ=[(i,j) for i in range(N) for j in range(i,N)]
def canon(w):return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(6))
CL=sorted({canon(w) for w in product(range(3),repeat=6)});CI={w:i for i,w in enumerate(CL)};assert len(CL)==92
MAP=[CI[canon(W[i][::-1]+W[j])] for i,j in IJ]
POLS=[(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,1,0),(1,0,1),(0,1,1)]
POL=[[0]*7 for _ in CL]
for w in product(range(3),repeat=6):
 c=CI[canon(w)]
 for j,co in enumerate(POLS):
  if all(co[i] for i in w):POL[c][j]+=1 if j<4 else -1
def verify(cert):
 a,b,t,g=(tuple(map(Q,cert[k])) for k in ('alpha','beta','t','gram_upper'))
 assert len(a)==4 and len(b)==len(t)==3 and len(g)==378 and min(a+b+t)>0
 have=[Q(0)]*92
 for k,(i,j) in enumerate(IJ):have[MAP[k]]+=(1 if i==j else 2)*g[k]
 assert have==[sum(v*w for v,w in zip(row,a+b)) for row in POL]
 d=lcm(*(q.denominator for q in g));H=[[0]*N for _ in range(N)]
 for (i,j),q in zip(IJ,g):H[i][j]=H[j][i]=int(d*q)
 prev=1
 for k in range(N):
  piv=H[k][k];assert piv>0,'nonpositive leading principal minor'
  for i in range(k+1,N):
   for j in range(k+1,N):
    H[i][j],rem=divmod(piv*H[i][j]-H[i][k]*H[k][j],prev);assert rem==0
  prev=piv
 assert all(6*x*y**5>=1 for x,y in zip(b,t))
 return a,5*sum(x*y**6 for x,y in zip(b,t))
@lru_cache(None)
def point(p):
 u,v,w=p;a=(1+2*u+v)/3;b=(1-u+v)/3;c=(1-u-2*v)/3;return a,b,c,a+w
def main():
 data=json.loads(Path(sys.argv[1]).read_text());K=Q(data['K']);assert K>1
 assert not data.get('local',False),'This replay is full-domain only.'
 def target(s):return 2-(1-s)/K
 S0=Q(53,100);T=3*S0-1
 assert Q(816,25)+Q(784,25)*S0**6<=target(S0)**6
 assert Q(816,25)+Q(784,25)==target(Q(1))**6
 rows=[verify(c) for c in data['certs']]
 @lru_cache(None)
 def passed(p):
  l=point(p);p6=tuple(x**6 for x in l);tar=target(l[-1]);mask=0
  for i,(a,c) in enumerate(rows):
   if sum(v*w for v,w in zip(a,p6))+c<=tar:mask|=1<<i
  return mask
 initial=((Q(0),Q(0),Q(0)),(T/2,Q(0),Q(0)),(Q(0),T,Q(0)),(Q(0),Q(0),T/3))
 stack=[(initial,0)];nodes=leaves=depth=tri=0
 while stack:
  vs,d=stack.pop();nodes+=1;depth=max(depth,d)
  if all(1+point(p)[3]+2*point(p)[2]<=target(point(p)[3]) for p in vs):leaves+=1;tri+=1;continue
  mask=(1<<len(rows))-1
  for p in vs:
   mask &= passed(p)
   if mask==0:break
  if mask:leaves+=1;continue
  assert d<45,'uncertified cell'
  i,j=max(combinations(range(4),2),key=lambda ij:sum((vs[ij[0]][k]-vs[ij[1]][k])**2 for k in range(3)))
  m=tuple((a+b)/2 for a,b in zip(vs[i],vs[j]));a,b=list(vs),list(vs);a[i]=m;b[j]=m
  stack.extend(((tuple(a),d+1),(tuple(b),d+1)))
 assert nodes==2*leaves-1
 print('PASS',K,'nodes',nodes,'leaves',leaves,'certs',len(rows),'depth',depth,'triangle',tri)
if __name__=='__main__':main()
